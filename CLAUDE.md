# Project Agent Instructions

Use `just` for day-to-day repo driving. If a workflow belongs in the project, add or update a pseudo-namespaced recipe in `justfile` before documenting a one-off shell command.

## Operating Mode

1. Start each request with a T-shirt size: `XS`, `S`, `M`, `L`, or `XL`.
2. Default to maximum signal density: verdict in the first 1-3 lines, tight bullets, no fluff.
3. Ask one precise clarifying question only when blocked on critical ambiguity.
4. Fix root cause. Avoid speculative refactors and temporary patches unless explicitly requested.
5. Keep changes minimal, local, and easy to validate.
6. Update workflow docs when commands, contracts, or architecture change.

## Task Files

1. `XS/S` work: no task file required. Give a short inline plan and proceed.
2. `M/L/XL` work: create `tasks/YYYY-MM-DD/<slug>.md` before coding.
3. Milestone or epic work: use `tasks/milestone-<n>-<slug>/README.md`.
4. Every `M+` task file must include:
   - verdict
   - scope in/out
   - assumptions
   - checklist
   - risks
   - validation plan
   - decision log
5. Treat work as `M+` even if it looks small when it is destructive, changes data models, affects security or privacy, or changes broad integration behavior.
6. Keep the task file current as the work evolves.

## Execution Discipline

1. For non-trivial work, plan first and implement second.
2. If a task follows an existing pattern, locate a canonical example before inventing a new one.
3. Approval is required for `M+` work after risks and assumptions are surfaced.
4. During execution, give concise progress updates.
5. Keep `just check` green before finish.
6. End with a compact summary of changes, risks, and validation results.

## Justfile Contract

Day-to-day workflows should route through `just`, especially:

- `just`
- `just bootstrap`
- `just dev`
- `just dev-backend`
- `just dev-frontend`
- `just test`
- `just lint`
- `just fmt`
- `just check`
- `just ci`
- `just db-migrate`
- `just db-rollback`
- `just db-backup`
- `just db-restore`

Prefer pseudo-namespaced recipes grouped by concern:

- `dev-*` for local runtime entrypoints
- `db-*` for schema, backup, and restore operations
- `build-*` for packaging or asset builds
- `ops-*` for operational helpers

If a needed workflow command is missing, add it to `justfile` first.
