# Decision records

Each record captures one technical choice: the context, the decision and what it costs us. A record starts as **Proposed** and becomes **Accepted** when both developers approve it in a pull request. To change an accepted decision, add a new record that supersedes the old one.

| No. | Decision | Status |
|---|---|---|
| [0001](0001-modular-monolith.md) | Modular monolith with FastAPI and HTMX | Accepted |
| [0002](0002-postgresql-for-data-and-jobs.md) | PostgreSQL for data, jobs and vectors | Accepted |
| [0003](0003-google-sign-in.md) | Sign in with Google | Proposed; agreed for the MVP |
| [0004](0004-rule-based-matching-first.md) | Rule-based matching before embeddings | Proposed |
| [0005](0005-single-vm-with-docker-compose.md) | One VM running Docker Compose | Proposed |
| [0006](0006-build-once-and-promote.md) | Build each image once and promote it | Proposed |

## Agreed

These were agreed in [issue #2](https://github.com/tejas-p-ramesh09/pantry-to-plate/issues/2). A record's status changes only when both developers approve it in a pull request.

| Topic | What we agreed |
|---|---|
| Release 1 scope | Launch with curated recipes, and add public authoring once moderation is ready |
| Ownership | Split by feature, as in [section 8 of the plan](../PROJECT_PLAN.md#8-responsibilities) |
| Way of working | The workflow in the [contributing guide](../../CONTRIBUTING.md#workflow) |
| CI | Both developers own the pipeline, as in [section 8 of the plan](../PROJECT_PLAN.md#8-responsibilities) |
| Sign-in | Google only for the MVP, with public recipes open to everyone |
| Job queue and pgvector | Leave both out until a feature needs them |

## Still open

These are not settled, even where the plan or a record proposes an option.

| Question | What we need to decide it |
|---|---|
| Cloud provider and budget | Current free-tier limits, and memory measured on a real VM |
| Repository visibility | Public is proposed; needs both developers to agree |
| Leads for issues #6 to #9 | Tejas's answer to the split suggested in [section 8 of the plan](../PROJECT_PLAN.md#8-responsibilities) |
| Ingredient IDs, environment variables and health endpoints | Agreement between both developers before the core features |
| Sign-in after the MVP | Whether Google-only still fits; [record 0003](0003-google-sign-in.md) stays proposed until we build sign-in |
| AI model | Benchmarks against the rule-based baseline |
| Success targets | Feasibility checks and real measurements; see [section 9 of the plan](../PROJECT_PLAN.md#9-proposed-success-criteria) |
