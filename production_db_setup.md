# CineBook — Production MySQL Initialization Guide

Follow these steps to initialize a clean Managed MySQL 8.x database (Railway, Aiven, AWS RDS, DigitalOcean, etc.) without touching your local database.

## 1. Prerequisites
- Managed MySQL 8.x host, port, database name, username, and password.
- `backend/.env` (or cloud environment variables) configured with `NODE_ENV=production`, `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `JWT_SECRET`, and `CLIENT_URL`.

## 2. Import Schema (28 Tables)
`database/schema.sql` creates all 28 InnoDB tables, foreign keys, and indexes (`users.firebase_uid` is nullable for email/password accounts).

```powershell
mysql -h <DB_HOST> -P <DB_PORT> -u <DB_USER> -p < database/schema.sql
```

*(If your managed MySQL provider restricts `CREATE DATABASE` and assigns a fixed database name such as `defaultdb` or `railway`, select that database and strip the `CREATE DATABASE` / `USE movie_booking` lines before importing:)*
```powershell
mysql -h <DB_HOST> -P <DB_PORT> -u <DB_USER> -p <DB_NAME> < database/schema.sql
```

## 3. Import Initial Seed Data
```powershell
mysql -h <DB_HOST> -P <DB_PORT> -u <DB_USER> -p <DB_NAME> < database/seed.sql
```

## 4. Seed 7-Day Demo Show Schedule (Optional)
Run from `backend/` to generate non-overlapping 7-day showtimes and seat inventories:
```powershell
cd backend
node scripts/seedDemoSchedule.js
```

## 5. Create the Production Admin Account
In `NODE_ENV=production`, hardcoded bootstrap admin credentials are disabled. Create your production admin account using environment variables (never commit or print the password):
```powershell
cd backend
$env:ADMIN_EMAIL="admin@your-domain.com"
$env:ADMIN_PASSWORD="your-strong-password-here"
node scripts/createAdmin.js
Remove-Item Env:ADMIN_EMAIL, Env:ADMIN_PASSWORD
```
