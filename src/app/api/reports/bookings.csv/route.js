import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";

export const dynamic = "force-dynamic";

function esc(v) {
  const s = String(v ?? "");
  return /[",\n]/.test(s) ? '"' + s.replaceAll('"', '""') + '"' : s;
}

export async function GET() {
  const session = await getSession();
  if (!session || session.role !== "ADMIN") {
    return new Response("Unauthorized", { status: 401 });
  }
  const bookings = await prisma.booking.findMany({
    orderBy: { createdAt: "desc" },
    include: { customer: true, center: true, items: true },
  });
  const header = ["BookingID", "Date", "TimeSlot", "Customer", "Email", "Center", "Vehicle", "VehicleNumber", "Services", "Subtotal", "Discount", "GST", "Total", "PaymentMode", "PaymentStatus", "Status", "TransactionId"];
  const rows = bookings.map((b) => [
    b.id, b.date, b.timeSlot, b.customer.name, b.customer.email, b.center.name,
    b.vehicleName, b.vehicleNumber, b.items.map((i) => i.name).join("; "),
    b.subtotal, b.discount, b.gst, b.total, b.paymentMode, b.paymentStatus, b.status, b.transactionId || "",
  ]);
  const csv = [header, ...rows].map((r) => r.map(esc).join(",")).join("\n");
  return new Response(csv, {
    headers: {
      "Content-Type": "text/csv; charset=utf-8",
      "Content-Disposition": 'attachment; filename="autocare-bookings.csv"',
    },
  });
}
