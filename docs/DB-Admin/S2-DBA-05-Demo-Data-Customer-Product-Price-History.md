# S2-DBA-05 — Demo Data for Customer, Product, and Price History

## Issue
- GitHub Issue: #84
- Branch: db/s2-dba-05

## Objective
Prepare representative demo data for customer records, product records, and product price history.

## Scope
- Provide sample customer records.
- Provide sample product records.
- Provide corresponding price history records.
- Ensure price history references valid products.
- Use valid payment terms and product units.
- Respect existing primary keys, foreign keys, and constraints.

## Data Requirements
- Use unique demo identifiers.
- Avoid duplicating existing records.
- Use realistic but fictional customer and product information.
- Ensure price history dates and prices are valid.
- Respect existing soft-delete conventions.

## Validation
- Confirm all demo records satisfy database constraints.
- Verify product and customer relationships.
- Verify price history can be queried by product and effective date.
- Test the seed script on a development database.

## Safety
- Do not insert real customer personal information.
- Do not overwrite or delete existing records.
- Do not execute against production without approval.

## Status
Documentation prepared. Demo seed SQL and database validation pending.
