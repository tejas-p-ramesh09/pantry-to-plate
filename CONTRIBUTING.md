# Contributing

The project is still being planned, so please open an issue before you start on code. Contributions are accepted under the [MIT License](LICENSE).

## Workflow

1. Start from a GitHub issue that has acceptance criteria. Open one if it doesn't exist.
2. Create a short-lived branch from `main`, named `<type>/<short-description>`, such as `feat/recipe-form` or `docs/restore-runbook`.
3. Keep the pull request small and limited to one issue. Include tests with any behavior change.
4. Comment on the issue before you change files that others may be editing, such as migrations.
5. Update the branch from `main`, then open a pull request, link the issue and fill in the template.
6. Get an approval from the other developer.
7. Merge once checks pass, then delete the branch. Once deployments exist, confirm that the change works after it is deployed.

`main` requires a pull request and one approval, including for admins. Don't force-push to a branch that someone else is using.

## Commit messages

Use a type, a colon and a short summary: `feat: add recipe form`. The types are `feat`, `fix`, `docs`, `test`, `refactor`, `ci` and `chore`.

## Decisions

If a change picks a technology or is hard to reverse, add a [decision record](docs/decisions/README.md) in the same pull request.

## Database migrations

A migration must work with the version of the app that is already running. Split a breaking change into steps: add the new structure, move the data, then remove the old structure in a later release.

## Secrets and content

- Never commit secrets. Keep local values in `.env`, which Git ignores. If a secret is committed, rotate it, because deleting it doesn't remove it from history.
- Add only recipes and photos that are your own or openly licensed. Don't copy them from recipe sites.
