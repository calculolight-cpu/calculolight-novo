#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONTAINER_NAME="${CONTAINER_NAME:-calculolight-postgres}"
MIGRATIONS_DIR="${MIGRATIONS_DIR:-$ROOT_DIR/migrations}"
DB_NAME="${DB_NAME:-calculolight}"
DB_USER="${DB_USER:-calculolight}"

if ! command -v docker >/dev/null 2>&1; then
  echo "❌ docker não encontrado no sistema." >&2
  exit 1
fi

if [ ! -d "$MIGRATIONS_DIR" ]; then
  echo "❌ Diretório de migrations não encontrado: $MIGRATIONS_DIR" >&2
  exit 1
fi

if ! docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  echo "❌ Container ${CONTAINER_NAME} não está em execução." >&2
  exit 1
fi

echo "▶ Aplicando migrations via container ${CONTAINER_NAME}"
for file in "$MIGRATIONS_DIR"/*.sql; do
  [ -e "$file" ] || continue
  echo "  • $(basename "$file")"
  docker exec -i "$CONTAINER_NAME" psql -U "$DB_USER" -d "$DB_NAME" -v ON_ERROR_STOP=1 < "$file"
done

echo "✅ Migrations aplicadas com sucesso no container ${CONTAINER_NAME}."
