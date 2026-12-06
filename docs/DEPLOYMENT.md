# Deployment & Production Operations Guide

## 1. Prerequisites
- Linux VPS / Cloud VM (Ubuntu 24.04 LTS) or Managed Node/Docker Hosting
- PostgreSQL 16+ (via managed RDS/Supabase/Neon or Docker Compose)
- Domain with TLS/HTTPS (Nginx + Certbot Let's Encrypt)
- Official credentials for:
  - `ANTHROPIC_API_KEY` (Claude API)
  - `WHATSAPP_ACCESS_TOKEN` & `WHATSAPP_PHONE_NUMBER_ID` (Meta WhatsApp Cloud API)
  - `RAZORPAY_KEY_ID` & `RAZORPAY_KEY_SECRET` (Switch `RAZORPAY_MODE=LIVE` after KYC verification)
  - `META_ACCESS_TOKEN` & `META_AD_ACCOUNT_ID` (Optional for live Meta Ads)

## 2. Database Setup & Migrations
```bash
docker compose up -d postgres n8n
cd backend
cp .env.example .env
# Edit .env: set STORAGE_MODE=postgres, DATABASE_URL, strong JWT_SECRET, and API keys
npx prisma migrate deploy
npm run prisma:seed
```

## 3. Build Frontend & Run Backend
```bash
cd frontend
npm install
npm run build
# Serve frontend/dist via Nginx and proxy /api/* -> http://127.0.0.1:5000
```

## 4. Automated PostgreSQL Backups (Cron)
```bash
0 2 * * * pg_dump "$DATABASE_URL" | gzip > /var/backups/xyz_diag_$(date +\%F).sql.gz
```

## 5. Security Checklist Before Go-Live
- [ ] Replace `JWT_SECRET` with a 64+ character cryptographically random secret
- [ ] Enable HTTPS (`443`) and redirect all HTTP (`80`) traffic
- [ ] Restrict `FRONTEND_URL` CORS origin to your production domain
- [ ] Verify signed partner laboratory agreements before disabling `isMockPartner` flags
- [ ] Test WhatsApp webhook verification over HTTPS (`/api/ai/whatsapp/webhook`)
