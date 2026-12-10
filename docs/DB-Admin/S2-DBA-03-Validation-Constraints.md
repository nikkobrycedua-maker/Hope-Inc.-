# S2-DBA-03 — Validation Constraints (payTerms, unit)

**Issue:** #71

## Objective

Document and verify the allowed payment terms and product unit values enforced by database constraints.

## Scope

- Verify customer.payterm allows COD, 30D, and 45D.
- Verify product.unit allows pc, ea, mtr, pkg, and ltr.
- Confirm the constraints exist in the initial schema and remote schema snapshot.
- Avoid duplicate constraints.

## Validation

- Verify valid payment terms are accepted.
- Verify invalid payment terms are rejected.
- Verify valid product units are accepted.
- Verify invalid product units are rejected.
- Confirm existing records remain unaffected.

## Status

Existing constraints identified. Database validation and final documentation review pending.
