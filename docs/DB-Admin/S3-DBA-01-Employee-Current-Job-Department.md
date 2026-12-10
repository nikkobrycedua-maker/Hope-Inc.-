# S3-DBA-01 — Employee Current Job and Department Views/Queries

## Issue
- GitHub Issue: #95
- Branch: db/s3-dba-01

## Objective
Provide database views or queries that retrieve an employee's current job and associated department.

## Scope
- Retrieve employee information.
- Retrieve the employee's current job assignment.
- Retrieve the employee's current department.
- Use existing employee, job, and department relationships.
- Exclude outdated or inactive assignments according to the existing schema rules.

## Requirements
- Verify actual table and column names.
- Identify primary and foreign key relationships.
- Apply existing active/current record rules.
- Avoid duplicate employee rows.
- Handle employees without current assignments appropriately.

## Validation
- Verify the correct current job is returned.
- Verify the correct department is associated with each employee.
- Test employees with multiple historical assignments.
- Check for duplicate or missing results.
- Validate against the existing database schema.

## Safety
- Do not modify or delete employee records.
- Avoid exposing unnecessary personal information.
- Test against a development database first.

## Status
Documentation prepared. SQL view/query implementation and validation pending.
