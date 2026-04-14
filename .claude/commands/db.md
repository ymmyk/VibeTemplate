Use the namespaced database recipes in `justfile`.

Preferred entrypoints:
1. `just db-migrate`
2. `just db-rollback`
3. `just db-backup`
4. `just db-restore <file>`

If a database workflow is missing, add a `db-*` recipe before falling back to raw shell commands.
