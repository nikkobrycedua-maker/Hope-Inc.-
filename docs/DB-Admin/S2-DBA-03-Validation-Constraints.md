# S2-DBA-03 — Validation Constraints (payTerms, unit)

## Customer Payment Terms

Table: public.customer
Constraint: pay_ck
Allowed values: COD, 30D, 45D

## Product Units

Table: public.product
Constraint: unit_ck
Allowed values: pc, ea, mtr, pkg, ltr

## Notes

Both CHECK constraints are already present in the initial schema and remote schema snapshot. No duplicate constraints are needed.
