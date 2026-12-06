# Development Roadmap — XYZ Diagnostic Platform

| Phase | Milestone | Key Deliverables | Status |
| :--- | :--- | :--- | :--- |
| **Phase 1** | Project Planning & Architecture | Environment audit, folder structure, Prisma PostgreSQL schema (`prisma generate` passed), docs, Docker Compose | Completed |
| **Phase 2** | Customer Frontend (18 Pages) | Vite + React + Tailwind healthcare UI, all 18 customer pages, multi-test booking flow, `vite build` passed | Completed |
| **Phase 3** | Backend & Database APIs | Express server, JWT + RBAC, Booking & Margin engine, Razorpay sandbox/mock, Protected report upload/download | Completed (Local Store verified; PostgreSQL ready via Prisma) |
| **Phase 4** | Centralized CRM & Admin Dashboard | Multi-tab CRM Dashboard, live KPIs, lab partner pricing & margin ledger, phlebotomist dispatch, CSV export | Completed |
| **Phase 5** | AI & Business Automation | Claude AI bilingual (HI/EN) chatbot, WhatsApp Cloud API webhook + mock, AI Sales takeover, Owner-gated AI Marketing, 12 n8n workflows | Completed (Mock modes active until API keys configured) |
| **Phase 6** | Phlebotomist Android App | Flutter Dart codebase (`mobile-app/`) with assigned-only bookings, navigation, QR/barcode scan, sample & cash confirmation | Code Complete (Requires Flutter SDK to compile APK) |
| **Phase 7** | Testing & QA | Backend `npm test` (`8/8` passing) & Frontend `vite build` passing | Completed |
| **Phase 8** | Deployment Readiness | Deployment guide, integration checklist, Docker Compose, backup cron guide | Ready for Owner Credentials & Hosting |
