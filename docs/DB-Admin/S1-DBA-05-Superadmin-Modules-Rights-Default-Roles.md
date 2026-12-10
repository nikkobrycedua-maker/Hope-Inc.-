# S1-DBA-05 — Seed Data: Superadmin, Modules, Rights and Default Roles

**Issue:** #50

## Objective

Seed the database with the required superadmin assignments, module catalogue, per-action rights catalogue, and default roles.

## Scope

- Create or assign one superadmin account for each confirmed team member.
- Seed the required application modules.
- Seed granular per-action rights for each module.
- Seed the default application roles.
- Link roles, modules, and rights using the existing database relationships.

## Data Integrity and Security

- Avoid duplicate seed records when the migration is reapplied.
- Do not store plaintext passwords or credentials in seed files.
- Use existing user records and verified account identifiers.
- Preserve existing user and permission records.
- Ensure superadmin assignments are limited to confirmed team members.

## Validation

- Verify all expected team members have superadmin assignments.
- Verify module and rights catalogue entries.
- Verify default role-to-right mappings.
- Verify foreign keys and uniqueness constraints.
- Verify the seed migration is safe to reapply.

## Status

Documentation prepared. SQL seed implementation and database validation are pending.
