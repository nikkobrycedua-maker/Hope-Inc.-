# S3-DBA-04 — Verify Child-Record Delete Checks for Employee, Department, and Job

## Issue
- GitHub Issue: #112
- Branch: db/s3-dba-04

## Objective
Verify that employee, department, and job records cannot be deleted when dependent child records still reference them.

## Scope
- Inspect employee, department, and job table relationships.
- Identify all relevant foreign keys and dependent child tables.
- Review existing delete behavior and referential actions.
- Verify that referenced parent records are protected from deletion.
- Preserve valid historical and dependent records.

## Requirements
- Confirm actual table and column names before implementation.
- Review foreign key constraints and their ON DELETE behavior.
- Check whether soft-delete rules apply.
- Ensure parent records with dependent children are not accidentally removed.
- Use consistent and meaningful error handling.
- Avoid changing unrelated relationships or delete behavior.

## Validation
- Verify an employee with dependent records cannot be deleted when restricted by the business rules.
- Verify a department with dependent records cannot be deleted when restricted by the business rules.
- Verify a job with dependent records cannot be deleted when restricted by the business rules.
- Verify parent records without dependent records follow the intended delete behavior.
- Confirm child records remain intact after rejected delete attempts.
- Test all relevant foreign key relationships.

## Safety
- Do not delete production records during testing.
- Do not use CASCADE unless explicitly required by the approved business rules.
- Test against a development database first.
- Preserve historical and dependent records.

## Status
Documentation prepared. Foreign key review, delete-check verification, and testing pending.
