# Decision records

Each record captures one technical choice: the context, the decision and what it costs us. A record starts as **Proposed** and becomes **Accepted** when both developers approve it in a pull request. To change an accepted decision, add a new record that supersedes the old one.

| No. | Decision | Status |
|---|---|---|
| [0001](0001-modular-monolith.md) | Modular monolith with FastAPI and HTMX | Proposed |
| [0002](0002-postgresql-for-data-and-jobs.md) | PostgreSQL for data, jobs and vectors | Proposed |
| [0003](0003-google-sign-in.md) | Sign in with Google | Proposed |
| [0004](0004-rule-based-matching-first.md) | Rule-based matching before embeddings | Proposed |
| [0005](0005-single-vm-with-docker-compose.md) | One VM running Docker Compose | Proposed |
| [0006](0006-build-once-and-promote.md) | Build each image once and promote it | Proposed |

## Still open

These are not settled, even where the plan or a record proposes an option.

| Question | What we need to decide it |
|---|---|
| Cloud provider and budget | Current free-tier limits, and memory measured on a real VM |
| Repository visibility | Public is proposed; needs both developers to agree |
| Ownership split | Discussion of [section 8 of the plan](../PROJECT_PLAN.md#8-proposed-responsibilities) |
| Authentication | Agreement on [record 0003](0003-google-sign-in.md), Google sign-in |
| AI model | Benchmarks against the rule-based baseline |
| Success targets | Feasibility checks and real measurements; see [section 9 of the plan](../PROJECT_PLAN.md#9-proposed-success-criteria) |
