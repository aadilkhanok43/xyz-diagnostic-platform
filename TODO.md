# XYZ Diagnostic Platform — Development TODO Checklist

## Phase 1: Project Planning & Architecture
- [x] Inspect workspace and verify installed tools (`node v20.18.0`, `npm 10.8.2`, `git`)
- [x] Design modular system architecture and folder structure
- [x] Write comprehensive PostgreSQL Prisma schema (`backend/prisma/schema.prisma`) & validate with `npx prisma generate`
- [x] Create architecture, roadmap, integration, and database documentation
- [x] Create `docker-compose.yml` for PostgreSQL & n8n

## Phase 2: Frontend (Customer Website)
- [x] Initialize React + Vite + Tailwind CSS project (`frontend/`)
- [x] Configure clean healthcare design system (white canvas, clinical blue & teal palette)
- [x] Build reusable UI primitives (`Navbar`, `Footer`, `TestCard`, `PackageCard`, `StatusBadge`, `AIChatWidget`)
- [x] Implement all 18 Customer Website pages (Home, About, All Tests, Test Details, Packages, Search, Register, Login, Booking Form, Payment, Booking Confirmation, My Bookings, Download Reports, Contact, FAQs, Blog, Privacy Policy, Terms)
- [x] Verify frontend production build (`npm run build`)

## Phase 3: Backend & Database
- [x] Initialize Node.js + Express.js + Prisma backend (`backend/`)
- [x] Implement security middleware (Helmet, CORS, Rate Limiting, Zod validation, JWT + RBAC, bcrypt hashing, Audit logs)
- [x] Build REST APIs for Auth, Catalog, Bookings, Razorpay Sandbox/Live Payments, Protected Report Uploads & Downloads, Support Tickets
- [x] Connect Frontend to Backend APIs with honest fallback preview handling

## Phase 4: Centralized CRM & Admin Dashboard
- [x] Build backend CRM APIs (Dashboard KPIs, Customers, Patients, Leads, Bookings, Phlebotomists, Mock Laboratories & Margin Calculator, Commissions, Complaints, Staff/Roles, Audit Logs, CSV Export)
- [x] Build multi-tab Admin Dashboard UI (`frontend/src/pages/admin/AdminDashboardPage.jsx`)

## Phase 5: AI & Automation
- [x] Integrate Claude AI service with bilingual EN/HI & strict non-diagnostic safety guardrails (labeled Mock fallback when `ANTHROPIC_API_KEY` is unset)
- [x] Integrate Official WhatsApp Business Cloud API webhook & sender service (labeled Mock mode when Meta credentials are unset)
- [x] Build AI Sales Assistant (auto lead capture, abandoned cart tracking, human staff takeover, daily sales report)
- [x] Build AI Marketing Automation module with mandatory Owner (`SUPER_ADMIN`) Approval Gate for paid ads/budgets
- [x] Create 12 importable n8n workflow JSON templates in `automation/n8n-workflows/`

## Phase 6: Phlebotomist Android App (Flutter)
- [x] Build Flutter codebase (`mobile-app/`) with secure token auth, assigned-only bookings, Google Maps navigation, QR/barcode scanner, sample collection & payment tracking, daily history, and admin contact
- [ ] Run `flutter pub get` and Android APK build on a machine with Flutter SDK + Android Studio installed

## Phase 7: Testing & Verification
- [x] Automated backend API, RBAC isolation, Razorpay sandbox, protected report upload/download, AI safety & marketing approval tests (`8/8` passing)
- [x] Frontend Vite production build verified (`0` errors)

## Phase 8: Deployment & Live Integration Activation (Pending Owner Credentials)
- [x] Prepare `docs/DEPLOYMENT.md`, `docs/INTEGRATION_GUIDE.md`, `.env.example`, and `docker-compose.yml`
- [ ] Provision PostgreSQL instance & run `npx prisma migrate deploy && npm run prisma:seed` with `STORAGE_MODE=postgres`
- [ ] Configure live credentials for Claude API, WhatsApp Business Cloud API, Razorpay Live, Meta Ads, and verified Laboratory Partner APIs
