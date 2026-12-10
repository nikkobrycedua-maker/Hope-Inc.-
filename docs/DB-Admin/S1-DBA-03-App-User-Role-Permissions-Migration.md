# S1-DBA-03 — App User, Role, Module, Rights and User Permission Migration

**Issue:** #39

## Objective

Implement the database migration for application users and the permission catalogue.

## Scope

- Add role and blocked flag support to app_user.
- Create the role catalogue.
- Create the module catalogue.
- Create the rights catalogue.
- Create user_permission with soft-delete support.

## Validation

- Verify table structures and relationships.
- Verify foreign key and uniqueness constraints.
- Verify soft-delete behavior.
- Verify existing user and permission records are preserved.
- Verify the migration can be applied safely.

## Status

Documentation prepared. SQL migration implementation and database validation are pending.
