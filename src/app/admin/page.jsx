import Link from "next/link";
import { prisma } from "@/lib/prisma";
import { inr } from "@/lib/utils";
import { StatusPill, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function AdminDashboard() {
  const [customers, centers, services, bookings, feedbacks, revenueAgg, pending, recent] = await Promise.all([
    prisma.user.count({ where: { role: "CUSTOMER" } }),
    prisma.serviceCenter.count(),
    prisma.service.count(),
    prisma.booking.count(),
    prisma.feedback.count(),
    prisma.booking.aggregate({ where: { status: "COMPLETED" }, _sum: { total: true } }),
    prisma.booking.count({ where: { status: "PENDING" } }),
    prisma.booking.findMany({ orderBy: { createdAt: "desc" }, take: 6, include: { center: true, customer: true } }),
  ]);

  return (
    <>
      <div className="dash-head">
        <div>
          <h1>Admin Dashboard</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>Platform overview — centers, bookings, revenue and feedback.</p>
        </div>
        <Link href="/admin/reports" className="btn">View Reports</Link>
      </div>
      <div className="stats">
        <div className="stat"><b>{customers}</b><span>Customers</span></div>
        <div className="stat"><b>{centers}</b><span>Service centers</span></div>
        <div className="stat"><b>{services}</b><span>Services</span></div>
        <div className="stat"><b>{bookings}</b><span>Bookings</span></div>
        <div className="stat"><b>{pending}</b><span>Pending bookings</span></div>
        <div className="stat"><b>{feedbacks}</b><span>Feedback entries</span></div>
        <div className="stat"><b>{inr(revenueAgg._sum.total || 0)}</b><span>Completed revenue</span></div>
      </div>

      <h2>Latest bookings</h2>
      {recent.length === 0 ? (
        <Empty title="No bookings yet">Bookings will appear here as customers book services.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>#</th><th>Customer</th><th>Center</th><th>Date</th><th>Status</th><th>Amount</th></tr></thead>
            <tbody>
              {recent.map((b) => (
                <tr key={b.id}>
                  <td><b>#{b.id}</b></td>
                  <td>{b.customer.name}</td>
                  <td>{b.center.name}</td>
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
