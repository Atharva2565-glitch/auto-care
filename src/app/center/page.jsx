import Link from "next/link";
import { redirect } from "next/navigation";
import { prisma } from "@/lib/prisma";
import { getSession } from "@/lib/auth";
import { inr } from "@/lib/utils";
import { StatusPill, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function CenterDashboard() {
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  const centerId = session.centerId;
  const [services, totalBookings, pending, earningsAgg, recent] = await Promise.all([
    prisma.service.count({ where: { centerId } }),
    prisma.booking.count({ where: { centerId } }),
    prisma.booking.count({ where: { centerId, status: "PENDING" } }),
    prisma.booking.aggregate({ where: { centerId, status: "COMPLETED" }, _sum: { total: true } }),
    prisma.booking.findMany({
      where: { centerId },
      orderBy: { createdAt: "desc" },
      take: 5,
      include: { customer: true },
    }),
  ]);

  return (
    <>
      <div className="dash-head">
        <div>
          <h1>Welcome, {session.name}</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>Manage your services and customer bookings.</p>
        </div>
        <Link href="/center/services" className="btn">Add Service</Link>
      </div>
      <div className="stats">
        <div className="stat"><b>{services}</b><span>Services listed</span></div>
        <div className="stat"><b>{totalBookings}</b><span>Total bookings</span></div>
        <div className="stat"><b>{pending}</b><span>Pending bookings</span></div>
        <div className="stat"><b>{inr(earningsAgg._sum.total || 0)}</b><span>Completed earnings</span></div>
      </div>

      <h2>Latest bookings</h2>
      {recent.length === 0 ? (
        <Empty title="No bookings yet">Share your center page link with customers to get bookings.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>#</th><th>Customer</th><th>Vehicle</th><th>Date</th><th>Status</th><th>Amount</th></tr></thead>
            <tbody>
              {recent.map((b) => (
                <tr key={b.id}>
                  <td><b>#{b.id}</b></td>
                  <td>{b.customer.name}</td>
                  <td>{b.vehicleName}<br />{b.vehicleNumber}</td>
                  <td>{b.date} · {b.timeSlot}</td>
                  <td><StatusPill status={b.status} /></td>
                  <td>{inr(b.total)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}
