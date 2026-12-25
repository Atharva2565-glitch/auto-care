import Link from "next/link";
import { getSession } from "@/lib/auth";
import { prisma } from "@/lib/prisma";
import { logoutAction } from "@/lib/actions";
import { initials } from "@/lib/utils";

export default async function SiteHeader() {
  const session = await getSession();
  let cartCount = 0;
  if (session?.role === "CUSTOMER") {
    cartCount = await prisma.cartItem.count({ where: { userId: session.id } });
  }
  const dashHref = session?.role === "ADMIN" ? "/admin" : session?.role === "CENTER" ? "/center" : "/customer";

  return (
    <header className="topbar">
      <div className="container topbar-inner">
        <Link href="/" className="logo">
          <span className="logo-mark">AC</span> Auto Care
        </Link>
        <nav className="topnav">
          <Link href="/">Home</Link>
          <Link href="/centers">Service Centers</Link>
          <Link href="/services">Services</Link>
          <Link href="/about">About</Link>
          <Link href="/contact">Contact</Link>
          {session ? (
            <>
              <Link href={dashHref}>Dashboard</Link>
              {session.role === "CUSTOMER" && (
                <Link href="/customer/cart">
                  Cart {cartCount > 0 && <span className="cart-badge">{cartCount}</span>}
                </Link>
              )}
              <span className="user-chip">
                <span className="avatar">{initials(session.name)}</span>
                {session.name}
              </span>
              <form action={logoutAction} style={{ display: "inline" }}>
                <button className="btn sm secondary" type="submit">Logout</button>
              </form>
            </>
          ) : (
            <>
              <Link href="/login">Login</Link>
              <Link href="/register" className="btn sm">Sign Up</Link>
            </>
          )}
        </nav>
      </div>
    </header>
  );
}
