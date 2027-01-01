# FinLedger — Technical Design

## Status
Draft. Refine during implementation.

## Proposed entities
- User
- Account
- Transaction
- Category
- Budget

Exact fields, relationships and constraints will be designed during the database milestone.

## Proposed API
| Method | Path | Purpose |
| --- | --- | --- |
| GET | /health | Service health |
| POST | /accounts | Create account |
| GET | /accounts | List accounts |
| POST | /transactions | Record transaction |
| GET | /transactions | Retrieve history |
| POST | /transfers | Transfer between accounts |
| GET | /reports/monthly | Monthly summary |

## Data integrity
Use decimal monetary values, database constraints and atomic transfers.
Authentication and ownership enforcement must precede any public multi-user deployment.
Use database transactions for atomic transfers.
Use row-level locking for concurrent balance updates.
Validate available funds inside the transaction.

## Interface
Start with API documentation and a local API client.
Later consider a dashboard, accounts page, transaction history and budget view.

## Open design questions
- Schema and indexing strategy
- Pagination
- Error response format
- Authentication
- Cache invalidation
- Replication and shard-key selection
