# System Architecture — XYZ Diagnostic Platform

## 1. High-Level Architecture

XYZ Diagnostic Platform follows a modular, service-oriented architecture centered around a **single source-of-truth PostgreSQL database** accessed via Prisma ORM and a secured Node.js/Express REST API.

```
+---------------------------+     +---------------------------+     +---------------------------+
|   Customer Web Portal     |     |   CRM & Admin Dashboard   |     | Phlebotomist Flutter App  |
| React + Vite + Tailwind   |     | React + Vite + Tailwind   |     | Android (Dart / Material) |
+-------------+-------------+     +-------------+-------------+     +-------------+-------------+
              |                                 |                                 |
              +---------------------------------+---------------------------------+
                                                | HTTPS / REST API (JWT + RBAC)
                                                v
+-----------------------------------------------------------------------------------------------+
|                            Node.js + Express.js Modular API Server                            |
|  - Auth & RBAC Middleware     - Rate Limiting & Helmet      - Zod Validation & Audit Logger  |
|  - Booking & Slot Engine      - CRM & Margin Engine         - Protected Report Streamer       |
|  - Claude AI Chatbot (HI/EN)  - AI Sales & Recovery Engine  - AI Marketing (Approval Gated)   |
+------+------------------------+------------------------+------------------------+-------------+
       |                        |                        |                        |
       v                        v                        v                        v
+--------------+      +-------------------+    +-------------------+    +-------------------+
| PostgreSQL   |      | Official WhatsApp |    | Razorpay Gateway  |    | n8n Automation    |
| (Prisma ORM) |      | Business Cloud    |    | (Sandbox / Live)  |    | 12 Workflows      |
+--------------+      +-------------------+    +-------------------+    +-------------------+
```

## 2. Folder Structure

```
xyz-diagnostic-platform/
├── frontend/                  # Customer Website (18 pages) + CRM/Admin Dashboard
│   ├── src/
│   │   ├── components/        # Reusable UI, layout, booking & AI chat components
│   │   ├── context/           # Auth, Cart/Booking, and App state providers
│   │   ├── data/              # Structured test catalog & demo fallback datasets
│   │   ├── pages/             # All 18 customer pages + admin/CRM modules
│   │   ├── services/          # API client with auth headers & error handling
│   │   └── utils/             # Formatters, validators, CSV export helpers
├── backend/                   # Express REST API + Prisma ORM
│   ├── prisma/
│   │   ├── schema.prisma      # PostgreSQL relational schema
│   │   └── seed.js            # Development & demo data seeder
│   ├── src/
│   │   ├── config/            # Environment & integration mode flags
│   │   ├── middleware/        # JWT auth, RBAC permissions, rate limit, audit log, upload
│   │   ├── routes/            # Modular route handlers (auth, catalog, bookings, crm, ai, etc.)
│   │   ├── services/          # Claude AI, WhatsApp Cloud, Razorpay, Lab Margin, Sales, Reports
│   │   └── utils/             # Booking ID generator, validators, CSV builder
│   └── tests/                 # API & permission integration tests
├── mobile-app/                # Flutter Android App for Phlebotomists
│   └── lib/
│       ├── models/            # Assigned booking & sample models
│       ├── services/          # Authenticated API client
│       └── screens/           # Login, Assigned Jobs, Job Detail, QR Scan, History, Admin Chat
├── automation/                # n8n automation workflows
│   └── n8n-workflows/         # 12 importable n8n workflow JSON templates
└── docs/                      # Architecture, Database, API, Roadmap & Deployment guides
```

## 3. Modular Future-Proofing (Diagnostics Expansion)

Every `Test` and `Package` belongs to a `ServiceCategory` (`modality`: `PATHOLOGY`, `RADIOLOGY_MRI`, `RADIOLOGY_CT`, `RADIOLOGY_XRAY`, `ULTRASOUND`, `CARDIOLOGY_ECG`).
- Pathology tests support home sample collection (`homeCollectionAvailable = true`).
- Radiology/Imaging services automatically configure center-visit slots and equipment preparation notes without rewriting booking or CRM tables.

## 4. Security & Indian Healthcare Compliance Alignment

- **Digital Personal Data Protection (DPDP) Act Alignment**: Explicit customer consent capture (`ConsentRecord`) with timestamp, purpose, and retention preferences.
- **Role-Based Access Control (RBAC)**:
  - `CUSTOMER`: Own profile, patients, bookings, and own reports.
  - `PHLEBOTOMIST`: Strictly assigned bookings and minimum required collection address/contact fields; zero access to financial margins or unrelated customers.
  - `LAB_PARTNER`: Assigned lab orders and report upload only.
  - `STAFF` / `SALES_AGENT`: CRM leads, bookings, complaints, and customer support.
  - `ADMIN` / `SUPER_ADMIN`: Full business analytics, pricing, margins, staff, and paid marketing budget approval.
- **Protected Report Downloads**: Reports are never served from public unauthenticated directories; access requires JWT ownership/role validation and logs every download in `AuditLog`.
- **AI Medical Safety Guardrail**: The Claude AI assistant enforces strict system prompts prohibiting diagnosis, prescriptions, or medical interpretation of lab results.
