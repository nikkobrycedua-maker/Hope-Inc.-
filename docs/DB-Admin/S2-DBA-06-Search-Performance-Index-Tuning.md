# S2-DBA-06 — Search Performance Check and Index Tuning

## Issue
- Issue: #87
- Branch: db/s2-dba-06

## Objective
Review database search and catalog query performance, identify indexing opportunities, and apply only indexes justified by query plans.

## Findings
- public.profiles already has profiles_role_status_idx on (role, account_status).
- public.profiles.id is a primary key.
- public.product.prodcode is a primary key.
- public.pricehist has a composite primary key on (effdate, prodcode).
- The store catalog query filters price history by prodcode, is_deleted, and effdate, then orders by effdate DESC.
- The store catalog filters products by is_deleted and store_visible, then orders by description and prodcode.

## Candidate Indexes
1. Partial index on public.pricehist (prodcode, effdate DESC) where is_deleted = false.
2. Partial index on public.product (description, prodcode) where is_deleted = false AND store_visible = true.

## Validation
- Capture the baseline using EXPLAIN (ANALYZE, BUFFERS).
- Compare query plans and execution time after applying candidate indexes.
- Confirm whether the planner uses the new indexes.
- Avoid keeping indexes that do not provide a measurable benefit.

## Safety
- No destructive schema changes.
- No database reset or remote migration execution without approval.
- Validate migration syntax and index usage before merging.

## Status
Performance validation pending.
