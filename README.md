# pantry-to-plate

A recipe discovery and pantry management platform with AI-assisted ingredient matching, automated CI/CD, and reliable cloud infrastructure.

Tell it what is in your kitchen, and it shows which recipes you can cook and which ingredients you're missing.

## Status

The project is starting **Phase 1: walking skeleton**. The app has a health endpoint and nothing else yet. The features above are planned, not built.

## Run it locally

Install [uv](https://docs.astral.sh/uv/getting-started/installation/), then run these from the repository root on Windows, macOS or Linux. uv downloads the right Python version if you don't have it.

```sh
uv sync
uv run uvicorn pantry_to_plate.main:app --reload
```

Open <http://127.0.0.1:8000/health>. It should show `{"status":"ok"}`.

The defaults work without any configuration. To change a setting, copy `.env.example` to `.env` and edit it.

Run the checks before you open a pull request:

```sh
uv run ruff check
uv run ruff format --check
uv run pytest
```

## Documentation

- [Project plan](docs/PROJECT_PLAN.md): scope, stack, roadmap and success criteria
- [System architecture](docs/ARCHITECTURE.md): application structure, data and hosting
- [DevOps strategy](docs/DEVOPS.md): pipeline, infrastructure, monitoring and backups
- [AI engineering strategy](docs/AI_STRATEGY.md): matching baseline, evaluation and safeguards
- [Decision records](docs/decisions/README.md): technical choices and open questions
- [Contributing](CONTRIBUTING.md): how we work
- [Security policy](SECURITY.md): how to report a vulnerability

## License

Pantry to Plate is available under the [MIT License](LICENSE).
