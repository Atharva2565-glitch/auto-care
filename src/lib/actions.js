"use server";

import { redirect } from "next/navigation";
import { revalidatePath } from "next/cache";
import { prisma } from "./prisma";
import { hashPassword, verifyPassword, getSession, setSession, clearSession } from "./auth";
import { moneyCalc } from "./utils";

const str = (fd, k) => (fd.get(k) || "").toString().trim();

async function requireSession(roles) {
  const s = await getSession();
  if (!s || (roles && !roles.includes(s.role))) redirect("/login?error=Please+login+first");
  return s;
}

/* ---------- Auth ---------- */
export async function loginAction(fd) {
  const email = str(fd, "email").toLowerCase();
  const password = str(fd, "password");
  const user = await prisma.user.findUnique({ where: { email } });
  if (user && verifyPassword(password, user.passwordHash)) {
    await setSession({ id: user.id, email: user.email, name: user.name, role: user.role });
    redirect(user.role === "ADMIN" ? "/admin" : "/customer");
  }
  const center = await prisma.serviceCenter.findUnique({ where: { email } });
  if (center && verifyPassword(password, center.passwordHash)) {
    await setSession({ id: center.id, email: center.email, name: center.name, role: "CENTER", centerId: center.id });
    redirect("/center");
  }
  redirect("/login?error=Invalid+email+or+password");
}

export async function logoutAction() {
  await clearSession();
  redirect("/");
}

export async function registerCustomerAction(fd) {
  const email = str(fd, "email").toLowerCase();
  if (await prisma.user.findUnique({ where: { email } })) redirect("/register?error=Email+already+registered.+Please+login.");
  const user = await prisma.user.create({
    data: {
      name: str(fd, "name"),
      email,
      passwordHash: hashPassword(str(fd, "password")),
      phone: str(fd, "phone") || null,
      address: str(fd, "address") || null,
      city: str(fd, "city") || "Sangli",
    },
  });
  await setSession({ id: user.id, email: user.email, name: user.name, role: user.role });
  redirect("/customer");
}

export async function registerCenterAction(fd) {
  const email = str(fd, "email").toLowerCase();
  if (await prisma.serviceCenter.findUnique({ where: { email } })) redirect("/register-center?error=Email+already+registered.+Please+login.");
  const center = await prisma.serviceCenter.create({
    data: {
      name: str(fd, "name"),
      ownerName: str(fd, "ownerName"),
      email,
      passwordHash: hashPassword(str(fd, "password")),
      phone: str(fd, "phone"),
      address: str(fd, "address"),
      city: str(fd, "city") || "Sangli",
      description: str(fd, "description") || "Vehicle service center.",
    },
  });
  await setSession({ id: center.id, email: center.email, name: center.name, role: "CENTER", centerId: center.id });
  redirect("/center");
}

/* ---------- Cart ---------- */
export async function addToCartAction(serviceId) {
  const s = await requireSession(["CUSTOMER"]);
  await prisma.cartItem.upsert({
    where: { userId_serviceId: { userId: s.id, serviceId: Number(serviceId) } },
    create: { userId: s.id, serviceId: Number(serviceId) },
    update: {},
  });
  revalidatePath("/customer/cart");
  redirect("/customer/cart");
}

export async function removeCartAction(fd) {
  const s = await requireSession(["CUSTOMER"]);
  await prisma.cartItem.deleteMany({ where: { id: Number(str(fd, "id")), userId: s.id } });
  revalidatePath("/customer/cart");
}

/* ---------- Bookings ---------- */
export async function createBookingAction(fd) {
  const s = await requireSession(["CUSTOMER"]);
  const centerId = Number(str(fd, "centerId"));
  const serviceIds = fd.getAll("serviceIds").map(Number).filter(Boolean);

  // Prefer cart items if none selected explicitly (cart is per-customer).
  let ids = serviceIds;
  if (!ids.length) {
    const cart = await prisma.cartItem.findMany({ where: { userId: s.id }, select: { serviceId: true } });
    ids = cart.map((c) => c.serviceId);
  }
  if (!ids.length) redirect("/centers?error=Please+select+at+least+one+service");

  const services = await prisma.service.findMany({ where: { id: { in: ids }, centerId } });
  if (!services.length) redirect("/centers?error=Selected+services+were+not+found+for+this+center");

  const subtotal = services.reduce((sum, x) => sum + x.price, 0);
  const { discount, gst, total } = moneyCalc(subtotal);
  const paymentMode = str(fd, "paymentMode") || "COD";
  const booking = await prisma.booking.create({
    data: {
      customerId: s.id,
      centerId,
      date: str(fd, "date"),
      timeSlot: str(fd, "timeSlot"),
      pickupAddress: str(fd, "pickupAddress"),
      vehicleName: str(fd, "vehicleName"),
      vehicleNumber: str(fd, "vehicleNumber").toUpperCase(),
      notes: str(fd, "notes") || null,
      subtotal,
      discount,
      gst,
      total,
      paymentMode,
      paymentStatus: paymentMode === "COD" ? "PENDING" : "PAID",
      transactionId: paymentMode === "COD" ? null : "TXN-" + Date.now().toString().slice(-8),
      items: { create: services.map((x) => ({ serviceId: x.id, name: x.name, category: x.category, price: x.price })) },
    },
  });
  await prisma.cartItem.deleteMany({ where: { userId: s.id, serviceId: { in: ids } } });
  revalidatePath("/customer/bookings");
  redirect(`/customer/bookings/${booking.id}?booked=1`);
}

export async function updateBookingStatusAction(fd) {
  const s = await requireSession(["CENTER", "ADMIN"]);
  const id = Number(str(fd, "id"));
  const status = str(fd, "status");
  const booking = await prisma.booking.findUnique({ where: { id } });
  if (!booking) redirect("/customer?error=Booking+not+found");
  if (s.role === "CENTER" && booking.centerId !== s.centerId) redirect("/center?error=Not+your+booking");
  await prisma.booking.update({
    where: { id },
    data: {
      status,
      ...(status === "COMPLETED" ? { paymentStatus: "PAID" } : {}),
    },
  });
  revalidatePath("/center/bookings");
  revalidatePath("/admin/bookings");
  revalidatePath("/customer/bookings");
  redirect(s.role === "ADMIN" ? "/admin/bookings?ok=Status+updated" : "/center/bookings?ok=Status+updated");
}

export async function cancelBookingAction(fd) {
  const s = await requireSession(["CUSTOMER"]);
  const id = Number(str(fd, "id"));
  await prisma.booking.updateMany({ where: { id, customerId: s.id, status: { in: ["PENDING", "CONFIRMED"] } }, data: { status: "CANCELLED" } });
  revalidatePath("/customer/bookings");
  redirect("/customer/bookings?ok=Booking+cancelled");
}

/* ---------- Center: services ---------- */
export async function saveServiceAction(fd) {
  const s = await requireSession(["CENTER", "ADMIN"]);
  const centerId = s.role === "CENTER" ? s.centerId : Number(str(fd, "centerId"));
  const data = {
    name: str(fd, "name"),
    category: str(fd, "category"),
    description: str(fd, "description"),
    price: Number(str(fd, "price")) || 0,
    durationMins: Number(str(fd, "durationMins")) || 60,
    centerId,
  };
  const id = str(fd, "id");
  if (id) {
    await prisma.service.updateMany({ where: { id: Number(id), ...(s.role === "CENTER" ? { centerId: s.centerId } : {}) }, data });
  } else {
    await prisma.service.create({ data });
  }
  revalidatePath("/center/services");
  redirect("/center/services?ok=Service+saved");
}

export async function deleteServiceAction(fd) {
  const s = await requireSession(["CENTER", "ADMIN"]);
  await prisma.service.deleteMany({
    where: { id: Number(str(fd, "id")), ...(s.role === "CENTER" ? { centerId: s.centerId } : {}) },
  });
  revalidatePath("/center/services");
  redirect("/center/services?ok=Service+deleted");
}

/* ---------- Feedback / profile / contact ---------- */
export async function submitFeedbackAction(fd) {
  const s = await getSession();
  await prisma.feedback.create({
    data: {
      customerId: s?.role === "CUSTOMER" ? s.id : null,
      customerName: s?.name || str(fd, "name") || "Guest",
      centerId: str(fd, "centerId") ? Number(str(fd, "centerId")) : null,
      rating: Math.min(5, Math.max(1, Number(str(fd, "rating")) || 5)),
      message: str(fd, "message"),
    },
  });
  redirect("/contact?ok=Thank+you+for+your+feedback");
}

export async function updateProfileAction(fd) {
  const s = await requireSession(["CUSTOMER", "ADMIN"]);
  await prisma.user.update({
    where: { id: s.id },
    data: { name: str(fd, "name"), phone: str(fd, "phone") || null, address: str(fd, "address") || null, city: str(fd, "city") || null },
  });
  revalidatePath("/customer/profile");
  redirect("/customer/profile?ok=Profile+updated");
}

export async function contactAction(fd) {
  await prisma.enquiry.create({
    data: { name: str(fd, "name"), email: str(fd, "email"), phone: str(fd, "phone") || null, message: str(fd, "message") },
  });
  redirect("/contact?ok=Message+sent.+We+will+reply+soon.");
}

/* ---------- Admin ---------- */
export async function deleteCenterAction(fd) {
  await requireSession(["ADMIN"]);
  await prisma.serviceCenter.delete({ where: { id: Number(str(fd, "id")) } });
  revalidatePath("/admin/centers");
  redirect("/admin/centers?ok=Center+deleted");
}

export async function deleteUserAction(fd) {
  await requireSession(["ADMIN"]);
  await prisma.user.deleteMany({ where: { id: Number(str(fd, "id")), role: "CUSTOMER" } });
  revalidatePath("/admin/customers");
  redirect("/admin/customers?ok=Customer+deleted");
}
