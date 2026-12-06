# Database Schema Documentation

The primary PostgreSQL database is defined in [schema.prisma](file:///c:/Users/Abdul%20rehman/Downloads/xyz-diagnostic-platform/backend/prisma/schema.prisma).

## Core Entity Groups

1. **Identity & RBAC**: `User`, `Role`, `Permission`, `RolePermission`, `AuditLog`
2. **Customers & Consent**: `Customer`, `Patient`, `ConsentRecord`
3. **Modular Diagnostic Catalog**: `ServiceCategory` (Pathology + future MRI, CT, X-Ray, Ultrasound, ECG), `Test`, `Package`, `PackageTest`
4. **Laboratory Partner Network**: `Laboratory`, `LaboratoryTest` (stores partner B2B cost vs customer selling price for automated margin calculation)
5. **Booking & Financial Ledger**: `Booking`, `BookingItem`, `Payment`, `CommissionRecord`
6. **Sample Logistics & Reports**: `Phlebotomist`, `Assignment`, `Sample`, `Report`
7. **CRM, AI & Marketing**: `Lead`, `ConversationMessage`, `Notification`, `Complaint`, `MarketingCampaign`

## Key Indexes & Constraints

- Unique `bookingCode` (e.g., `XYZ-2026-000101`) on `Booking` for customer tracking.
- Unique `(laboratoryId, testId)` on `LaboratoryTest` so each partner has deterministic B2B cost mapping.
- Indexed foreign keys on `customerId`, `status`, `collectionDate`, `assignedPhlebotomistId`, and `createdAt` for fast dashboard aggregations.
