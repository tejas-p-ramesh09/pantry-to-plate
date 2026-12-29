# 0002: PostgreSQL for data, jobs and vectors

**Status:** Accepted

## Context

We need relational data now, background jobs in Release 2 and vector search in Release 3. Each extra service uses memory on a small VM and needs its own monitoring and backups.

## Decision

Use PostgreSQL for all three. Start with relational data only. Add the jobs table and its worker, and later pgvector, when a feature needs them. Schema changes go through Alembic migrations.

## Consequences

- There is one service to back up and restore.
- A job can be queued in the same transaction as the data it depends on.
- We have to handle job retries and locking ourselves or choose a library for it.
- Migrations must work with the previous app version, or an application rollback will break.
