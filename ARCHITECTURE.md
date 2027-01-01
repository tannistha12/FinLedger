# FinLedger — Architecture

## Status
Proposed initial architecture; no implementation yet.

## V1
Client -> HTTP REST API -> PostgreSQL

## Proposed stack
- Python and FastAPI
- PostgreSQL
- Git and GitHub
- Pytest

## Future experiments
- Multiple stateless API instances behind Nginx.
- Redis cache for suitable read-only queries.
- PostgreSQL replication.
- MongoDB and Cassandra comparisons.
- LSM-tree educational prototype.
- User-based database sharding.

These are experiments, not mandatory production dependencies.

## Architectural decision records
For every decision record: context, alternatives, decision, rationale, trade-offs and evidence.

## Capacity estimation
Pending: users, requests per second, read/write ratio, record size and storage growth.

## Failure model
Identify bottlenecks and single points of failure after the baseline is implemented.
