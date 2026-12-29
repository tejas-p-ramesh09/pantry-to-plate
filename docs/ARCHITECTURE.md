# System architecture

**Status:** Partly agreed. Decision records [0001](decisions/0001-modular-monolith.md) and [0002](decisions/0002-postgresql-for-data-and-jobs.md) are accepted, and the rest is proposed.

This is part of the [project plan](PROJECT_PLAN.md). The cloud provider, processor type and budget are still open. Sign-in is Google only for the MVP. See the [open decisions](decisions/README.md#still-open).

The application will follow a modular monolith architecture. A separate background worker will be added when a feature needs it.

FastAPI will handle application logic and serve the frontend through Jinja2 and HTMX. PostgreSQL will provide persistent storage, relational data management and eventually vector search. The job queue and pgvector are left out until a feature needs them.

Docker Compose will manage the application components, with Caddy handling HTTPS and reverse proxying.

The initial infrastructure will target a low-cost cloud VM. Staging and production will have separate databases, credentials and application environments.
