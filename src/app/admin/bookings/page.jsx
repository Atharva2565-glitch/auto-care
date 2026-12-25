import { prisma } from "@/lib/prisma";
import { inr, STATUSES, STATUS_LABEL } from "@/lib/utils";
import { updateBookingStatusAction } from "@/lib/actions";
import { StatusPill, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function AdminBookingsPage({ searchParams }) {
  const sp = await searchParams;
  const status = sp.status || "";
  const bookings = await prisma.booking.findMany({
    where: status ? { status } : {},
    orderBy: { createdAt: "desc" },
    take: 100,
    include: { customer: true, center: true, items: true },
  });

  return (
    <>
      <div className="dash-head"><h1 style={{ margin: 0 }}>All Bookings</h1></div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      <form className="searchbar" method="get">
        <select name="status" defaultValue={status}>
          <option value="">All statuses</option>
          {STATUSES.map((s) => <option key={s} value={s}>{STATUS_LABEL[s]}</option>)}
        </select>
        <button className="btn" type="submit">Filter</button>
        <a href="/api/reports/bookings.csv" className="btn secondary">Export CSV</a>
      </form>
      {bookings.length === 0 ? (
        <Empty title="No bookings found">Try a different status filter.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>#</th><th>Customer / Vehicle</th><th>Center</th><th>Services</th><th>Pickup</th><th>Payment</th><th>Status → Update</th></tr></thead>
            <tbody>
              {bookings.map((b) => (
                <tr key={b.id}>
                  <td><b>#{b.id}</b></td>
                  <td>{b.customer.name}<br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{b.vehicleName} ({b.vehicleNumber})</span></td>
                  <td>{b.center.name}</td>
                  <td>{b.items.map((i) => i.name).join(", ")}<br /><b>{inr(b.total)}</b></td>
                  <td>{b.date} · {b.timeSlot}</td>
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
