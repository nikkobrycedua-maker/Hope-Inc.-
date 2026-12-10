# S2-DBA-03 — Validation Constraints

## Issue
- GitHub Issue: #71
- Branch: db/s2-dba-03

## Objective
Document and validate database constraints for customer payment terms and product units.

## Validation Rules

### Customer Payment Terms
- Column: `customer.payterm`
- Data type: `VARCHAR(3)`
- Allowed values: `COD`, `30D`, `45D`
- Constraint: `pay_ck`

### Product Unit
- Constraint: `unit_ck`
- Allowed values: `pc`, `ea`, `mtr`, `pkg`, `ltr`

## Application Validation
- The customer payment-terms dropdown uses `COD`, `30D`, and `45D`.
- Frontend validation checks submitted payment terms against the allowed values.

## Testing
- Verify invalid payment terms and units are rejected.
- Verify valid values are accepted.
- Confirm application validation matches database rules.

## Status
Existing constraints and application validation documented.
