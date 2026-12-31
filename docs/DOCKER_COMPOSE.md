# Pantry to Plate — Local Compose design

Proposal for [Issue #8](https://github.com/tejas-p-ramesh09/pantry-to-plate/issues/8). Only the database experiment below has run. The disposable Compose fixtures stayed outside the repository.

## Proposed startup

After one-time local configuration, run `docker compose up` from the eventual repository root. Build the API image locally. Start the database first, run migrations once, then serve the app.

| Service | Contract | Failure behavior |
| --- | --- | --- |
| db | PostgreSQL 16 with a project-scoped named volume at `/var/lib/postgresql/data`. Probe TCP with pg_isready on container loopback. No published DB port. | Wait for service_healthy. Give initialization extra time on slower machines. |
| migrate | Use the same image as the app with a separate migration role. Run `alembic upgrade head` after db is healthy, once #7 provides migrations. | Require service_completed_successfully before app startup. Keep the volume on failure. |
| app | Start the #6 entry point as an unprivileged user on container port 8000. Publish to host loopback only. Connect to `db:5432` with an application role. | Probe `/health` for process health. Use a separate readiness endpoint with a bounded database query to return 503 during outages. Retry connections after recovery. |

Compose startup ordering alone cannot handle a later database outage. The application must reconnect without restart. Confirm the exact entry point, readiness path, settings and migration command with Jagadesh before integration. If #7 is pending, start the app after db is healthy and track migration integration separately.

## Build and configuration

- Use matching Python versions and Linux base images in builder and runtime stages. Install locked production dependencies with uv in the builder. Copy only the runtime environment and app code to the final image. Set an explicit non-root USER and verify its effective UID. Use Python’s standard library for the HTTP probe.
- Build for native ARM64 and AMD64 without forcing emulation. Pin reviewed image versions and digests at integration. Exclude local environments, credentials, dumps, Git metadata and caches from build context.
- Mount separate local secret files for bootstrap, migrations and app access. Never give the app the bootstrap role. Use placeholder-only examples. Changing initialization variables alone will not rotate existing database credentials.
- Use Compose service names and relative paths. Keep the default database private. If a host debugger needs access, an optional override could publish only `127.0.0.1:5433:5432` after checking availability.

## README outline for macOS and Windows

1. Start Docker Desktop in Linux container mode. Check `docker version` and `docker compose version`. On Windows use PowerShell or a WSL2 checkout with Docker integration. Keep shell scripts LF.
2. Follow the future setup instructions to create local settings and secrets. Run `docker compose up`. In another terminal check `docker compose ps -a`, then open `http://127.0.0.1:8000/health`.
3. Verify the readiness endpoint and a synthetic write. Run `docker compose restart db`, then check reconnection and persistence. Repeat after `docker compose down` and `docker compose up` with the same project name. Never use volume removal for routine shutdown.

## Isolated experiment results

Docker Engine 29.10.2, Compose 5.8.1, Linux ARM64, cached postgres:16 reporting 16.14. Internal-only network, zero published ports, fresh named volume and disposable password. SQL ran inside the container. The lab bootstrap user is for testing only.

| Check | Observed |
| --- | --- |
| Startup | Compose validation passed and the TCP probe reached healthy |
| Restart | The original synthetic row survived a database restart |
| Recreation | A new container attached to the retained volume returned the same row |
| Negative test | The no-tcp override disabled TCP listening. Docker reported unhealthy with no response on container loopback |
| Recovery | Recreating with the normal configuration restored healthy status and the original row |
| Cleanup | Removed the lab container, network, volume and password. No project resources remained |

The probe tests server availability. The SQL checks used a local socket and do not prove API authentication, schema readiness or backup restoration.

For a repeat test, use a fresh Compose project, private network, disposable credentials and a new volume. Disable TCP listening only in the isolated test container, then restore the normal configuration and verify the original row.

Still to verify with the real application: non-root execution, one-command startup, app health and readiness, migrations, persistence through the API, Windows setup and AMD64 behavior.
