import "./globals.css";
import SiteHeader from "@/components/SiteHeader";
import SiteFooter from "@/components/SiteFooter";

export const metadata = {
  title: "Auto Care — Vehicle Service Booking | Sangli, Miraj",
  description:
    "Book car servicing, wash, denting-painting and repairs at trusted service centers in Sangli & Miraj.",
};

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body>
        <SiteHeader />
        <main>{children}</main>
        <SiteFooter />
      </body>
    </html>
  );
}
