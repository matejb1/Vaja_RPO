#!/bin/bash
set -e
[ "${DEBUG:-0}" = "1" ] && set -x

SQLCMD=/opt/mssql-tools18/bin/sqlcmd
[ -x "$SQLCMD" ] || { echo "sqlcmd not found at $SQLCMD" >&2; exit 1; }

sql() { "$SQLCMD" -S sqlserver -U sa -P "$MSSQL_SA_PASSWORD" -C -b "$@"; }

# V DEBUG načinu pokaži napake med čakanjem (login failed, host unreachable ...)
[ "${DEBUG:-0}" = "1" ] && ERR=/dev/stderr || ERR=/dev/null

for i in $(seq 1 30); do
    sql -Q "SELECT 1" > /dev/null 2> "$ERR" && break
    [ "$i" -eq 30 ] && { echo "sqlserver not reachable" >&2; exit 1; }
    echo "Waiting for sqlserver... ($i)"
    sleep 2
done

exists=$(sql -h -1 -Q "SET NOCOUNT ON; SELECT COUNT(*) FROM sys.databases WHERE name IN ('eshop','keycloak')" | tr -d '[:space:]')
[ "$exists" = "2" ] && { echo "Databases already exist, skipping init."; exit 0; }

for f in /sql/*.sql; do
    [ -s "$f" ] && echo "Running $f" && sql -i "$f"
done

sql -Q "RESTORE DATABASE [keycloak] FROM DISK = N'/backup/keycloak.bak' WITH REPLACE"

echo "DB init done."
