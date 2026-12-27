-- =============================================================================
-- Rollback: 001_rollback_user_signup_fields.sql
-- Reverts 001_add_user_signup_fields.sql without touching existing user rows
-- =============================================================================

BEGIN;

DROP INDEX IF EXISTS uq_users_email_idx;
DROP INDEX IF EXISTS uq_users_phone_number_idx;

ALTER TABLE users
  DROP COLUMN IF EXISTS full_name;

COMMIT;
