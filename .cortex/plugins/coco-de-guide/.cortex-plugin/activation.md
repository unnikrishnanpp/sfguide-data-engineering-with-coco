# coco-de-guide

dbt/Snowflake data engineering plugin for this project. It includes:

- **Skill: `new-dbt-model`**: creates new dbt models following the team conventions (use `dbt build`, primary key `not_null`/`unique` tests in `_schema.yml`, raw tables only through `_sources.yml`).
- **Hook: production safety**: a PreToolUse hook that blocks any dbt command using `--target prod`. Production changes go through the CI/CD pipeline.
- **Subagent: `dbt-review`**: reviews changed dbt models against `origin/main`, runs `dbt build` for each, and reports PASS/FAIL per convention.
