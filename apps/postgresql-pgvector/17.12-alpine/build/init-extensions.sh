#!/bin/bash
set -e

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-'EOSQL'
    CREATE EXTENSION IF NOT EXISTS vector;
    CREATE EXTENSION IF NOT EXISTS pg_repack;
    CREATE EXTENSION IF NOT EXISTS pg_hint_plan;
    CREATE EXTENSION IF NOT EXISTS postgis;
EOSQL

CRON_DB="$(psql -tAc "SELECT current_setting('cron.database_name', true);" --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" | tr -d '[:space:]')"
if [ -n "$CRON_DB" ]; then
    psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$CRON_DB" <<-'EOSQL'
        CREATE EXTENSION IF NOT EXISTS pg_cron;
EOSQL
fi

echo "PostgreSQL extensions initialized successfully"
