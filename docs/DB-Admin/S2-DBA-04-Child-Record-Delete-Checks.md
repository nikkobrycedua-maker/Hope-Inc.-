# S2-DBA-04 — Verify Child-Record Delete Checks

## 1. Document Information
- Issue: #78
- Role: Database Administrator
- Sprint: Sprint 2
- Branch: db/s2-dba-04
- Database: Supabase / PostgreSQL

## 2. Purpose
Verify that customer and product deletion checks correctly handle related child records.

## 3. Scope
- Customer-related child records
- Product-related child records
- Foreign key constraints
- Referential integrity

## 4. Verification Checklist
- [ ] Inspect customer table relationships.
- [ ] Inspect product table relationships.
- [ ] Review existing deletion checks.
- [ ] Verify behavior when child records exist.
- [ ] Verify behavior when no child records exist.
- [ ] Confirm referential integrity is maintained.
- [ ] Document test results.

## 5. Safety Requirements
- Review SQL before execution.
- Preserve existing records.
- Avoid destructive DROP or CASCADE operations unless explicitly approved.
- Do not reset shared or production databases.
- Do not apply remote migrations without explicit approval.
- Never commit secrets or credentials.

## 6. Expected Outcome
Customer and product deletion checks correctly account for related child records without compromising database integrity.

## 7. Testing Results
To be completed after code inspection and testing.

## 8. Related Issue
Closes #78
