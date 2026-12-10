# S2-DBA-05 — Demo Data for Customer, Product, and Price History

## Issue
- GitHub Issue: #84
- Branch: db/s2-dba-05

## Objective
Document the requirements for representative demo data covering customers, products, and price history.

## Scope
- Prepare sample customer records.
- Prepare sample product records.
- Prepare corresponding price history records.
- Ensure price history references valid products.
- Follow existing database constraints and relationships.
- Avoid duplicate demo records.

## Data Requirements
- Use fictional customer information.
- Use unique demo identifiers.
- Use valid payment terms and product units.
- Ensure price history dates and prices are valid.
- Follow existing soft-delete conventions.

## Validation
- Confirm demo records satisfy database constraints.
- Verify customer and product relationships.
- Verify price history can be queried by product and effective date.
- Test seed data on a development database.

## Safety
- Do not overwrite or delete existing records.
- Do not use real customer personal information.
- Do not execute against production without approval.

## Status
Documentation prepared. Demo seed SQL and database validation pending.
