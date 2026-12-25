import Link from "next/link";
import { redirect } from "next/navigation";
import { getSession } from "@/lib/auth";

export default async function CenterLayout({ children }) {
  const session = await getSession();
  if (!session) redirect("/login?error=Please+login+first");
  if (session.role !== "CENTER") redirect(session.role === "ADMIN" ? "/admin" : "/customer");

  const links = [
    ["/center", "Dashboard"],
    ["/center/services", "My Services"],
    ["/center/bookings", "Process Bookings"],
    [`/centers/${session.centerId}`, "My Public Page"],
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
