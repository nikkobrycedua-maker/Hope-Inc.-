# S1-DBA-04 — Password Reset Token Table Migration

**Issue:** #44

## Objective

Implement a secure database table for password reset tokens.

## Scope

- Store only hashed password reset tokens.
- Include token expiration timestamp.
- Include a used flag to prevent token reuse.
- Add appropriate constraints and indexes.
- Associate each token with its corresponding user.

## Security Requirements

- Never store raw password reset tokens.
- Expired tokens must not be accepted.
- Used tokens must not be accepted again.
- Preserve existing user records.

## Validation

- Verify token hash storage.
- Verify expiration handling.
- Verify used-token handling.
- Verify user relationship and constraints.
- Verify migration can be applied safely.

## Status

Documentation prepared. SQL migration implementation and database validation are pending.
