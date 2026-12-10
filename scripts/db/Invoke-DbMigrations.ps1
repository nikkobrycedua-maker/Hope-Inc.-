

# S1-DBA-01 — Team Database Setup

## 1. Purpose

This document describes the team's database setup standards and procedures for the Hope Inc. ERP project. It covers PostgreSQL/Supabase configuration, migration management, validation, security, and team responsibilities.

## 2. Technology

- Database: PostgreSQL
- Database platform: Supabase
- Migration format: Versioned SQL files
- Local development: Supabase CLI where required
- Docker: Not required for the student setup documented in `Student-Database-Setup.md`

## 3. Repository locations

Use the existing repository structure. Expected database-related locations include:

- `backend/supabase/migrations/` — versioned SQL migrations
- `backend/supabase/seed.sql` — seed data, if maintained by the project
- `scripts/db/` — database helper scripts
- `docs/DBadmin/` — database administration documentation

Do not create duplicate schema or migration directories without first checking the existing project structure.

## 4. Initial setup

1. Clone the repository and switch to the correct working branch.
2. Review the Student Guide and approved database design.
3. Inspect the existing Supabase configuration.
4. Review existing migration files and migration history.
5. Confirm the correct Supabase project before running any database command.
6. Keep credentials in environment variables or approved secret storage. Never commit credentials.

## 5. Migration standards

- Store schema changes in versioned `.sql` migration files.
- Use the naming convention `YYYYMMDDHHMMSS_description.sql`.
- Use descriptive names such as `create_student_profiles.sql`.
- Review existing tables, relationships, constraints, and indexes before writing changes.
- Keep each migration focused and reviewable.
- Do not silently modify or rewrite migrations that have already been applied to a shared environment.
- Include comments where SQL behavior is not obvious.

## 6. Validation and review

Before a migration is approved:

1. Review the SQL and its intended effect.
2. Check table relationships and foreign keys.
3. Check constraints, indexes, and data types.
4. Confirm that existing records are preserved.
5. Test in an approved development environment.
6. Record the validation results in the pull request.

Do not use destructive `DROP`, `TRUNCATE`, `CASCADE`, or database reset operations unless explicitly approved.

## 7. Applying migrations

Only an authorized database administrator should apply migrations to a shared or production database.

Before applying a migration:

- Confirm the target project and environment.
- Inspect the migration history.
- Confirm that the migration has been reviewed.
- Confirm backup and recovery arrangements.
- Obtain the required approval.

Do not apply remote migrations or change production data as part of documentation-only work.

## 8. Security

- Never commit `.env` files, passwords, access tokens, or service-role keys.
- Use the minimum required database permissions.
- Keep development and production credentials separate.
- Follow the project's approved access-control and Row Level Security policies.
- Rotate credentials if they are accidentally exposed.

## 9. Backup and recovery

Before approved database changes, confirm that a suitable backup or recovery procedure exists. Record the environment, backup reference, migration applied, and verification outcome according to the team's process.

Never assume a migration can be reversed automatically. Document a rollback or recovery approach when appropriate.

## 10. Team responsibilities

**DB Admin**
- Maintains migration standards.
- Reviews schema changes.
- Checks migration history and database safety.
- Coordinates approved database changes.

**Developers**
- Submit focused, versioned migrations.
- Test changes in an approved environment.
- Document dependencies and expected effects.

**Students**
- Follow the setup guide.
- Do not share credentials.
- Do not run production database changes without authorization.

## 11. Completion checklist

- [ ] Existing schema and migration history reviewed.
- [ ] Approved database design followed.
- [ ] Migration files use the agreed naming convention.
- [ ] SQL and relationships validated.
- [ ] Existing data preserved.
- [ ] No secrets committed.
- [ ] Setup and verification instructions documented.
- [ ] Pull request includes validation evidence.

## 12. Completion notes

- Pull request:
- Validation evidence:
- Blockers or follow-up work:


