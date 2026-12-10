# S1-DBA-03 — App User Roles and Permissions Migration

## Issue
- GitHub Issue: #39
- Branch: db/s1-dba-03

## Objective
Implement database support for application users, roles, modules, rights, and user permissions.

## Scope
- Add role support to pp_user.
- Add a blocked flag to pp_user.
- Create the role catalogue.
- Create the module catalogue.
- Create the rights catalogue.
- Create user_permission with soft-delete support.

## Requirements
- Preserve existing user data.
- Define appropriate primary and foreign keys.
- Apply appropriate uniqueness and validation constraints.
- Support soft deletion for user permissions.
- Avoid duplicate or conflicting schema objects.

## Testing and Validation
- Verify the existing schema before applying changes.
- Test migration on a development database.
- Verify role, module, and rights relationships.
- Verify soft-delete behavior.

## Status
Documentation prepared. SQL implementation and database validation pending.
