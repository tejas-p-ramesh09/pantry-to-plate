# 0002: PostgreSQL for data, jobs and vectors

**Status:** Proposed

## Context

We need relational data now, background jobs in Release 2 and vector search in Release 3. Each extra service uses memory on a small VM and needs its own monitoring and backups.

## Decision

Use PostgreSQL for all three. The worker reads a jobs table, and pgvector is added when the AI work starts. Schema changes go through Alembic migrations.

## Consequences

- There is one service to back up and restore.
- A job can be queued in the same transaction as the data it depends on.
- We have to handle job retries and locking ourselves or choose a library for it.
- Migrations must work with the previous app version, or an application rollback will break.
