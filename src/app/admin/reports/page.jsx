import { prisma } from "@/lib/prisma";
import { inr } from "@/lib/utils";
import { Stars, Empty } from "@/components/ui";

export const dynamic = "force-dynamic";

export default async function AdminReportsPage() {
  const [byCenter, byStatus, feedbacks, enquiries, paymentsAgg] = await Promise.all([
    prisma.booking.groupBy({ by: ["centerId"], _count: true, _sum: { total: true } }),
    prisma.booking.groupBy({ by: ["status"], _count: true }),
    prisma.feedback.findMany({ orderBy: { createdAt: "desc" }, take: 10, include: { center: true } }),
    prisma.enquiry.findMany({ orderBy: { createdAt: "desc" }, take: 10 }),
    prisma.booking.aggregate({ where: { status: "COMPLETED" }, _sum: { total: true, gst: true, discount: true } }),
  ]);
  const centerIds = byCenter.map((r) => r.centerId);
  const centers = await prisma.serviceCenter.findMany({ where: { id: { in: centerIds } } });
  const centerName = (id) => centers.find((c) => c.id === id)?.name || `#${id}`;
  const statusCount = (s) => byStatus.find((r) => r.status === s)?._count || 0;

  return (
    <>
      <div className="dash-head">
        <div>
          <h1 style={{ margin: 0 }}>Reports</h1>
          <p style={{ color: "var(--muted)", margin: "6px 0 0" }}>Live summaries. Export bookings to CSV anytime.</p>
        </div>
        <a href="/api/reports/bookings.csv" className="btn">Download Bookings CSV</a>
      </div>

      <div className="stats">
        <div className="stat"><b>{statusCount("PENDING")}</b><span>Pending</span></div>
        <div className="stat"><b>{statusCount("IN_PROGRESS")}</b><span>In progress</span></div>
        <div className="stat"><b>{statusCount("COMPLETED")}</b><span>Completed</span></div>
        <div className="stat"><b>{statusCount("CANCELLED")}</b><span>Cancelled</span></div>
        <div className="stat"><b>{inr(paymentsAgg._sum.total || 0)}</b><span>Completed revenue</span></div>
        <div className="stat"><b>{inr(paymentsAgg._sum.gst || 0)}</b><span>GST collected</span></div>
      </div>

      <h2>Bookings &amp; revenue by center</h2>
      {byCenter.length === 0 ? (
        <Empty title="No booking data yet">Complete a booking and it will show up here.</Empty>
      ) : (
        <div className="table-wrap" style={{ marginBottom: 34 }}>
          <table>
            <thead><tr><th>Center</th><th>Bookings</th><th>Revenue (all bookings)</th></tr></thead>
            <tbody>
              {byCenter.map((r) => (
                <tr key={r.centerId}>
                  <td>{centerName(r.centerId)}</td>
                  <td>{r._count}</td>
                  <td>{inr(r._sum.total || 0)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <h2>Recent feedback</h2>
      {feedbacks.length === 0 ? (
        <Empty title="No feedback yet">Customer feedback will appear here.</Empty>
      ) : (
        <div className="table-wrap" style={{ marginBottom: 34 }}>
          <table>
            <thead><tr><th>Customer</th><th>Center</th><th>Rating</th><th>Message</th><th>Date</th></tr></thead>
            <tbody>
              {feedbacks.map((f) => (
                <tr key={f.id}>
                  <td>{f.customerName}</td>
                  <td>{f.center?.name || "—"}</td>
                  <td><Stars rating={f.rating} /></td>
                  <td>{f.message}</td>
                  <td>{new Date(f.createdAt).toLocaleDateString("en-IN")}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      <h2>Recent enquiries (contact form)</h2>
      {enquiries.length === 0 ? (
        <Empty title="No enquiries yet">Messages from the Contact page will appear here.</Empty>
      ) : (
        <div className="table-wrap">
          <table>
            <thead><tr><th>Name</th><th>Email</th><th>Phone</th><th>Message</th><th>Received</th></tr></thead>
            <tbody>
              {enquiries.map((e) => (
                <tr key={e.id}>
                  <td>{e.name}</td>
                  <td>{e.email}</td>
                  <td>{e.phone || "—"}</td>
                  <td>{e.message}</td>
                  <td>{new Date(e.createdAt).toLocaleDateString("en-IN")}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </>
  );
}
