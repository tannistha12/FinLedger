# FinLedger — Product Requirements Document

## Objective
Build a personal finance management system while learning and practically applying system design concepts.

## Problem statement
Users need a unified way to track simulated accounts, income, expenses, transfers and budgets.

## Functional requirements
- Create and manage accounts.
- Record income and expenses.
- Transfer funds between simulated accounts.
- Retrieve and filter transaction history.
- Track budgets and generate spending summaries.
- Validate the source and destination accounts.
- Reject zero or negative transfer amounts.
- Reject transfers with insufficient funds.
- Prevent transfers to the same account.
- Return appropriate success or error responses.

## Non-functional requirements
- Preserve transaction integrity.
- Validate inputs and handle errors consistently.
- Measure latency, throughput and resource usage.
- Support incremental scaling and maintainability.
- Protect sensitive information.
- All fund transfers must be atomic.
- Failed transactions must not cause partial
  balance updates.
- Committed transactions must survive server
  failures.
- Prevent race conditions during concurrent transfers.
- Prevent account balances from becoming negative.
- Maintain data consistency during simultaneous requests.

## Scope
Use synthetic data only. No real banking integrations or payments.
Start with a local backend. Add infrastructure incrementally.

## Success criteria
Working features, automated tests, reproducible benchmarks, documented trade-offs and the ability to explain each implementation independently.
