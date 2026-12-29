# Pantry to Plate: project plan

**Team:** Tejas Pavular Ramesh and Jagadeshwar Muthukumaran
**Status:** Partly agreed

The curated launch, feature and CI ownership, Google-only sign-in for the MVP and the way of working were agreed in [issue #2](https://github.com/tejas-p-ramesh09/pantry-to-plate/issues/2). Decision records 0001 and 0002 are accepted. Everything else is still proposed, including the rest of the technology stack and the numerical targets. Technical choices are recorded in [decisions](decisions/README.md), which also lists what is still open.

## 1. Project vision

Build an open-source recipe discovery and pantry management platform that helps users decide what to cook using ingredients they already have.

The goal is to develop a useful product for real users while demonstrating production-oriented software engineering, DevOps, cloud infrastructure and AI engineering practices.

## 2. Product scope

**Release 1: Core MVP**

- User authentication
- Curated recipes, added by the maintainers
- Recipe list and title search
- Canonical ingredients, managed by the maintainers
- Personal pantry management
- Deterministic recipe matching
- Missing ingredient identification
- Public recipe pages, open to visitors who aren't signed in

Release 1 launches with original or openly licensed recipes. Visitors can't submit recipes until moderation is ready.

Proposed demo for Release 1:

- A visitor finds and opens a published recipe without signing in.
- A signed-in user adds and removes pantry ingredients, and the changes are still there in the next session. Another account can't see or edit that pantry.
- With eggs and rice in the pantry, an eggs-and-rice recipe ranks above one that also needs peas. The second recipe lists only peas as missing.

Matching checks only whether an ingredient is present. It makes no claim about quantities, substitutions or dietary safety.

**Release 2: Product expansion**

- Basic content moderation
- Public recipe creation and editing, once moderation is ready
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
| Database | PostgreSQL, for relational data |
| ORM and migrations | SQLAlchemy, Alembic |
| Authentication | Google OpenID Connect (agreed for the MVP) |
| Background processing | Not decided (PostgreSQL-backed worker proposed) |
| AI | Not decided (Sentence Transformers and pgvector proposed, model not selected) |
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

See [System architecture](ARCHITECTURE.md) for the application structure, data storage and hosting approach.

## 5. DevOps strategy

See [DevOps strategy](DEVOPS.md) for the delivery pipeline, infrastructure automation, monitoring and backups.

## 6. AI engineering strategy

See [AI engineering strategy](AI_STRATEGY.md) for the rule-based baseline, evaluation and safeguards.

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

## 8. Responsibilities

Each developer builds their features end to end, including tests and monitoring, so both get backend, DevOps and AI experience. The other developer reviews.

| Stage | Jagadeshwar | Tejas |
|---|---|---|
| Base | App skeleton, database setup | Containers, server setup, deployment |
| Core features | Recipes, search, canonical ingredients | Sign-in, private pantry |
| Matching | Matching and ranking logic | Results page, missing-ingredients view, test cases |
| Launch readiness | Dashboards, alerts, load testing | Backups, restore drill, rollback |
| Public authoring | Recipe creation and editing | Moderation |
| AI | Semantic search and ranking | AI deployment and evaluation |

**CI:** both developers own the pipeline, maintain it together and review each other's changes. Jagadeshwar starts with linting and application tests, and Tejas starts with the container build and security checks.

**First implementation issues:** Jagadeshwar leads #6, #7 and the application tests. Tejas leads #8 and deployment. Both pair on #9 and wherever the work meets.

Before work on the core features starts, both developers agree on the ingredient IDs, environment variables and health endpoints.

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
- Public launch of the application.
- Background jobs, queue technology and vector storage.
- Sign-in options after the MVP.
- AI model selection and hardware feasibility.

## 13. Expected outcome

A publicly accessible, open-source application with real users, automated CI/CD, persistent data management, reproducible infrastructure, tested disaster recovery and measurable AI capabilities.
