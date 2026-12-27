# CineBook — Supabase PostgreSQL Production Setup Guide

## 1. Create a Supabase Project
1. Sign in to [Supabase](https://supabase.com) and create a new project.
2. Save your **Database Password**.
3. Open **Connect** (top bar) -> **Connection String** -> **Session pooler** (recommended for Render/IPv4 compatibility on port `5432`) or **Direct connection**.

## 2. Initialize Schema & Seed Data
1. In the Supabase Dashboard, open **SQL Editor**.
2. Paste and run the full contents of `database/schema.sql` (creates all 28 tables, constraints, indexes, and `updated_at` triggers).
3. Paste and run `database/seed.sql` (populates initial cities, movies, theatres, screens, seats, shows, events, offers, and syncs identity sequences).

Alternatively, using `psql`:
```bash
psql "$DATABASE_URL" -f database/schema.sql
psql "$DATABASE_URL" -f database/seed.sql
```

## 3. Configure Backend (Render / Local)
Set these environment variables in your backend `.env` or Render dashboard:
```env
NODE_ENV=production
DATABASE_URL=postgresql://postgres.<project-ref>:<password>@aws-0-<region>.pooler.supabase.com:5432/postgres
DB_SSL=true
JWT_SECRET=<your-strong-random-jwt-secret>
CLIENT_URL=https://your-frontend.vercel.app
```

## 4. Create Initial Production Admin
From `backend/`, run once with your production `DATABASE_URL`:
```bash
ADMIN_EMAIL=admin@yourdomain.com ADMIN_PASSWORD="StrongPassword123!" node scripts/createAdmin.js
```
