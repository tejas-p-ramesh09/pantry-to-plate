# Pantry to Plate: project plan

**Team:** Tejas Pavular Ramesh and Jagadeshwar Muthukumaran
**Status:** Proposed, pending team approval

Nothing in this plan is final until both developers approve it. Technical choices are recorded in [decisions](decisions/README.md), which also lists what is still open.

## 1. Project vision

Build an open-source recipe discovery and pantry management platform that helps users decide what to cook using ingredients they already have.

The goal is to develop a useful product for real users while demonstrating production-oriented software engineering, DevOps, cloud infrastructure and AI engineering practices.

## 2. Product scope

**Release 1: Core MVP**

- User authentication
- Recipe creation, editing and discovery
- Canonical ingredient management
- Personal pantry management
- Deterministic recipe matching
- Missing ingredient identification
- Public recipe pages
- Basic content moderation

**Release 2: Product expansion**

- Recipe photos
- Ratings and comments
- Shopping lists
- Weekly meal planning
- Serving-size scaling
- Background job processing
- RSS feeds

**Release 3: AI integration**

- Semantic ingredient normalization
- Hybrid recipe recommendations
- Ingredient substitution suggestions
- Optional AI-assisted recipe import
- Automated AI quality evaluation

## 3. Technology stack

| Component | Technology |
|---|---|
| Backend | Python, FastAPI |
| Frontend | HTMX, Jinja2, Tailwind CSS |
| Database | PostgreSQL |
| ORM and migrations | SQLAlchemy, Alembic |
| Authentication | Google OpenID Connect (proposed) |
| Background processing | PostgreSQL-backed worker |
| AI | Sentence Transformers, pgvector (model not selected) |
| Containerization | Docker, Docker Compose |
| Reverse proxy | Caddy |
| CI/CD | GitHub Actions |
| Container registry | GHCR |
| Infrastructure automation | Ansible |
| Observability | Prometheus, Grafana |
| Testing | pytest, HTTPX, Playwright, k6 |
| Security | CodeQL, Gitleaks, Trivy, pip-audit |
| Package management | uv |

## 4. System architecture

The application will follow a modular monolith architecture with a separate background worker.

FastAPI will handle application logic and serve the frontend through Jinja2 and HTMX. PostgreSQL will provide persistent storage, relational data management and eventually vector search.

Docker Compose will manage the application components, with Caddy handling HTTPS and reverse proxying.

The initial infrastructure will target a low-cost cloud VM. Staging and production will have separate databases, credentials and application environments.

## 5. DevOps strategy

We will establish the delivery pipeline before implementing substantial application features.

The pipeline will include:

- Issue-driven development and short-lived feature branches.
- Mandatory peer reviews and automated quality gates.
- Automated testing and security scanning.
- Immutable container images.
- Staging validation and production promotion.
- Automated application rollback.
- Backward-compatible database migrations.
- Infrastructure configuration through Ansible.
- Monitoring, alerting and structured logging.
- Automated off-site backups and verified restoration.
- Feature flags and controlled releases.
- Software supply chain security.

We will build each release artifact once and promote the same verified image to production.

## 6. AI engineering strategy

The application will remain functional without AI.

We will first implement a deterministic recipe matching baseline and then evaluate whether semantic embeddings improve recommendation quality.

AI development will include local embedding inference, model benchmarking, hybrid ranking, versioned embeddings, golden evaluation datasets, regression testing and deterministic fallback.

Evaluation metrics will include Precision@5, Recall@5, NDCG@5, ingredient normalization accuracy, false-match rate, inference latency and memory consumption.

Optional LLM-based recipe import will be restricted, usage-capped and subject to human review.

## 7. Development roadmap

| Phase | Deliverable |
|---|---|
| 0 | Planning and repository foundation |
| 1 | Walking skeleton |
| 2 | CI/CD and infrastructure |
| 3 | Core product MVP |
| 4 | Production readiness and public launch |
| 5 | Product expansion |
| 6 | AI and MLOps |
| 7 | Advanced engineering and optimization |

Development will follow a milestone-driven approach without fixed weekly deadlines.

Each phase will have clearly defined deliverables and acceptance criteria. Independent tasks can be developed in parallel, and subsequent phases can begin as soon as their dependencies are satisfied.

Progress will be determined by implementation quality, testing, technical feasibility and milestone completion rather than an arbitrary schedule.

Both developers intend to dedicate significant time and effort to the project.

## 8. Proposed responsibilities

The ownership split is open for discussion.

**Tejas, primary ownership (proposed)**

- Infrastructure and release engineering
- CI/CD and deployment automation
- Database migration compatibility
- Backup and disaster recovery
- Authentication and pantry management
- AI deployment and evaluation gates

**Jagadeshwar, primary ownership (proposed)**

- Application architecture and database modelling
- Recipe and ingredient management
- Background job processing
- Observability and performance engineering
- Semantic retrieval and hybrid ranking
- AI model benchmarking

Both developers will contribute to frontend development, testing, security, documentation, architecture decisions and peer reviews.

## 9. Proposed success criteria

| Metric | Initial target |
|---|---|
| Genuine users | 20+ |
| Original or openly licensed recipes | 50+ |
| Automated production deployments | 100% |
| Monthly availability | 99.5% |
| Core backend test coverage | 80%+ |
| API latency under defined load | p95 below 500 ms |
| Recovery point objective | 24 hours |
| Recovery time objective | 2 hours |
| Infrastructure cost | $0-5/month |
| AI recommendation quality | Measurable improvement over baseline |

These are targets, not achieved results. They will be revised based on feasibility and actual measurements.

## 10. Collaboration standards

Every implementation task will follow:

GitHub Issue → Feature Branch → Implementation → Automated Testing → Pull Request → Peer Review → Merge → Deployment Verification

We will maintain architecture decision records, operational runbooks, contribution guidelines and measurable engineering evidence throughout development.

## 11. Engineering principles

- Build incrementally.
- Automate repetitive processes.
- Prioritize security and reliability.
- Avoid unnecessary infrastructure complexity.
- Introduce AI only where it provides measurable value.
- Preserve user data during deployments and recovery.
- Make technical decisions based on evidence.
- Build for real users rather than just a project demonstration.

## 12. Pending decisions

- Final cloud provider and infrastructure budget.
- MIT versus AGPL license. MIT is proposed; see [LICENSE](../LICENSE).
- Repository visibility and public launch.
- Final authentication approach.
- Individual ownership.
- AI model selection and hardware feasibility.

## 13. Expected outcome

A publicly accessible, open-source application with real users, automated CI/CD, persistent data management, reproducible infrastructure, tested disaster recovery and measurable AI capabilities.
