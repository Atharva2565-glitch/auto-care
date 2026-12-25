# Auto Care — Vehicle Service Booking (Sangli · Miraj)

A complete, modern rebuild of the original ASP.NET Web Forms project as a **Next.js full-stack app**
with proper frontend + backend, secure login, and a real database.

## Features

| Area | What's included |
|---|---|
| **Public** | Home, service-center listing with search/city filter, service catalogue with category filter, center detail pages, About, Contact + feedback forms |
| **Customer** | Register/login, dashboard, cart (per center), booking with pickup slot + vehicle details, demo payment (COD / UPI / Card), printable GST bill, cancel booking, rate completed service, edit profile |
| **Service Center** | Separate registration/login, dashboard with earnings, add/edit/delete own services, process bookings (status updates) |
| **Admin** | Dashboard stats, manage centers & customers, all bookings with status control, reports (revenue by center, feedback, enquiries) + **CSV export** |

**Billing:** Subtotal → 5% discount above ₹5,000 → 18% GST → total (shown on every bill).

## Demo accounts (after seeding)

| Role | Email | Password |
|---|---|---|
| Admin | `admin@autocare.com` | `admin123` |
| Customer | `customer@demo.com` | `demo123` |
| Service center (all seeded centers) | `babar@demo.com`, `shree@demo.com`, `balaji@demo.com`, `chiman@demo.com`, `datta@demo.com`, `mahavir@demo.com`, `js@demo.com`, `lucky@demo.com` | `demo123` |

Seeded centers use the real Sangli/Miraj workshop names from the original project
(Babar, Shree, Balaji, Chiman, Datta, Mahavir, JS Auto Works, New Lucky).

## Run locally

Requirements: **Node.js 18+**.

```bash
npm install
copy .env.example .env           # Windows  (on macOS/Linux: cp .env.example .env)
npm run db:push                  # create SQLite database from prisma/schema.prisma
npm run db:seed                  # load demo centers, services, users
npm run dev                      # http://localhost:3000
```

> The schema now targets **PostgreSQL** (Neon free tier). Put your Neon connection
> string in `.env` as `DATABASE_URL` (see `.env.example`). Prisma reads `.env`
> (Next.js also reads it). Set a long random `SESSION_SECRET` too.
> `.env` is git-ignored — never commit real secrets.
> (For offline SQLite dev, temporarily change `provider` to `"sqlite"` in
> `prisma/schema.prisma` and use `DATABASE_URL="file:./dev.db"`.)

Production build check: `npm run build`

## Tech stack

- **Frontend/backend:** Next.js 15 (App Router, React 19, Server Actions, API routes)
- **Database:** Prisma ORM — SQLite locally, **Postgres in production** (see below)
- **Auth:** scrypt password hashing + signed http-only session cookies (no plain-text passwords)
- **Payments:** demo checkout (COD / UPI / Card). To go live, wire Stripe keys into
  `src/app/customer/bookings/[id]/page.jsx` flow / a new `/api/checkout` route — never commit secret keys.

## Deploy live (free) — Vercel + Neon Postgres

1. Create a free Postgres database at [neon.tech](https://neon.tech) and copy its connection string.
2. Push this repo to GitHub (`auto-care`, public).
3. On [vercel.com](https://vercel.com) → *Add New Project* → import `auto-care`.
4. Set environment variables:
   - `DATABASE_URL` = your Neon Postgres URL (`postgresql://…?sslmode=require`)
   - `SESSION_SECRET` = a long random string
5. The schema already targets `postgresql`. Run `npx prisma db push` + `node prisma/seed.js` **once** against the production URL (from your machine with that direct `DATABASE_URL` set — use the non-pooled URL for this, pooled URL for the app), then redeploy.

## Project structure

```
src/app/            routes: /, /centers, /services, /login, /register[-center],
                    /customer/*, /center/*, /admin/*, /api/reports/bookings.csv
src/lib/            prisma client, auth (hash/session), server actions, utils
src/components/     header, footer, status/stars UI helpers, print button
prisma/             schema.prisma + seed.js (Sangli demo data)
```

## Security notes (fixed vs. the original Web Forms app)

- ✅ Parameterised ORM queries everywhere (no SQL injection)
- ✅ Passwords hashed with scrypt (never stored plain-text)
- ✅ Secrets only via environment variables — none committed
- ✅ Role-guarded dashboards (customer / center / admin sessions are enforced server-side)

## Pushing to GitHub

```powershell
# 1) Create an empty public repo named "auto-care" at https://github.com/new
# 2) Then from this folder:
git remote add origin https://github.com/<YOUR-USERNAME>/auto-care.git
git push -u origin main
```
