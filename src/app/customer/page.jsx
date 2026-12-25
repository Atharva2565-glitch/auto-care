import Link from "next/link";
import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr } from "@/lib/utils";
import { StatusPill, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CustomerDashboard() {
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const [total, active, completed, bookings] = await Promise.all([
    prisma.booking.count({ where: { customerId: session.id } }),
    prisma.booking.count({ where: { customerId: session.id, status: { in: ["PENDING", "CONFIRMED", "IN_PROGRESS"] } } }),
    prisma.booking.count({ where: { customerId: session.id, status: "COMPLETED" } }),
    prisma.booking.findMany({
      where: { customerId: session.id },
      orderBy: { createdAt: "desc" },
      take: 5,
      include: { center: true },
    }),
  ]);

  return (
    <>
      <div className="dash-head">
        <div>
          <h1>Welcome, {session.name}</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>Manage bookings, bills and your profile.</p>
        </div>
        <Link href="/centers" className="btn">Book a Service</Link>
      </div>
      <div className="stats">
        <div className="stat"><b>{total}</b><span>Total bookings</span></div>
        <div className="stat"><b>{active}</b><span>Active bookings</span></div>
        <div className="stat"><b>{completed}</b><span>Completed</span></div>
      </div>

      <h2>Recent bookings</h2>
      {bookings.length === 0 ? (
        <Empty title="No bookings yet">
          <Link href="/centers" className="btn">Find a service center</Link>
        </Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>Booking</th><th>Center</th><th>Date</th><th>Status</th><th>Amount</th><th></th></tr></thead>
            <tbody>
              {bookings.map((b) => (
                <tr key={b.id}>
                  <td>#{b.id}<br /><span style={{ color: "var(--muted)", fontSize: 12.5 }}>{b.vehicleName} · {b.vehicleNumber}</span></td>
                  <td>{b.center.name}</td>
                  <td>{b.date}<br />{b.timeSlot}</td>
                  <td><StatusPill status={b.status} /></td>
                  <td>{inr(b.total)}</td>
                  <td><Link href={`/customer/bookings/${b.id}`} className="btn sm secondary">View Bill</Link></td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}
