# FinLedger — Implementation Phases

All phases begin as pending. Complete one milestone at a time.

## Phase 0 — Planning
- [ ] Define requirements and scope.
- [ ] Apply system design principles.
- [ ] Estimate traffic, throughput and storage.
- [ ] Record initial architecture decisions.

## Phase 1 — Networking and APIs
- [ ] Understand client-server communication, HTTP, TCP and ports.
- [ ] Experiment with DNS and DNS resolvers.
- [ ] Create a minimal API and health endpoint.
- [ ] Implement endpoint routing.

## Phase 2 — Data and storage
- [ ] Compare SQL and NoSQL.
- [ ] Design relational schema.
- [ ] Implement account and transaction APIs.
- [ ] Test ACID transactions and consistency.
- [ ] Explore B-tree indexes and query plans.
- [ ] Compare query performance before and after indexing.

## Phase 3 — Measuring and scaling
- [ ] Establish latency and throughput baselines.
- [ ] Identify bottlenecks and single points of failure.
- [ ] Compare vertical and horizontal scaling.
- [ ] Run multiple stateless servers.
- [ ] Select and configure a load balancer.
- [ ] Test redundancy and instance failure.

## Phase 4 — Caching
- [ ] Select cacheable read operations.
- [ ] Implement Redis caching.
- [ ] Test TTL, invalidation and stale data.
- [ ] Compare cached and uncached performance.

## Phase 5 — Distributed storage experiments
- [ ] Compare MongoDB and PostgreSQL.
- [ ] Explore Cassandra data modelling.
- [ ] Implement an educational LSM-tree prototype.
- [ ] Explore replication and replica lag.
- [ ] Implement a small user-based sharding experiment.
- [ ] Document shard-key selection, hotspots and cross-shard limitations.

## Phase 6 — Portfolio readiness
- [ ] Publish architecture diagrams and decision records.
- [ ] Document reproducible benchmark results.
- [ ] Finalize tests and README.
- [ ] Prepare interview explanations and evidence-based resume bullets.

## Future phases
Append new topics as the system design course progresses.
