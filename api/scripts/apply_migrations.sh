#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MIGRATIONS_DIR="${MIGRATIONS_DIR:-$ROOT_DIR/migrations}"

DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-5432}"
DB_NAME="${DB_NAME:-calculolight}"
DB_USER="${DB_USER:-calculolight}"
DB_PASSWORD="${DB_PASSWORD:-calculolight}"

if ! command -v psql >/dev/null 2>&1; then
  echo "❌ psql não encontrado. Instale cliente PostgreSQL ou execute dentro do container postgres." >&2
  exit 1
fi

if [ ! -d "$MIGRATIONS_DIR" ]; then
  echo "❌ Diretório de migrations não encontrado: $MIGRATIONS_DIR" >&2
  exit 1
fi

export PGPASSWORD="$DB_PASSWORD"
CONN_URI="postgresql://$DB_USER:$DB_PASSWORD@$DB_HOST:$DB_PORT/$DB_NAME"

echo "▶ Aplicando migrations em $CONN_URI"

for file in "$MIGRATIONS_DIR"/*.sql; do
  [ -e "$file" ] || continue
  echo "  • $(basename "$file")"
  psql "$CONN_URI" -v ON_ERROR_STOP=1 -f "$file"
done

echo "✅ Migrations aplicadas com sucesso."
