# S2-DBA-05 — Demo Data for Customer, Product, and Price History

## Issue
S2-DBA-05 (#84)

## Purpose
Define a safe and repeatable demo dataset for customer, product, and price history records.

## Scope
The demo dataset should include:
- Fictional customer records.
- Sample product records.
- Product price history with effective dates.
- Relationships between customers, products, and related records.

## Data Requirements
- Use fictional names and sample values only.
- Use consistent primary and foreign key relationships.
- Include multiple price history entries for at least one product.
- Ensure price history dates are logically ordered.
- Avoid duplicate identifiers.
- Do not use real customer information.

## Validation Checklist
- [ ] Customer records have unique identifiers.
- [ ] Product records have unique identifiers.
- [ ] Price history references valid products.
- [ ] Price history entries contain valid prices and dates.
- [ ] Demo data can be distinguished from production data.
- [ ] No existing production records are modified.

## Safety
- Do not insert demo records into production.
- Do not delete or overwrite existing records.
- Review seed scripts before execution.
- Use an approved development or test database.

## Status
Documentation prepared. Demo data implementation and database validation remain pending.
