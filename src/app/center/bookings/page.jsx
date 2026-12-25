import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr, STATUSES, STATUS_LABEL } from "@/lib/utils";
import { updateBookingStatusAction } from "@/lib/actions";
import { StatusPill, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CenterBookingsPage({ searchParams }) {
  const sp = await searchParams;
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const bookings = await prisma.booking.findMany({
    where: { centerId: session.centerId },
    orderBy: { createdAt: "desc" },
    include: { customer: true, items: true },
  });

  return (
    <>
      <div className="dash-head"><h1 style={{ margin: 0 }}>Process Bookings</h1></div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      {sp.error && <div className="error-box">{sp.error}</div>}
      {bookings.length === 0 ? (
        <Empty title="No bookings yet">New customer bookings for your center will appear here.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>#</th><th>Customer</th><th>Services</th><th>Pickup</th><th>Payment</th><th>Status → Update</th></tr></thead>
            <tbody>
              {bookings.map((b) => (
                <tr key={b.id}>
                  <td><b>#{b.id}</b></td>
                  <td>{b.customer.name}<br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{b.customer.email}{b.vehicleName && <> · {b.vehicleName} ({b.vehicleNumber})</>}</span></td>
                  <td>{b.items.map((i) => i.name).join(", ") || "—"}<br /><b>{inr(b.total)}</b> {b.notes && <><br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>Note: {b.notes}</span></>}</td>
                  <td>{b.date}<br />{b.timeSlot}<br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{b.pickupAddress}</span></td>
                  <td>{b.paymentMode}<br /><span className={b.paymentStatus === "PAID" ? "paid" : "unpaid"}>{b.paymentStatus}</span></td>
                  <td>
                    <StatusPill status={b.status} />
                    <form action={updateBookingStatusAction} style={{ display: "flex", gap: 6, marginTop: 8 }}>
                      <input type="hidden" name="id" value={b.id} />
                      <select name="status" defaultValue={b.status} style={{ width: "auto", padding: "7px 9px" }}>
                        {STATUSES.map((s) => <option key={s} value={s}>{STATUS_LABEL[s]}</option>)}
                      </select>
                      <button className="btn sm" type="submit">Update</button>
                    </form>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}
