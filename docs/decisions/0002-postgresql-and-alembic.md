# 0002: PostgreSQL for relational data, Alembic for migrations

**Status:** Accepted

## Context

We need relational storage now, and the schema has to be versioned from the first table. Background jobs and vector search come in later releases, so they are not decided here.

## Decision

Use PostgreSQL as the relational database. All schema changes go through Alembic migrations.

This record does not choose how background jobs run, which queue they use or where vectors are stored. A PostgreSQL-backed queue and pgvector are proposed options. Each choice will get its own record when a feature needs it.

## Consequences

- There is one database to back up and restore for relational data.
- Migrations must work with the previous app version, or an application rollback will break.
- If we later choose a separate queue or vector store, it will need its own memory, monitoring and backups.
