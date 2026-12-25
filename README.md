# Auto Care — Diploma Project (ASP.NET Web Forms)

Vehicle service booking website for Sangli / Miraj. Customers can find service
centers, add services to cart, book a pickup, and pay (COD / UPI / Card-demo).
Service centers manage their services and booking status. Admin manages
centers/customers and views reports.

> This is the **simple college version** — basic languages only, made to run
> easily in Visual Studio labs and to explain in viva. Nothing else is included.

## Technology (all basic / syllabus-friendly)

| Part | Technology |
|---|---|
| Frontend | ASP.NET Web Forms (.aspx), HTML, Bootstrap 5, CSS |
| Backend | C# (.aspx.cs code-behind), ADO.NET (`SqlConnection`, `SqlCommand`) |
| Database | SQL Server LocalDB — database file included: `App_Data/autocare.mdf` |
| Reports | Crystal Reports (.rpt files in `Report/` folder) |
| Uploads | `FileUpload` control (service-center images in `images/`) |

No React, no Node, no cloud database — everything runs on one college PC.

## How to run (Visual Studio)

1. Install **Visual Studio** (Community, free) with **ASP.NET and web development**
   workload. LocalDB comes with it.
2. Open this folder: **File → Open → Folder**, select the `auto-care` folder
   (or open `Auto care.sln`).
3. Press **F5**. IIS Express starts and the site opens at `Default.aspx`,
   which goes to `user/home.aspx`.
4. Database needs **no setup** — `Web.config` already points to
   `App_Data\autocare.mdf` via `|DataDirectory|`, so the project runs from
   any folder/path (earlier versions had a fixed `D:\...` path — fixed).

> Crystal Reports viewer needs the free **Crystal Reports runtime for .NET**
> installed on that PC; without it only the `Report/` pages fail, the main
> site still runs.

## Flow of the project

```
Guest (user/)  →  browse centers/services  →  Register / Login
Customer       →  Search services → Add to Cart → Booking (pickup request)
               →  Payment  →  Bill (mybill.aspx)  →  Feedback
Service Center →  Add Services  →  Process Booking (update status)
Admin          →  Dashboard counts, Manage Admin, Categories, Reports (PDF)
```

Folders: `user/` (public + registration/logins), `customer/` (after login),
`service center/` (workshop panel), `admin/` (admin panel), `Report/`.

## Demo flow for viva

1. **Register** a new customer (`user/registration.aspx`) — new accounts are
   created in the included database, so no fixed demo password is needed.
2. Login → **Search Services** → **Add to Cart** → **Book Service**
   (date/time slot auto-filled, vehicle + pickup address) → **Payment**
   (COD, UPI with QR image, or Card-demo; GST 18% + Discount 5% + 2% charges
   calculated on the bill) → **My Bill**.
3. Login as a service center (`user/servicelogin.aspx`) → **Process Booking**
   → change status (In Process / Completed). Status email is optional
   (see below).
4. Login as admin → dashboard counts + **Report/** pages export PDF bills.

## Good viva points in this code

- **Master Pages** — one layout per role (`user.master`, `customer.master`, …)
- **Session** — login email/name stored in `Session` and reused on booking/bill pages
- **ADO.NET** — connection string kept only in `Web.config`; login/registration/
  booking/payment queries use **parameters** (`@Email`, `@Password`, …)
- **GridView + SqlDataSource** for listings, **FileUpload** for center photos
- **Crystal Reports** — data filled into a `DataSet`, report exported to PDF

## Project Structure

```
Auto care/
├── Default.aspx            → opens user/home.aspx
├── Web.config              → connection string + settings (only place for DB/email config)
├── App_Data/autocare.mdf   → SQL Server LocalDB database (included, no setup)
├── Content/site.css        → shared frontend design (all pages)
├── Scripts/                → Bootstrap JS
├── images/                 → center photos, logo, QR code
├── user/                   → public pages, registration, all logins
├── customer/               → customer panel (services, cart flow, booking, payment, bill, feedback)
├── service center/         → workshop panel (add services, process bookings)
├── admin/                  → admin panel (dashboard, categories, manage admin)
├── Report/                 → Crystal Reports (.rpt) pages
├── App_Code/               → typed DataSet (DataSet.xsd)
└── Documentation/          → PROJECT_REPORT.md + proposal/notes PDFs
```

**For submission:** see `Documentation/PROJECT_REPORT.md` (abstract, modules,
database tables, testing, viva points). Attach screenshots from the running
site (Home, Registration, Booking, Bill, Admin Dashboard, one PDF report).

## Notes

- **Passwords** are stored as entered in the database (kept simple for diploma
  explanation, same as the original project).
- **Email (optional):** `service center/processbooking.aspx` can email booking
  status if you set a real Gmail address + App Password in `Web.config`
  (`smtpUsername` / `smtpPassword`). Left as `CHANGE_ME` by default — the
  status update works without it.
- **Payment:** COD/UPI/Card buttons only record the payment in the `Payment`
  table (demo). No real gateway/key is included — kept basic on purpose.
