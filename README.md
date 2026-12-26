# Auto Care â€” Diploma Project (ASP.NET Web Forms)

Vehicle service booking website for Sangli / Miraj. Customers can find service
centers, add services to cart, book a pickup, and pay (COD / UPI / Card-demo).
Service centers manage their services and booking status. Admin manages
centers/customers and views reports.

> This is the **simple college version** â€” basic languages only, made to run
> easily in Visual Studio labs and to explain in viva. Nothing else is included.

## Technology (all basic / syllabus-friendly)

| Part | Technology |
|---|---|
| Frontend | ASP.NET Web Forms (.aspx), HTML, Bootstrap 5, CSS |
| Backend | C# (.aspx.cs code-behind), ADO.NET (`SqlConnection`, `SqlCommand`) |
| Database | SQL Server LocalDB â€” database file included: `App_Data/autocare.mdf` |
| Reports | Printable GridView reports (`Report/` folder) |
| Uploads | `FileUpload` control (service-center images in `images/`) |

No React, no Node, no cloud database â€” everything runs on one college PC.

## How to run (Visual Studio)

1. Install **Visual Studio** (Community, free) with **ASP.NET and web development**
   workload. LocalDB comes with it.
2. Open this folder: **File â†’ Open â†’ Folder**, select the `auto-care` folder
   (or open `Auto care.sln`).
3. Press **F5**. IIS Express starts and the site opens at `Default.aspx`,
   which goes to `user/home.aspx`.
4. Database needs **no setup** â€” `Web.config` already points to
   `App_Data\autocare.mdf` via `|DataDirectory|`, so the project runs from
   any folder/path (earlier versions had a fixed `D:\...` path â€” fixed).

> Report pages are simple printable GridViews - open a report and click
> **Print Report** to save/print. No extra runtime needed.

## Flow of the project

```
Guest (user/)  â†’  browse centers/services  â†’  Register / Login
Customer       â†’  Search services â†’ Add to Cart â†’ Booking (pickup request)
               â†’  Payment  â†’  Bill (mybill.aspx)  â†’  Feedback
Service Center â†’  Add Services  â†’  Process Booking (update status)
Admin          â†’  Dashboard counts, Manage Admin, Categories, Reports (PDF)
```

Folders: `user/` (public + registration/logins), `customer/` (after login),
`service center/` (workshop panel), `admin/` (admin panel), `Report/`.

## Demo flow for viva

1. **Register** a new customer (`user/registration.aspx`) â€” new accounts are
   created in the included database, so no fixed demo password is needed.
2. Login â†’ **Search Services** â†’ **Add to Cart** â†’ **Book Service**
   (date/time slot auto-filled, vehicle + pickup address) â†’ **Payment**
   (COD, UPI with QR image, or Card-demo; GST 18% + Discount 5% + 2% charges
   calculated on the bill) â†’ **My Bill**.
3. Login as a service center (`user/servicelogin.aspx`) â†’ **Process Booking**
   â†’ change status (In Process / Completed). Status email is optional
   (see below).
4. Login as admin â†’ dashboard counts + **Report/** pages export PDF bills.

## Good viva points in this code

- **Master Pages** â€” one layout per role (`user.master`, `customer.master`, â€¦)
- **Session** â€” login email/name stored in `Session` and reused on booking/bill pages
- **ADO.NET** â€” connection string kept only in `Web.config`; login/registration/
  booking/payment queries use **parameters** (`@Email`, `@Password`, â€¦)
- **GridView + SqlDataSource** for listings, **FileUpload** for center photos
- **Reports** - data filled into a `DataTable`, bound to GridView and printed

## Project Structure

```
Auto care/
â”œâ”€â”€ Default.aspx            â†’ opens user/home.aspx
â”œâ”€â”€ Web.config              â†’ connection string + settings (only place for DB/email config)
â”œâ”€â”€ App_Data/autocare.mdf   â†’ SQL Server LocalDB database (included, no setup)
â”œâ”€â”€ Content/site.css        â†’ shared frontend design (all pages)
â”œâ”€â”€ Scripts/                â†’ Bootstrap JS
â”œâ”€â”€ images/                 â†’ center photos, logo, QR code
â”œâ”€â”€ user/                   â†’ public pages, registration, all logins
â”œâ”€â”€ customer/               â†’ customer panel (services, cart flow, booking, payment, bill, feedback)
â”œâ”€â”€ service center/         â†’ workshop panel (add services, process bookings)
â”œâ”€â”€ admin/                  â†’ admin panel (dashboard, categories, manage admin)
â”œâ”€â”€ Report/                 â†’ Printable GridView report pages
â”œâ”€â”€ App_Code/               â†’ typed DataSet (DataSet.xsd)
â””â”€â”€ Documentation/          â†’ PROJECT_REPORT.md + proposal/notes PDFs
```

**For submission:** see `Documentation/PROJECT_REPORT.md` (abstract, modules,
database tables, testing, viva points). Attach screenshots from the running
site (Home, Registration, Booking, Bill, Admin Dashboard, one PDF report).

## Notes

- **Passwords** are stored as entered in the database (kept simple for diploma
  explanation, same as the original project).
- **Email (optional):** `service center/processbooking.aspx` can email booking
  status if you set a real Gmail address + App Password in `Web.config`
  (`smtpUsername` / `smtpPassword`). Left as `CHANGE_ME` by default â€” the
  status update works without it.
- **Payment:** COD/UPI/Card buttons only record the payment in the `Payment`
  table (demo). No real gateway/key is included â€” kept basic on purpose.
