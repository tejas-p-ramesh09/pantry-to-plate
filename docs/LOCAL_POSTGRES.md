# Local PostgreSQL for Issue #8

This step runs the database only. The API and Alembic integration depend on #6 and #7. Use Docker Compose v2 or newer with Linux containers and run commands from the repository root.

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

Run `docker compose up -d --wait db`, then `docker compose ps`. To open a SQL shell, use `docker compose exec db psql -U pantry_admin -d pantry`. Exit with `\q`.

The database listens on the internal Compose network at `db:5432`. No host port is published. The health check tests TCP readiness, not credentials or migrations. Reserve the bootstrap administrator for setup. The future API should use a separate restricted role. The local database limit is one CPU and 768 MiB.

Use `docker compose down` to stop. The named volume persists under the same project name. Adding `--volumes` deletes the data. Changing the password file alone does not rotate credentials in an initialized volume.

## Isolated smoke test

Run `sh scripts/test-db-persistence.sh` on macOS, Linux or a Docker-integrated WSL2 shell with OpenSSL. No first-start setup is required. The test uses a random Compose project and temporary secret, checks TCP health and isolation, and verifies a synthetic row after restart and container replacement. Cleanup removes only the test project and its volume.
