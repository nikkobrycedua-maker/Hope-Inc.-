# S1-DBA-03 — App User, Role, Module, Rights and User Permission Migration

**Issue:** #39

## Objective

Implement the database migration for the application user and permission catalogue.

## Scope

- Add the role and blocked flag to app_user.
- Create the role catalogue.
- Create the module catalogue.
- Create the rights catalogue.
- Create user_permission with soft-delete support.

## Validation

- Verify table structures and relationships.
- Verify foreign key and uniqueness constraints.
- Verify permission records can be soft-deleted without physical deletion.
- Verify existing user and permission records are preserved.
- Verify the migration can be applied safely.

## Status

Documentation prepared. SQL migration implementation and database validation are pending.
