# Tasks Folder

Use this folder as the durable plan and decision trail for non-trivial work.

## Layout

1. Normal work: `tasks/YYYY-MM-DD/<slug>.md`
2. Milestones or epics: `tasks/milestone-<n>-<slug>/README.md`

## Size Rules

1. `XS/S`: no task file required
2. `M/L/XL`: create a task file before coding
3. Treat destructive, schema, security, privacy, and broad integration changes as `M+` even when small

## Required Sections For `M+`

1. Verdict
2. Scope in/out
3. Assumptions
4. Checklist
5. Risks / failure modes
6. Validation plan
7. Decision log

## Slug Rules

1. Use lowercase kebab-case
2. Keep names short but specific
3. Prefer problem or outcome names over ticket IDs alone

## Templates

- Normal task template: `tasks/templates/task.md`
- Milestone template: `tasks/templates/milestone-readme.md`
