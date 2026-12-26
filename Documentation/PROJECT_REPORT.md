# AUTO CARE â€” Vehicle Service Booking System
## Project Report (for submission / viva)

> Fill the placeholders in brackets before printing/submitting.

- **Project Title:** Auto Care â€” Vehicle Service Management System
- **Submitted by:** [Student Name], Roll No. [____]
- **Class / Course:** [Diploma in Computer / Information Technology]
- **Institute:** [College Name]
- **Guide:** [Guide Teacher Name]
- **Academic Year:** [2025â€“26]

---

## 1. Abstract
Auto Care is a web-based vehicle service booking system built with ASP.NET
Web Forms (C#) and SQL Server. Vehicle owners can search nearby service
centers, view services with charges, add services to a cart, book a pickup
appointment, pay by COD/UPI/Card (demo), view their bill, and give feedback.
Service centers manage their services and booking status from their own
panel, and the admin manages centers, categories, admins and PDF reports.
The project replaces manual register/phone-based booking with one online system.

## 2. Introduction
Vehicle owners in a city like Sangli/Miraj face problems finding a trusted
workshop, knowing charges in advance, and scheduling service conveniently.
Auto Care solves this by listing verified local service centers with their
services and prices on one website, allowing online booking with pickup.

## 3. Objectives
1. Provide service-center and service information online with charges.
2. Allow customers to register, login and book services online.
3. Give service centers a panel to manage services and booking status.
4. Give admin control over centers, categories, admins and reports.
5. Generate bills (with GST/discount calculation) and PDF reports.

## 4. Scope
- **In scope:** public browsing, customer registration/login, cart, booking
  with pickup date/time, demo payment, bill, feedback, center panel,
  admin panel and printable reports.
- **Out of scope:** real payment-gateway charges, live GPS tracking,
  mobile app, SMS notifications.

## 5. Users / Actors
| Actor | Work |
|---|---|
| Guest | Views home, centers, services, about/contact |
| Customer | Registers, books services, pays (demo), views bill, feedback |
| Service Center | Registers center, adds services, processes bookings |
| Admin | Manages admins/categories, views dashboard counts and reports |

## 6. Modules
1. **User module (`user/`)** â€” home, about, contact, service-center list,
   customer registration/login, service-center registration/login, combined login.
2. **Customer module (`customer/`)** â€” dashboard pages: search services,
   services + add-to-cart, booking (pickup request), payment, bill,
   edit profile, feedback, cancel booking.
3. **Service Center module (`service center/`)** â€” add/update/delete services,
   process bookings (status update; optional status email).
4. **Admin module (`admin/`)** â€” dashboard counts, manage admin, manage category.
5. **Report module (`Report/`)** â€” Printable GridView reports for booking, customer,
   payment, service, service-center, feedback, enquiry, registration and
   date/city-wise pickup requests.

## 7. Technology Used
| Layer | Technology |
|---|---|
| Presentation | ASP.NET Web Forms (.aspx), HTML, Bootstrap 5, CSS (`Content/site.css`) |
| Business logic | C# code-behind (`.aspx.cs`) |
| Data access | ADO.NET â€” `SqlConnection`/`SqlCommand`/`SqlDataAdapter`, parameterized queries, `GridView` + `SqlDataSource` |
| Database | SQL Server LocalDB (`App_Data/autocare.mdf`, included) |
| Reports | Printable GridView reports (Print button) |
| IDE / Server | Visual Studio + IIS Express |

## 8. System Design (simple flow)
```
Guest â†’ Register/Login (Customer) â†’ Search Services â†’ Add to Cart
      â†’ Booking (pickuprequest + pickupreqdetails) â†’ Payment
      â†’ Bill (mybill) â†’ Feedback

Service Center panel â†’ Add Services â†’ Process Booking (status update)
Admin panel          â†’ Dashboard / Manage Category / Reports (PDF)
```
Session handling: after login the user's email/name is stored in
`Session[...]`, which booking, cart and bill pages reuse.
Billing: Price â†’ Discount 5% â†’ GST 18% â†’ Service charge 2% â†’ Net Amount.

## 9. Database Design (tables used in `autocare.mdf`)
Verify exact columns in Visual Studio â†’ Server Explorer â†’ autocare.mdf.

| Table | Purpose |
|---|---|
| `Customer` | Customer id, name, address, mobile, email, password |
| `Servicecenter` | Center id, name, password, mobile, location, time, services, email, address, image |
| `service` | Service id, service name, center name, charges |
| `category` | Category id, name, image |
| `Admin` | Admin id, name, password |
| `cart` | Customer name, service id/name, charges, service center |
| `pickuprequest` | Booking id, customer, email, address, contact, details, center, date, time, status, total |
| `pickupreqdetails` | Per-booking service lines |
| `Payment` | Payment id, customer, GST/total/discount/net, mode, transaction id |
| `Feedback` | Name, email, mobile, rating, message |
| `Booking`, `Location`, `notification`, `Enquiry`, `Registration` | Supporting/report tables used by report pages |

## 10. Implementation Highlights (viva points)
- One **Master Page per role** (`user.master`, `customer.master`,
  `servicecenter.master`, `admin.master`) â€” same header/footer everywhere.
- **Connection string only in `Web.config`** â€” all pages create the
  connection from `ConfigurationManager.ConnectionStrings`.
- **Parameterized queries** on login/registration/booking/payment pages.
- **Session-based cart** and booking flow; `SqlDataSource` + `GridView`/`DataList` for listings.
- **FileUpload** for service-center/category images.
- **Reports**: data filled into a `DataTable`, bound to GridView and printed
  exported with `ExportToHttpResponse(... PortableDocFormat ...)`.

## 11. Testing
| Test | Steps | Expected |
|---|---|---|
| T1 | Register new customer | Record created in `Customer`, success alert |
| T2 | Login with wrong password | "Login failed" alert, no session |
| T3 | Add service to cart | Row appears in `cart` table / booking grid |
| T4 | Book appointment | `pickuprequest` + details created, redirected to payment |
| T5 | Payment (COD/UPI/Card demo) | `Payment` row created, success page |
| T6 | Center updates booking status | Status changes in `pickuprequest` |
| T7 | Admin report page | Report GridView opens with data and Print works |

*Report pages need no extra runtime - use the Print button to save as PDF.

## 12. Advantages & Limitations
**Advantages:** no manual register, transparent charges, pickup scheduling,
separate panels per user type, PDF records for office use.
**Limitations:** payment is demo-mode only, passwords are stored simply
(college-level scope), single-server (IIS Express) deployment, no mobile app.

## 13. Future Scope
Real payment gateway (Razorpay/Stripe), SMS/email notifications on every
status change, service reminders, GPS pickup tracking, hashed passwords,
and a mobile app.

## 14. Conclusion
Auto Care demonstrates a complete multi-user web application using
ASP.NET, ADO.NET, SQL Server and printable GridView reports - covering
authentication, CRUD operations, session cart, billing calculations
and report generation in one system.

## 15. References
- Microsoft Learn â€” ASP.NET Web Forms & ADO.NET documentation
- Bootstrap 5 documentation (getbootstrap.com)
- ASP.NET GridView and printing (Report folder)
- W3Schools â€” HTML/CSS/SQL tutorials

---
*Screenshots to attach before submission: Home, Service Centers list,
Customer Registration, Booking page, Payment/Bill page, Service Center
dashboard, Admin dashboard, and one PDF report.*
