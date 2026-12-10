# S3-DBA-02 — Job History Validation (No Duplicate Effective Dates)

## Issue
- GitHub Issue: #100
- Branch: db/s3-dba-02

## Objective
Ensure employee job history records do not contain duplicate effective dates where the existing business rules require unique dates.

## Scope
- Review the existing employee job history table.
- Identify the employee identifier and effective-date columns.
- Determine the appropriate uniqueness rule.
- Prevent duplicate effective dates for the same employee.
- Preserve valid historical job assignments.

## Requirements
- Inspect the existing database schema before implementing constraints.
- Confirm whether uniqueness applies per employee or another business key.
- Follow existing date and soft-delete conventions.
- Avoid changing unrelated job history records.
- Ensure historical records remain accessible.

## Validation
- Verify duplicate effective dates are rejected according to the confirmed uniqueness rule.
- Verify different employees can have valid records on the same date.
- Verify valid historical records remain accepted.
- Test updates and inserts.
- Confirm existing data does not violate the proposed constraint.

## Safety
- Do not delete or overwrite existing job history.
- Review existing duplicates before applying a constraint.
- Test migration against a development database first.

## Status
Documentation prepared. Schema verification, constraint implementation, and testing pending.
