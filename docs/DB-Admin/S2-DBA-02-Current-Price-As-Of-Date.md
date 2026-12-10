# S2-DBA-02 — Current Price as of a Given Date

**Issue:** #66

## Objective

Provide a query that retrieves a product's price effective on a specified date.

## Scope

- Identify the existing product price history table and columns.
- Retrieve the applicable price for a given product and date.
- Return the most recent price effective on or before the requested date.
- Handle products with no applicable price history.
- Ensure the query uses the existing database schema.

## Validation

- Verify results for dates with a price change.
- Verify results for dates before the first recorded price.
- Verify results for dates after the latest price change.
- Verify products with no price history are handled correctly.
- Verify the correct product is returned.

## Status

Documentation prepared. SQL query implementation and database validation are pending.
