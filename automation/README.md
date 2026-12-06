# n8n Business Automation Workflows — XYZ Diagnostic Platform

Import any `.json` file inside `automation/n8n-workflows/` directly into n8n (`Workflows -> Import from File`).

## Security Requirements
- Set `N8N_WEBHOOK_SECRET` in both `backend/.env` and n8n header authentication.
- Configure `XYZ_API_BASE_URL` (e.g., `http://host.docker.internal:5000/api`) and `WHATSAPP_ACCESS_TOKEN` in n8n Credentials.

## Included 12 Workflows
1. `01-new-booking-notification.json`
2. `02-customer-whatsapp-confirmation.json`
3. `03-admin-booking-alert.json`
4. `04-booking-reminder.json`
5. `05-abandoned-booking-followup.json`
6. `06-phlebotomist-assignment-notification.json`
7. `07-sample-collection-status-update.json`
8. `08-report-uploaded-notification.json`
9. `09-payment-confirmation.json`
10. `10-daily-business-summary.json`
11. `11-weekly-sales-report.json`
12. `12-customer-feedback-collection.json`
