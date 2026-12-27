-- =============================================================================
-- Migration: 001_add_user_signup_fields.sql
-- Safe, non-destructive alteration for existing deployed Supabase PostgreSQL DB
-- Preserves all existing users, bookings, and foreign-key relationships.
-- =============================================================================

BEGIN;

-- 1. Add full_name column to existing users table if not already present
ALTER TABLE users
  ADD COLUMN IF NOT EXISTS full_name VARCHAR(150) DEFAULT NULL;

-- 2. Backfill users.full_name from user_profiles where missing
UPDATE users u
SET full_name = p.full_name
FROM user_profiles p
WHERE p.user_id = u.user_id
  AND u.full_name IS NULL
  AND p.full_name IS NOT NULL;

-- 3. Normalize existing non-null emails to trimmed lowercase (only when no collision)
UPDATE users u
SET email = LOWER(TRIM(u.email))
WHERE u.email IS NOT NULL
  AND u.email <> LOWER(TRIM(u.email))
  AND NOT EXISTS (
    SELECT 1 FROM users u2
    WHERE u2.user_id <> u.user_id
      AND LOWER(TRIM(u2.email)) = LOWER(TRIM(u.email))
  );

-- 4. Ensure unique indexes exist for email and phone_number (safe if already present)
CREATE UNIQUE INDEX IF NOT EXISTS uq_users_email_idx ON users (email) WHERE email IS NOT NULL;
CREATE UNIQUE INDEX IF NOT EXISTS uq_users_phone_number_idx ON users (phone_number) WHERE phone_number IS NOT NULL;

COMMIT;
