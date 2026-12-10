# S2-DBA-05 — Demo Data for Customer, Product, and Price History

## Issue
- GitHub Issue: #84
- Branch: db/s2-dba-05

## Objective
<<<<<<< HEAD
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
=======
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
>>>>>>> 9ddd39ed461c95fe329040c8aa39acb0ea8313e1
- Do not execute against production without approval.

## Status
Documentation prepared. Demo seed SQL and database validation pending.
