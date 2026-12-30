#!/bin/sh
set -eu
umask 077

cd "$(dirname "$0")/.."
project=$(openssl rand -hex 12)
workdir=$(mktemp -d /tmp/pantry-db.XXXXXXXX)
export PANTRY_DB_PASSWORD_FILE="$workdir/password"

compose() {
    docker compose --env-file /dev/null -p "pantry-test-$project" -f compose.yaml "$@"
}

cleanup() {
    compose down --volumes || echo "Check disposable project $project for leftover resources" >&2
    rm -f "$PANTRY_DB_PASSWORD_FILE"
    rmdir "$workdir"
}

trap cleanup EXIT
trap 'exit 1' HUP INT TERM
openssl rand -hex 32 > "$PANTRY_DB_PASSWORD_FILE"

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
