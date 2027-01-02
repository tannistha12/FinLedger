# FinLedger — Project Memory

**Last updated:** 2 January 2027

## Project goal

Learn system design through incremental hands-on implementation and build a defensible GitHub portfolio project.

## Learning context

Topics studied: basic networking, nine system design principles, DNS and resolvers, system measurement and estimation, bottlenecks, single points of failure, redundancy, vertical and horizontal scaling, load balancing and selection, routing, stateless servers, caching, SQL vs NoSQL, B-trees, Cassandra, LSM storage engines, data replication and sharding.

## Development environment

- IDE: Visual Studio Code
- Operating system: Windows
- Project directory: `D:\Projects\FinLedger`
- Programming language: Python
- Backend framework: FastAPI
- Application server: Uvicorn
- Validation: Pydantic
- Database: PostgreSQL
- Database management tool: pgAdmin 4
- Virtual environment: `.venv`

## Current state

| Phase | Description | Status |
| --- | --- | --- |
| Phase 0 | Planning and capacity estimation | Completed |
| Phase 1 | Networking and API fundamentals | Completed |
| Phase 2 | Data and storage | In progress |
| Phase 3 | Measurement and scaling | Not started |
| Phase 4 | Caching | Not started |
| Phase 5 | Distributed storage experiments | Not started |
| Phase 6 | Portfolio and documentation | Not started |

## Phase 0 — Planning and capacity estimation

### Completed

- Defined initial functional requirements.
- Established project scope.
- Discussed client-server architecture.
- Understood atomicity, rollback and transaction consistency.
- Discussed race conditions and row-level locking.
- Updated PRD.md and DESIGN.md.
- Calculated hypothetical system capacity.

### Capacity estimation

| Metric | Estimated value |
| --- | --- |
| Registered users | 500,000 |
| Daily active users | 150,000 |
| Transactions per active user/day | 15 |
| Daily transactions | 2,250,000 |
| Average write QPS | 26.04 |
| Peak traffic multiplier | 5x |
| Peak write QPS | 130.21 |
| Estimated record size | 500 bytes |
| Daily raw storage | 1.125 GB |
| Annual raw storage | 410.625 GB |
| Five-year raw storage | 2.053 TB |

These are hypothetical estimates, not measured production results. Storage estimates exclude indexes, replication, backups and database overhead.

## Phase 1 — Networking and API fundamentals

### Completed

- [x] Created Python virtual environment.
- [x] Configured .gitignore.
- [x] Installed FastAPI and Uvicorn.
- [x] Created requirements.txt.
- [x] Created backend/main.py.
- [x] Started the local application server.
- [x] Tested Swagger UI.
- [x] Implemented GET /health.
- [x] Implemented GET /info.
- [x] Implemented POST /accounts.
- [x] Implemented GET /accounts.
- [x] Implemented Pydantic field validation.
- [x] Tested valid and invalid API requests.
- [x] Created and retrieved multiple accounts.

### Concepts practically understood

- Client-server communication
- HTTP requests and responses
- GET and POST methods
- API endpoints
- HTTP status codes
- Request body validation
- In-memory storage
- Volatile and persistent storage
- Stateless application architecture
- Problems with server-local state during horizontal scaling

### Current API endpoints

| Method | Endpoint | Purpose |
| --- | --- | --- |
| GET | /health | Check application health |
| GET | /info | Retrieve application information |
| POST | /accounts | Create an account in memory |
| GET | /accounts | Retrieve stored accounts |

### Server startup command

`uvicorn backend.main:app --reload`

## Phase 2 — Data and storage

### Progress

- [x] Phase 2.1: Install PostgreSQL and pgAdmin 4.
- [x] Phase 2.2: Create and verify the finledger database.
- [x] Phase 2.3: Database schema design.
- [x] Primary and foreign keys.
- [x] Entity relationships.
- [ ] Formal database normalization study.
- [x] Phase 2.4: Data types and database constraints.
- [x] Phase 2.5: SQL table creation.
- [x] Phase 2.6: Sample data insertion and initial integrity testing.
- [ ] Save database/schema.sql and database/tests.sql (confirmation pending).
- [ ] Phase 2.7: Connect FastAPI to PostgreSQL.
- [ ] Update Pydantic models to match the database schema.
- [ ] Implement persistent CRUD operations.
- [ ] Verify persistence across application restarts.
- [ ] Implement atomic financial transactions.
- [ ] Implement concurrency control.
- [ ] Test transaction rollback.
- [ ] Explore database indexing and B-trees.

### Database configuration

- Database engine: PostgreSQL
- Database name: finledger
- Database schema: public
- Database management tool: pgAdmin 4
- Connection verification through pgAdmin: Successful
- Application integration: Pending
- Database tables: Created successfully
- Total application tables: 3

## Database architecture

### Entities

1. Users — stores user information.
2. Accounts — stores simulated bank accounts and current balances.
3. Transactions — stores money transfer records and transaction history.

### Entity relationships

- One user can own multiple accounts.
- Each account belongs to exactly one user.
- One account can participate in multiple transactions.
- Each transaction references one sender account and one receiver account.
- Sender and receiver accounts must be different.

Separate tables for individual banks were rejected to avoid unnecessary duplication and schema complexity.

### Users table

| Column | Data type | Constraints |
| --- | --- | --- |
| user_id | BIGINT | Primary key, auto-generated identity |
| name | VARCHAR(100) | NOT NULL |

### Accounts table

| Column | Data type | Constraints |
| --- | --- | --- |
| account_id | BIGINT | Primary key, auto-generated identity |
| user_id | BIGINT | Foreign key referencing users, NOT NULL |
| bank | VARCHAR(50) | NOT NULL |
| balance | DECIMAL(15,2) | NOT NULL, balance >= 0 |

### Transactions table

| Column | Data type | Constraints |
| --- | --- | --- |
| transaction_id | BIGINT | Primary key, auto-generated identity |
| sender_account_id | BIGINT | Foreign key referencing accounts, NOT NULL |
| receiver_account_id | BIGINT | Foreign key referencing accounts, NOT NULL |
| amount | DECIMAL(15,2) | NOT NULL, amount > 0 |
| status | VARCHAR(20) | NOT NULL, default PENDING |
| created_at | TIMESTAMPTZ | NOT NULL, default CURRENT_TIMESTAMP |

Additional transaction constraints:

- Allowed statuses: PENDING, SUCCESS, FAILED.
- Sender account ID must not equal receiver account ID.
- Both referenced accounts must exist.

### Monetary precision

- The current FastAPI implementation uses integer balances.
- The PostgreSQL implementation uses DECIMAL(15,2).
- FLOAT was rejected because binary floating-point arithmetic can introduce precision errors.
- Python Decimal should be considered when integrating the API with PostgreSQL.
- API and database monetary representations must be aligned during integration.

### Identifier strategy

- BIGINT selected for initial primary keys.
- IDs generated using GENERATED ALWAYS AS IDENTITY.
- UUIDs discussed as an alternative for future distributed system experiments.

## Database testing

### Sample data

A sample user named Rahul was used with two simulated bank accounts:

| Bank | Initial balance |
| --- | ---: |
| HDFC | 10000.00 |
| Kotak | 5000.00 |

### Integrity tests

| Test | Expected behaviour |
| --- | --- |
| Insert valid user | Record created |
| Insert valid accounts | Records created |
| Insert negative account balance | CHECK constraint violation |
| Insert account for nonexistent user | Foreign key constraint violation |
| Transfer to the same account | CHECK constraint violation |

The developer confirmed completion of the testing session. Individual PostgreSQL error messages and query outputs were not independently recorded.

These tests demonstrate database-level validation. They do not establish that atomic money transfers, rollback or concurrency control have been implemented.

### Concepts learned

- Relational database architecture
- Entity relationships
- One-to-many relationships
- Primary keys
- Foreign keys
- Referential integrity
- Auto-generated identifiers
- BIGINT vs UUID
- VARCHAR data types
- FLOAT vs DECIMAL
- NOT NULL constraints
- CHECK constraints
- DEFAULT values
- Timezone-aware timestamps
- Database-level validation
- SQL table creation
- SQL data insertion
- SQL query execution
- Database integrity testing

## Project file organization

Relevant existing and planned files:

- backend/main.py
- database/schema.sql — creation planned, confirmation pending
- database/tests.sql — creation planned, confirmation pending
- .venv/
- .gitignore
- requirements.txt
- README.md
- PRD.md
- ARCHITECTURE.md
- DESIGN.md
- RULES.md
- PHASES.md
- MEMORY.md

### Database workspace organization

- pgAdmin workspace 1: Database schema creation queries.
- pgAdmin workspace 2: Sample data insertion and integrity tests.
- Both workspaces connect to the same finledger database.

The schema and testing queries should be saved in the GitHub repository to support reproducibility.

## Current limitations

- FastAPI account data is still stored in a Python list.
- API account data does not survive application restarts.
- API-created accounts do not yet expose unique identifiers.
- PostgreSQL tables have unique identifiers, but they are not integrated with the API.
- Multiple application servers would still maintain separate in-memory account lists.
- PostgreSQL is not connected to FastAPI.
- API monetary data types are not yet aligned with the database.
- Database normalization has not been formally reviewed.
- Bank names are stored as plain text.
- Financial transfers are not implemented.
- Atomicity and rollback have been discussed but not practically implemented.
- Concurrency control has not been implemented.
- Authentication and authorization are not implemented.
- No dedicated performance indexes have been designed or tested.
- No performance benchmarks have been conducted.
- No real banking systems are connected.

## Decision log

| Decision | Rationale | Status |
| --- | --- | --- |
| Build FinLedger | Apply system design to a practical finance domain | Accepted |
| Start with a modular monolith | Reduce initial complexity | Accepted |
| Use Python and PostgreSQL | Accessible backend and relational transactions | Accepted |
| Use FastAPI | Learn REST APIs and backend development | Implemented |
| Use Pydantic | Validate incoming requests | Implemented |
| Start with in-memory storage | Understand storage limitations practically | Implemented |
| Use integer balances initially | Avoid floating-point precision problems | Implemented in API |
| Use DECIMAL(15,2) for money | Preserve monetary precision | Implemented in database |
| Use three relational tables | Separate users, accounts and transactions | Implemented |
| Avoid separate tables for each bank | Reduce duplication and complexity | Accepted |
| Use BIGINT identity primary keys | Simplify identifier generation | Implemented |
| Use foreign keys | Maintain referential integrity | Implemented |
| Use CHECK constraints | Enforce database-level business rules | Implemented |
| Prohibit negative balances | Prevent overdrafts in the initial system | Implemented |
| Prohibit self-transfers | Prevent invalid transfers | Implemented |
| Use TIMESTAMPTZ | Record transaction timestamps | Implemented |
| Use PENDING, SUCCESS and FAILED | Simplify transaction lifecycle | Implemented in schema |
| Introduce persistent storage | Preserve data across application restarts | Database created; API integration pending |
| Use atomic database transactions | Maintain financial consistency | Planned |
| Use row-level locking | Prevent concurrent balance modification problems | Planned |
| Introduce Redis | Explore caching | Planned |
| Introduce Nginx | Explore load balancing | Planned |
| Introduce Docker | Support reproducible environments | Planned |
| Use simulated financial accounts | Avoid real banking integrations and sensitive data | Accepted |

## Latest session log

- **Date:** 2 January 2027
- **Concept studied:** Relational database design, data types, constraints and integrity testing.
- **Task attempted:** Designed and created the users, accounts and transactions tables in PostgreSQL.
- **Implementation completed:** All three database tables created successfully.
- **Files changed:** PostgreSQL schema and sample records created; MEMORY.md update prepared.
- **Tests and actual results:** Developer confirmed completion of sample insertion and constraint testing.
- **Errors and solutions:** Intentional constraint violation tests performed. Exact error outputs were not recorded.
- **Lessons learned:** A shared database provides persistent storage, while relational constraints protect data integrity independently of application-level validation.
- **Open questions:** Database connectivity, Python database drivers, API model alignment, normalization, persistent CRUD and transaction management.
- **Next task:** Phase 2.7 — Connect FastAPI to PostgreSQL.

## GitHub checkpoint

Recommended commit message:

`feat: implement PostgreSQL schema and integrity tests`

Before committing:

- Save schema.sql.
- Save tests.sql.
- Update MEMORY.md.
- Review staged files.
- Ensure credentials and environment files are excluded.
- Commit and push changes.

GitHub commit and push status: Awaiting confirmation.

## Next task

Resume Phase 2.7 — Connect FastAPI to PostgreSQL.

Proceed incrementally:

1. Understand how Python communicates with PostgreSQL.
2. Understand database drivers and connection strings.
3. Select and install a suitable PostgreSQL driver.
4. Configure environment variables securely.
5. Create a database connection module.
6. Test the connection from Python.
7. Review and align the Pydantic models with the database schema.
8. Replace the in-memory accounts list with database operations.
9. Test API data persistence across application restarts.

Do not implement all steps simultaneously. Complete and verify one milestone before proceeding.

## Schedule and checkpoint

Development paused on 2 January 2027 due to travel.

The database schema creation and initial integrity testing milestones are complete.

Resume from Phase 2.7 after confirming the SQL files and GitHub checkpoint. Do not repeat completed milestones unnecessarily.

Phase 2 does not need to be completed in a single session.

## Session log template

- Date:
- Concept studied:
- Task attempted:
- Files changed:
- Tests and actual results:
- Errors and solutions:
- Lessons learned:
- Open questions:
- Next task:

## Learning and development rules

- Proceed one milestone at a time.
- Understand concepts before implementing them.
- Attempt implementation independently before requesting complete solutions.
- Explain supplied code before moving forward.
- Test every implementation before marking it complete.
- Do not confuse theoretical knowledge with implemented functionality.
- Do not fabricate benchmark results.
- Do not assume successful tests without confirmation.
- Update this file after each verified milestone.
- Do not store credentials or private financial records.
- Prioritize understanding over development speed.
- Maintain reproducible SQL scripts and meaningful Git commits.
- Avoid introducing unnecessary architectural complexity.
- Do not implement future phases prematurely.