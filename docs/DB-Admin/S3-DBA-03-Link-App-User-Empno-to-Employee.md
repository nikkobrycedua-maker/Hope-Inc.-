# S3-DBA-03 — Link app_user.empno to employee

## Issue
- GitHub Issue: #105
- Branch: db/s3-dba-03

## Objective
Establish a valid relationship between app_user.empno and the corresponding employee record.

## Scope
- Inspect the existing app_user and employee tables.
- Verify the data types of app_user.empno and employee.empno.
- Identify existing primary and unique keys.
- Add an appropriate foreign key relationship.
- Preserve existing user and employee records.

## Requirements
- Confirm the actual table and column names before implementation.
- Ensure referenced employee records exist.
- Determine how nullable empno values should be handled.
- Check existing data for orphaned employee references.
- Follow existing naming and constraint conventions.
- Avoid duplicate or conflicting constraints.

## Validation
- Verify valid employee references are accepted.
- Verify references to nonexistent employees are rejected.
- Verify existing app_user records remain intact.
- Test updates and inserts.
- Confirm the foreign key references the correct employee key.

## Safety
- Do not delete existing user or employee records.
- Review orphaned references before applying the migration.
- Test the migration against a development database first.

## Status
Documentation prepared. Schema verification, foreign key migration, and testing pending.
