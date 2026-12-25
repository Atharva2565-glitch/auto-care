import Link from "next/link";
import { loginAction } from "@/lib/actions";

export default async function LoginPage({ searchParams }) {
  const sp = await searchParams;
  return (
    <div className="container">
      <div className="auth-wrap card">
        <h1 style={{ marginTop: 0 }}>Welcome back</h1>
        <p style={{ color: "var(--muted)" }}>Login for customers, service centers and admin — one form for everyone.</p>
        {sp.error && <div className="error-box">{sp.error}</div>}
        {sp.ok && <div className="ok-box">{sp.ok}</div>}
        <form action={loginAction}>
          <label>Email</label>
          <input name="email" type="email" required placeholder="you@example.com" autoComplete="username" />
          <label>Password</label>
          <input name="password" type="password" required placeholder="••••••••" autoComplete="current-password" />
          <button className="btn" type="submit" style={{ width: "100%", justifyContent: "center", marginTop: 20 }}>Login</button>
        </form>
        <p style={{ fontSize: 14.5, marginTop: 16 }}>
          New customer? <Link href="/register">Create an account</Link>
          <br />Service center owner? <Link href="/register-center">Register your center</Link>
        </p>
        <div className="demo-box">
          <b>Demo accounts (password in README):</b>
          <br />Admin — admin@autocare.com
          <br />Customer — customer@demo.com
          <br />Center — babar@demo.com (same password pattern)
        </div>
      </div>
    </div>
  );
}
