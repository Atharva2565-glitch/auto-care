import Link from "next/link";
import { redirect } from "next/navigation";
import { getSession } from "@/lib/auth";

export default async function CustomerLayout({ children }) {
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  if (session.role !== "CUSTOMER") redirect(session.role === "ADMIN" ? "/admin" : "/center");

  const links = [
    ["/customer", "Dashboard"],
    ["/customer/bookings", "My Bookings"],
    ["/customer/cart", "Cart"],
    ["/customer/profile", "Edit Profile"],
    ["/centers", "Find a Center"],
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
