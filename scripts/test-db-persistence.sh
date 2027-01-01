#!/bin/sh
set -eu
umask 077

cd "$(dirname "$0")/.."
project=$(openssl rand -hex 12)

unset PANTRY_APP_PASSWORD PANTRY_MIGRATION_PASSWORD
unset PANTRY_DATABASE_URL PANTRY_MIGRATION_DATABASE_URL
export PANTRY_DB_HOST_PORT="${PANTRY_DB_HOST_PORT:-5433}"
case "$PANTRY_DB_HOST_PORT" in
    *[!0-9]*|0*|??????*) echo "Invalid host port" >&2; exit 1 ;;
esac
if [ "$PANTRY_DB_HOST_PORT" -gt 65535 ]; then
    echo "Invalid host port" >&2
    exit 1
fi
workdir=$(mktemp -d /tmp/pantry-db.XXXXXXXX)
export PANTRY_DB_PASSWORD_FILE="$workdir/password"
host=false
compose() {
    if "$host"; then
        set -- -f compose.host.yaml "$@"
    fi
    docker compose --env-file "$workdir/.env" -p "pantry-test-$project" -f compose.yaml "$@"
}

cleanup() {
    compose down --volumes || echo "Check disposable project $project for leftover resources" >&2
    rm -f "$PANTRY_DB_PASSWORD_FILE" "$workdir/.env"
    rmdir "$workdir"
}

trap cleanup EXIT
trap 'exit 1' HUP INT TERM
openssl rand -hex 32 > "$PANTRY_DB_PASSWORD_FILE"
cat > "$workdir/.env" <<EOF
PANTRY_APP_PASSWORD=$(openssl rand -hex 32)
PANTRY_MIGRATION_PASSWORD=$(openssl rand -hex 32)
PANTRY_DATABASE_URL=postgresql://pantry_app:\${PANTRY_APP_PASSWORD}@127.0.0.1:${PANTRY_DB_HOST_PORT}/pantry
PANTRY_MIGRATION_DATABASE_URL=postgresql://pantry_migrator:\${PANTRY_MIGRATION_PASSWORD}@127.0.0.1:${PANTRY_DB_HOST_PORT}/pantry
EOF

sql() {
    compose exec -T db psql -X -v ON_ERROR_STOP=1 -U pantry_admin -d pantry -Atc "$1"
}

verify() {
    compose up -d --no-recreate --wait --wait-timeout 90 db
    container=$(compose ps -q db)
    test "$(docker inspect -f '{{.State.Health.Status}}' "$container")" = healthy
    test -z "$(docker port "$container")"
    test "$(docker network inspect -f '{{.Internal}}' "pantry-test-${project}_database")" = true
    test "$(sql 'SELECT marker FROM persistence_probe')" = synthetic
}

compose up -d --wait --wait-timeout 90 db
original=$(compose ps -q db)
sql "CREATE TABLE persistence_probe (marker text PRIMARY KEY);
     INSERT INTO persistence_probe VALUES ('synthetic');"
compose restart db
verify
test "$original" = "$container"
echo "Restart retained the test row."

compose down
verify
test "$original" != "$container"
echo "Recreated database is healthy, isolated and retained the test row."

role_sql() {
    compose exec -T db sh -ec '
        export PGPASSWORD="$(cat "/run/secrets/$1_password")"
        exec psql -X -w -h db -U "$2" -d pantry -v ON_ERROR_STOP=1 -Atc "$3"
    ' sh "$@"
}

# Swap the two secrets to prove password authentication is enforced.
expect_rejection() {
    if error=$(role_sql "$1" "$2" 'SELECT 1' 2>&1); then
        echo "Wrong password accepted for $2" >&2
        exit 1
    fi
    case "$error" in
        *"password authentication failed for user"*) ;;
        *) echo "Unexpected login failure for $2" >&2; exit 1 ;;
    esac
}
expect_rejection app pantry_migrator
expect_rejection migration pantry_app
echo "Both roles rejected incorrect passwords."

role_sql migration pantry_migrator 'CREATE TABLE role_probe (id serial PRIMARY KEY, value text)'
role_sql app pantry_app "INSERT INTO role_probe(value) VALUES ('test');
    UPDATE role_probe SET value = 'updated';"
test "$(role_sql app pantry_app 'SELECT value FROM role_probe')" = updated
role_sql app pantry_app 'DELETE FROM role_probe'
if role_sql app pantry_app 'CREATE TABLE forbidden (id int)'; then
    echo "App unexpectedly has schema creation privileges" >&2
    exit 1
fi
compose exec -T db psql -X -U pantry_admin -d pantry -f /docker-entrypoint-initdb.d/10-roles.sql
test "$(role_sql app pantry_app 'SELECT count(*) FROM role_probe')" = 0
echo "Role permissions and repeat provisioning passed."

if [ "${1:-}" = --host ]; then
    host=true
    compose up -d --wait --wait-timeout 90 db
    test "$(compose port db 5432)" = "127.0.0.1:$PANTRY_DB_HOST_PORT"
    test "$(docker network inspect -f '{{.Internal}}' "pantry-test-${project}_host_access")" = false
    # Only connect after Docker has successfully claimed the loopback port.
    . "$workdir/.env"
    host_query() {
        # Keep URLs containing passwords out of process arguments.
        PGPASSWORD="$PANTRY_APP_PASSWORD" PGCONNECT_TIMEOUT=4 \
            psql -X -w -qAt -v ON_ERROR_STOP=1 -h 127.0.0.1 -p "$PANTRY_DB_HOST_PORT" -U pantry_app -d pantry <<EOF
\connect $1
$2;
EOF
    }
    test "$(host_query "$PANTRY_DATABASE_URL" 'SELECT count(*) FROM role_probe')" = 0
    test "$(host_query "$PANTRY_MIGRATION_DATABASE_URL" 'SELECT current_user')" = pantry_migrator
    echo "Host login on loopback passed."
fi
