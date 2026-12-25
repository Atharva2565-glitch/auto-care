import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr, STATUS_LABEL } from "@/lib/utils";
import { cancelBookingAction, submitFeedbackAction } from "@/lib/actions";
import { StatusPill } from "@/components/ui";
import PrintButton from "@/components/PrintButton";

export const dynamic = "force-dynamic";

export default async function BookingBillPage({ params, searchParams }) {
  const { id } = await params;
  const sp = await searchParams;
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const booking = await prisma.booking.findUnique({
    where: { id: Number(id) },
    include: { center: true, customer: true, items: true },
  });
  if (!booking || booking.customerId !== session.id) notFound();

  const canCancel = ["PENDING", "CONFIRMED"].includes(booking.status);

  return (
    <div style={{ paddingBottom: 30 }}>
      {sp.booked && (
        <div className="ok-box">
          Booking #{booking.id} placed successfully!{" "}
          {booking.paymentMode === "COD" ? "Pay cash after service." : "Demo payment recorded (Txn: " + booking.transactionId + ")."}
        </div>
      )}
      <div className="row-between no-print" style={{ margin: "18px 0" }}>
        <Link href="/customer/bookings" className="btn secondary sm">← All Bookings</Link>
        <div style={{ display: "flex", gap: 10, alignItems: "center", flexWrap: "wrap" }}>
          <StatusPill status={booking.status} />
          <PrintButton />
        </div>
      </div>

      <div className="bill">
        <div className="row-between">
          <div>
            <h1 style={{ margin: "0 0 4px" }}>Auto Care — Bill</h1>
            <p style={{ margin: 0, color: "var(--muted)" }}>{booking.center.name}, {booking.center.address}, {booking.center.city}</p>
          </div>
          <div style={{ textAlign: "right" }}>
            <b>Booking #{booking.id}</b>
            <br />
            <span style={{ color: "var(--muted)" }}>{new Date(booking.createdAt).toLocaleString("en-IN")}</span>
          </div>
        </div>

        <div className="grid grid-2" style={{ marginTop: 22 }}>
          <div>
            <b>Customer</b>
            <p style={{ color: "var(--muted)", lineHeight: 1.7 }}>
              {booking.customer.name}<br />{booking.customer.email}<br />{booking.pickupAddress}
            </p>
          </div>
          <div>
            <b>Vehicle &amp; Slot</b>
            <p style={{ color: "var(--muted)", lineHeight: 1.7 }}>
              {booking.vehicleName} ({booking.vehicleNumber})<br />
              {booking.date} · {booking.timeSlot}<br />
              Status: {STATUS_LABEL[booking.status]} · Payment: {booking.paymentMode} ({booking.paymentStatus})
              {booking.notes && <><br />Note: {booking.notes}</>}
            </p>
          </div>
        </div>

        <table>
          <thead><tr><th>Service</th><th>Category</th><th style={{ textAlign: "right" }}>Amount</th></tr></thead>
          <tbody>
            {booking.items.map((i) => (
              <tr key={i.id}><td>{i.name}</td><td>{i.category}</td><td style={{ textAlign: "right" }}>{inr(i.price)}</td></tr>
            ))}
            <tr><td colSpan={2}>Subtotal</td><td style={{ textAlign: "right" }}>{inr(booking.subtotal)}</td></tr>
            {booking.discount > 0 && <tr><td colSpan={2}>Discount (5%)</td><td style={{ textAlign: "right" }}>− {inr(booking.discount)}</td></tr>}
            <tr><td colSpan={2}>GST (18%)</td><td style={{ textAlign: "right" }}>{inr(booking.gst)}</td></tr>
            <tr className="total-row"><td colSpan={2}>Total</td><td style={{ textAlign: "right" }}>{inr(booking.total)}</td></tr>
          </tbody>
        </table>
        <p style={{ color: "var(--muted)", fontSize: 13.5 }}>
          Payment mode: {booking.paymentMode} · Status: {booking.paymentStatus}
          {booking.transactionId ? ` · Txn ${booking.transactionId}` : ""}
        </p>
      </div>

      <div className="row-between no-print" style={{ maxWidth: 800, margin: "0 auto" }}>
        {canCancel ? (
          <form action={cancelBookingAction}>
            <input type="hidden" name="id" value={booking.id} />
            <button className="btn danger" type="submit">Cancel Booking</button>
          </form>
        ) : <span />}
        {booking.status === "COMPLETED" && (
          <form action={submitFeedbackAction} style={{ display: "flex", gap: 8, alignItems: "end", flexWrap: "wrap" }}>
            <input type="hidden" name="centerId" value={booking.centerId} />
            <div>
              <label style={{ marginTop: 0 }}>Rate service</label>
              <select name="rating" defaultValue="5" style={{ width: 90 }}>
                {[5, 4, 3, 2, 1].map((n) => <option key={n} value={n}>{n} ★</option>)}
              </select>
            </div>
            <div>
              <label style={{ marginTop: 0 }}>Feedback</label>
              <input name="message" required placeholder="Your experience…" style={{ width: 240 }} />
            </div>
            <button className="btn secondary" type="submit">Submit</button>
          </form>
        )}
      </div>
    </div>
  );
}
