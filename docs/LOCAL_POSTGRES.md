# Local PostgreSQL for Issue #8

This step runs the database only. The API and Alembic integration depend on #6 and #7. Use Docker Compose v2.6+ with environment-backed secrets with Linux containers and run commands from the repository root.

## First start

Generate a unique local bootstrap password once. The ignored file stays on your machine. Do not reuse a personal or production password.

macOS or Linux with OpenSSL:

```sh
mkdir -p .local
(umask 077; set -C; openssl rand -hex 32 > .local/postgres-password)
```

Windows PowerShell with Docker Desktop:

```powershell
New-Item -ItemType Directory -Force .local | Out-Null
if (Test-Path .local/postgres-password) { throw "Password already exists" }
$bytes = New-Object byte[] 32
[System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
[System.IO.File]::WriteAllText("$PWD/.local/postgres-password", [Convert]::ToBase64String($bytes))
```

In the ignored root `.env`, add these settings. Replace each placeholder with a different random hex value (run `openssl rand -hex 32` twice or use a password manager). Keep the bootstrap password separate. Restrict file access to your account. Never share the file or expanded Compose configuration.

```dotenv
PANTRY_APP_PASSWORD=<unique-app-hex>
PANTRY_MIGRATION_PASSWORD=<unique-migration-hex>
PANTRY_DB_HOST_PORT=5433
PANTRY_DATABASE_URL=postgresql://pantry_app:${PANTRY_APP_PASSWORD}@127.0.0.1:${PANTRY_DB_HOST_PORT}/pantry
PANTRY_MIGRATION_DATABASE_URL=postgresql://pantry_migrator:${PANTRY_MIGRATION_PASSWORD}@127.0.0.1:${PANTRY_DB_HOST_PORT}/pantry
```

These URLs target local host clients with the override below. Use a dotenv loader supporting variable expansion. Container clients will need `db:5432` instead and each should receive only its own URL. The database reads the two passwords as Compose secrets. Leave these variables unset in the parent shell to avoid overriding the file.

Run `docker compose up -d --wait db`, then `docker compose ps`. To open a SQL shell, use `docker compose exec db psql -U pantry_admin -d pantry`. Exit with `\q`.

The database listens on the internal Compose network at `db:5432`. No host port is published. The health check tests TCP readiness, not credentials or migrations. Reserve the bootstrap administrator for setup. Use `pantry_migrator` for Alembic and `pantry_app` for the API. The local database limit is one CPU and 768 MiB.

Use `docker compose down` to stop. The named volume persists under the same project name. Adding `--volumes` deletes the data. Changing the password file alone does not rotate credentials in an initialized volume.

## Role provisioning

On an empty volume the initializer restricts public access to the pantry database and schema. Only the migration role of the two can create tables. Its future public tables grant the app read/write access, and its sequences grant usage. Review access to migration metadata when adding Alembic in #7.

For an existing local Compose volume, back up first. Check for conflicting role names and grants. Start the updated service with the settings above, then run this once against that project only.

```sh
docker compose exec -T db psql -X -U pantry_admin -d pantry -f /docker-entrypoint-initdb.d/10-roles.sql
```

This reapplies both role passwords and privileges without removing data. It does not transfer existing objects or grant access to old tables. Review those separately. A restart alone skips initialization.

### Recover from a failed first start

If initialization fails (for example, both role passwords match), inspect `docker compose logs db` locally. A restart skips initialization on the partially initialized volume. The database can report healthy even when both roles are missing.

For a role setup failure, correct the passwords in `.env`, then run `docker compose up -d --force-recreate --wait db` to reload the secrets without deleting the volume. Run the provisioning command above against the same project. Verify both roles with `docker compose exec db psql -U pantry_admin -d pantry -c "\du"` and check that both can log in with their respective credentials.

## Optional host access for #7

Set `PANTRY_DB_HOST_PORT` in `.env` to a free port (default `5433`, for example `55433` if busy). Then run the following from the repository root.

```sh
docker compose -f compose.yaml -f compose.host.yaml up -d --wait db
docker compose -f compose.yaml -f compose.host.yaml port db 5432
```

Expect `127.0.0.1:${PANTRY_DB_HOST_PORT}` with the configured number, such as `127.0.0.1:5433` by default. The second network also allows outbound connectivity. To return to internal-only mode, run `docker compose -f compose.yaml -f compose.host.yaml down` followed by `docker compose up -d --wait db`.

## Isolated smoke test

Run `sh scripts/test-db-persistence.sh` on macOS, Linux or a Docker-integrated WSL2 shell with OpenSSL. No first-start setup is required. The test uses a random Compose project and temporary secret, checks TCP health and isolation, and verifies a synthetic row after restart and container replacement. Cleanup removes only the test project and its volume.

The test connects via `db` to check valid and incorrect passwords for both roles, migration-created objects, app permissions and repeat provisioning. Run `sh scripts/test-db-persistence.sh --host` with host `psql` and port 5433 free to test both logins through the override.

The isolated test ignores the repository `.env`. To select another free port, set it in the shell, for example `PANTRY_DB_HOST_PORT=55433 sh scripts/test-db-persistence.sh --host`.
