# System architecture

**Status:** Proposed, pending team approval

This is part of the [project plan](PROJECT_PLAN.md). The cloud provider, processor type and budget are still open, and so is the final authentication approach. See the [open decisions](decisions/README.md#still-open).

The application will follow a modular monolith architecture with a separate background worker.

FastAPI will handle application logic and serve the frontend through Jinja2 and HTMX. PostgreSQL will provide persistent storage, relational data management and eventually vector search.

Docker Compose will manage the application components, with Caddy handling HTTPS and reverse proxying.

The initial infrastructure will target a low-cost cloud VM. Staging and production will have separate databases, credentials and application environments.
