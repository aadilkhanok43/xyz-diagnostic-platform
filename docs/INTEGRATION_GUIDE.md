# Third-Party Integrations & Mock Mode Guide

Every external integration runs safely in **clearly labeled Mock/Sandbox mode** when live credentials are absent:

| Integration | Env Variables Needed for Live | Current Fallback Behavior |
| :--- | :--- | :--- |
| **PostgreSQL (Prisma)** | `STORAGE_MODE=postgres`, `DATABASE_URL` | `local-store.json` relational store (`LOCAL_STORE_PREVIEW`) |
| **Claude AI (Anthropic)** | `ANTHROPIC_API_KEY`, `ANTHROPIC_MODEL` | Database-backed bilingual EN/HI rule responder (`CLAUDE_MOCK`) |
| **WhatsApp Business Cloud API** | `WHATSAPP_ACCESS_TOKEN`, `WHATSAPP_PHONE_NUMBER_ID`, `WHATSAPP_VERIFY_TOKEN` | Logs simulated notifications to `store.notifications` (`WHATSAPP_MOCK`) |
| **Razorpay Gateway** | `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`, `RAZORPAY_MODE` | Creates sandbox mock orders and verifies `sandbox_verified` (`RAZORPAY_SANDBOX_MOCK`) |
| **Meta Marketing API** | `META_ACCESS_TOKEN`, `META_AD_ACCOUNT_ID` | Generates AI copy & enforces Owner Approval (`APPROVED_MOCK`) |
| **Laboratory Partner APIs** | Partner REST credentials | Uses mock partner labs (`isMockPartner: true`) until verified agreements are signed |
