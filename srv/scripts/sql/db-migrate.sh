#!/bin/bash
# Na novo pripravi bazo eshop: po vrsti zažene vse *.sql skripte v tej mapi (1_structure, 2_data, ...).
# POZOR: 1_structure.sql bazo pobriše in ustvari na novo, vsi obstoječi podatki se izgubijo.

set -e

# Always run from the directory where this script is located
cd "$(dirname "$0")"

# Configuration
DB_NAME="eshop"
DB_USER="sa"
DB_PASSWORD="Test1234"
CONTAINER="sqlserver"
SQLCMD="/opt/mssql-tools18/bin/sqlcmd"
TMP_DIR="/tmp/sql"

# Git Bash na Windows ne sme pretvarjati poti v ukazih za kontejner
export MSYS_NO_PATHCONV=1

sql() {
    docker exec "$CONTAINER" "$SQLCMD" -S localhost -U "$DB_USER" -P "$DB_PASSWORD" -C -b -r1 "$@"
}

# Prekini obstoječe povezave (npr. zagnan backend), da se baza lahko pobriše
sql -Q "IF DB_ID('${DB_NAME}') IS NOT NULL ALTER DATABASE [${DB_NAME}] SET SINGLE_USER WITH ROLLBACK IMMEDIATE"

# Kopiraj skripte v kontejner in jih zaženi po vrsti
docker exec "$CONTAINER" mkdir -p "$TMP_DIR"
for f in *.sql; do
    echo "Running $f"
    docker cp "$f" "${CONTAINER}:${TMP_DIR}/$f"
    sql -i "${TMP_DIR}/$f" > /dev/null
done

docker exec "$CONTAINER" rm -rf "$TMP_DIR"

echo "Database ${DB_NAME} migrated successfully!"
