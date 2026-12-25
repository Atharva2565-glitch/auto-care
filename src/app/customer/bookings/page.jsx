import Link from "next/link";
import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr } from "@/lib/utils";
import { StatusPill, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function MyBookingsPage({ searchParams }) {
  const sp = await searchParams;
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const bookings = await prisma.booking.findMany({
    where: { customerId: session.id },
    orderBy: { createdAt: "desc" },
    include: { center: true, items: true },
  });

  return (
    <>
      <div className="dash-head">
        <h1 style={{ margin: 0 }}>My Bookings</h1>
        <Link href="/centers" className="btn">New Booking</Link>
      </div>
      {sp.ok && <div className="ok-box">{sp.ok}</div>}
      {bookings.length === 0 ? (
        <Empty title="No bookings yet">Book your first service from a nearby center.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>#</th><th>Center / Services</th><th>Vehicle</th><th>Pickup</th><th>Status</th><th>Payment</th><th>Amount</th><th></th></tr></thead>
            <tbody>
              {bookings.map((b) => (
                <tr key={b.id}>
                  <td><b>#{b.id}</b></td>
                  <td>{b.center.name}<br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{b.items.map((i) => i.name).join(", ")}</span></td>
                  <td>{b.vehicleName}<br />{b.vehicleNumber}</td>
                  <td>{b.date}<br />{b.timeSlot}</td>
                  <td><StatusPill status={b.status} /></td>
                  <td>{b.paymentMode}<br /><span className={b.paymentStatus === "PAID" ? "paid" : "unpaid"}>{b.paymentStatus}</span></td>
                  <td><b>{inr(b.total)}</b></td>
                  <td><Link href={`/customer/bookings/${b.id}`} className="btn sm secondary">Bill</Link></td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}
