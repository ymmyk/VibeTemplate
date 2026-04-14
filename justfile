set shell := ["bash", "-euo", "pipefail", "-c"]
set dotenv-filename := ".env.just"
set dotenv-load

# VibeTemplate - baseline task runner

default:
    @just --list --unsorted

bootstrap:
    @command -v just >/dev/null || { echo "Missing required tool: just"; exit 1; }
    @if [ ! -f .env.just ] && [ -f .env.just.example ]; then \
        cp .env.just.example .env.just; \
        echo "Created .env.just from .env.just.example"; \
      fi
    @echo "Bootstrap ready. Customize .env.just or edit justfile recipes for this stack."

dev:
    @if [ -n "${DEV_CMD:-}" ]; then \
        eval "${DEV_CMD}"; \
      else \
        just dev-backend; \
      fi

dev-backend:
    @cmd="${DEV_BACKEND_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        eval "$cmd"; \
      else \
        echo "Set DEV_BACKEND_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

dev-frontend:
    @cmd="${DEV_FRONTEND_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        eval "$cmd"; \
      else \
        echo "Set DEV_FRONTEND_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

test:
    @cmd="${TEST_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        eval "$cmd"; \
      else \
        echo "Set TEST_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

lint:
    @cmd="${LINT_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        eval "$cmd"; \
      else \
        echo "Set LINT_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

fmt file="":
    @cmd="${FMT_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        FILE_PATH="{{ file }}" eval "$cmd"; \
      else \
        echo "Set FMT_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

check:
    @just fmt
    @just lint
    @just test

ci:
    @just check

db-migrate:
    @cmd="${DB_MIGRATE_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        eval "$cmd"; \
      else \
        echo "Set DB_MIGRATE_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

db-rollback steps="1":
    @cmd="${DB_ROLLBACK_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        DB_STEPS="{{ steps }}" eval "$cmd"; \
      else \
        echo "Set DB_ROLLBACK_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

db-revision name:
    @cmd="${DB_REVISION_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        DB_REVISION_NAME="{{ name }}" eval "$cmd"; \
      else \
        echo "Set DB_REVISION_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

db-backup output="":
    @cmd="${DB_BACKUP_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        BACKUP_OUTPUT="{{ output }}" eval "$cmd"; \
      else \
        echo "Set DB_BACKUP_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi

db-restore input:
    @cmd="${DB_RESTORE_CMD:-}"; \
      if [ -n "$cmd" ]; then \
        DB_RESTORE_INPUT="{{ input }}" eval "$cmd"; \
      else \
        echo "Set DB_RESTORE_CMD in .env.just or replace this recipe."; \
        exit 1; \
      fi
