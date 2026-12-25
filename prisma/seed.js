const { PrismaClient } = require("@prisma/client");
const crypto = require("crypto");

const prisma = new PrismaClient();
function hashPassword(password) {
  const salt = crypto.randomBytes(16).toString("hex");
  return `${salt}:${crypto.scryptSync(password, salt, 64).toString("hex")}`;
}

const CENTERS = [
  { name: "Babar Service", ownerName: "Sanjay Babar", email: "babar@demo.com", phone: "9822011223", address: "Station Road, Miraj", city: "Miraj", rating: 4.8, reviews: 132, color: "#123a5f", description: "Multi-brand car repair and periodic servicing with pickup & drop facility." },
  { name: "Shree Service", ownerName: "Ramesh Shinde", email: "shree@demo.com", phone: "9822022334", address: "100 Feet Road, Vishrambag", city: "Sangli", rating: 4.7, reviews: 98, color: "#7c2d12", description: "Trusted family workshop for engine work, denting-painting and general service." },
  { name: "Balaji Service Center", ownerName: "Prakash Mane", email: "balaji@demo.com", phone: "9822033445", address: "College Road, Sangli", city: "Sangli", rating: 4.6, reviews: 87, color: "#14532d", description: "Denting, painting and complete car care under one roof." },
  { name: "Chiman Service", ownerName: "Chiman Patil", email: "chiman@demo.com", phone: "9822044556", address: "Kupwad MIDC Area", city: "Kupwad", rating: 4.5, reviews: 64, color: "#581c87", description: "Budget-friendly repairs, brake work and periodic maintenance." },
  { name: "Datta Service", ownerName: "Datta Jadhav", email: "datta@demo.com", phone: "9822055667", address: "Islampur Road", city: "Islampur", rating: 4.4, reviews: 52, color: "#831843", description: "Car spa, wash, polishing and AC service specialists." },
  { name: "Mahavir Service", ownerName: "Mahavir Shah", email: "mahavir@demo.com", phone: "9822066778", address: "Haripur Road, Sangli", city: "Sangli", rating: 4.9, reviews: 210, color: "#0f766e", description: "Premium diagnostics and mechanical repair with genuine parts warranty." },
  { name: "JS Auto Works", ownerName: "Jitendra Sawant", email: "js@demo.com", phone: "9822077889", address: "Tasgaon Road, Miraj", city: "Miraj", rating: 4.3, reviews: 41, color: "#9a3412", description: "Quick service, wheel alignment and battery replacement." },
  { name: "New Lucky Service", ownerName: "Imran Sheikh", email: "lucky@demo.com", phone: "9822088990", address: "Main Road, Tasgaon", city: "Tasgaon", rating: 4.2, reviews: 35, color: "#1e3a8a", description: "Affordable car wash, servicing and mechanical repairs." },
];

// [name, category, price, durationMins, description]
const SERVICE_TEMPLATES = [
  ["General Periodic Service", "General Service", 2499, 120, "Oil, filters, brakes check, washing and complete inspection."],
  ["Car Wash & Interior Cleaning", "Car Wash & Detailing", 499, 45, "Exterior wash, vacuum, dashboard polish and tyre shine."],
  ["Premium Detailing & Polishing", "Car Wash & Detailing", 1999, 150, "Machine polish, scratch removal and paint protection."],
  ["Engine Diagnostics (OBD Scan)", "Engine & Diagnostics", 999, 60, "Full vehicle scan with fault codes and report."],
  ["Engine Oil Change", "Engine & Diagnostics", 1499, 45, "Genuine engine oil + oil filter replacement."],
  ["Denting & Painting (per panel)", "Denting & Painting", 2999, 240, "Dent removal and matching paint for one panel."],
  ["Brake Pads Replacement", "Brake & Safety", 1799, 60, "Front brake pads replacement with cleaning & adjustment."],
  ["Complete AC Service & Gas Filling", "AC Service", 1199, 90, "AC cooling check, gas top-up and filter cleaning."],
  ["Wheel Alignment & Balancing", "Alignment & Balancing", 699, 40, "3D alignment and balancing for all four wheels."],
];

async function main() {
  await prisma.bookingItem.deleteMany();
  await prisma.booking.deleteMany();
  await prisma.cartItem.deleteMany();
  await prisma.feedback.deleteMany();
  await prisma.enquiry.deleteMany();
  await prisma.service.deleteMany();
  await prisma.serviceCenter.deleteMany();
  await prisma.user.deleteMany();

  const admin = await prisma.user.create({
    data: {
      name: "Auto Care Admin",
      email: "admin@autocare.com",
      passwordHash: hashPassword("admin123"),
      role: "ADMIN",
      phone: "9822000001",
      city: "Sangli",
    },
  });
  const customer = await prisma.user.create({
    data: {
      name: "Demo Customer",
      email: "customer@demo.com",
      passwordHash: hashPassword("demo123"),
      role: "CUSTOMER",
      phone: "9822012345",
      address: "Vishrambag, Sangli",
      city: "Sangli",
    },
  });

  const createdCenters = [];
  for (const c of CENTERS) {
    const center = await prisma.serviceCenter.create({
      data: { ...c, passwordHash: hashPassword("demo123") },
    });
    createdCenters.push(center);
    await prisma.service.createMany({
      data: SERVICE_TEMPLATES.map(([name, category, price, durationMins, description], i) => ({
        name,
        category,
        price: price + (center.id % 3) * 100 + i * 0,
        durationMins,
        description,
        centerId: center.id,
      })),
    });
  }

  // One sample completed booking + feedback so dashboards/reports are not empty.
  const firstServices = await prisma.service.findMany({ where: { centerId: createdCenters[0].id }, take: 2 });
  const subtotal = firstServices.reduce((s, x) => s + x.price, 0);
  const gst = Math.round(subtotal * 0.18);
  const booking = await prisma.booking.create({
    data: {
      customerId: customer.id,
      centerId: createdCenters[0].id,
      status: "COMPLETED",
      date: new Date().toISOString().slice(0, 10),
      timeSlot: "10:00 AM",
      pickupAddress: "Vishrambag, Sangli",
      vehicleName: "Maruti Swift",
      vehicleNumber: "MH-10 AB 1234",
      notes: "Demo booking created by seed.",
      subtotal,
      gst,
      total: subtotal + gst,
      paymentMode: "UPI",
      paymentStatus: "PAID",
      transactionId: "TXN-DEMO-1001",
      items: {
        create: firstServices.map((s) => ({ serviceId: s.id, name: s.name, category: s.category, price: s.price })),
      },
    },
  });
  await prisma.feedback.create({
    data: { customerId: customer.id, customerName: customer.name, centerId: createdCenters[0].id, rating: 5, message: "Great service, car was ready on time!" },
  });

  console.log("Seeded:");
  console.log("  Admin:    admin@autocare.com / admin123");
  console.log("  Customer: customer@demo.com / demo123");
  console.log("  Centers:  babar@demo.com, shree@demo.com, ... / demo123");
  console.log(`  Sample booking #${booking.id} created.`);
}

main()
  .catch((e) => { console.error(e); process.exit(1); })
  .finally(async () => { await prisma.$disconnect(); });
