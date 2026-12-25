import Link from "next/link";
import { redirect } from "next/navigation";
import { getSession } from "@/lib/auth";

export default async function AdminLayout({ children }) {
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  if (session.role !== "ADMIN") redirect(session.role === "CENTER" ? "/center" : "/customer");

  const links = [
    ["/admin", "Dashboard"],
    ["/admin/centers", "Service Centers"],
    ["/admin/customers", "Customers"],
    ["/admin/bookings", "Bookings"],
    ["/admin/reports", "Reports"],
  ];
  return (
    <div className="container">
      <nav className="tabs">
        {links.map(([href, label]) => (
          <Link key={href} href={href}>{label}</Link>
        ))}
      </nav>
      {children}
    </div>
  );
}
