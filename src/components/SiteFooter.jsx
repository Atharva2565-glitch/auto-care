import Link from "next/link";

export default function SiteFooter() {
  return (
    <footer className="site">
      <div className="container">
        <div className="foot-grid">
          <div>
            <h4>Auto Care</h4>
            <p style={{ lineHeight: 1.7, margin: 0 }}>
              Trusted vehicle service booking for Sangli, Miraj, Kupwad, Islampur and Tasgaon.
              Book servicing, car wash, denting-painting and repairs online.
            </p>
          </div>
          <div>
            <h4>Quick Links</h4>
            <Link href="/">Home</Link>
            <Link href="/centers">Service Centers</Link>
            <Link href="/services">Services</Link>
            <Link href="/register">Register</Link>
            <Link href="/register-center">Register Your Center</Link>
          </div>
          <div>
            <h4>Contact</h4>
            <p style={{ lineHeight: 1.9, margin: 0 }}>
              Vishrambag, Sangli, Maharashtra
              <br />Mon–Sat: 9:00 AM – 8:00 PM
              <br />support@autocare.example
            </p>
          </div>
        </div>
        <div className="foot-bottom">
          <span>© {new Date().getFullYear()} Auto Care. All rights reserved.</span>
          <span>Reliable vehicle care, made simple.</span>
        </div>
      </div>
    </footer>
  );
}
