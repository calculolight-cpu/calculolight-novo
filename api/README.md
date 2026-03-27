# API Cálculo Light

## Subir PostgreSQL e aplicar migrations

### Opção 1: Docker (recomendado)

```bash
cd api
npm run db:up
npm run db:migrate:docker
```

### Opção 2: PostgreSQL local (com `psql` instalado)

1. Copie o arquivo de exemplo de variáveis:

```bash
cd api
cp .env.example .env
```

2. Exporte as variáveis (ou carregue via shell):

```bash
export DB_HOST=localhost
export DB_PORT=5432
export DB_NAME=calculolight
export DB_USER=calculolight
export DB_PASSWORD=calculolight
```

3. Rode as migrations:

```bash
npm run db:migrate
```

## Executar API

```bash
npm install
npm start
```

## Arquivos importantes

- `migrations/001_init.sql`
- `migrations/002_indexes.sql`
- `migrations/003_updated_at_triggers.sql`
- `specs/openapi.yaml`
