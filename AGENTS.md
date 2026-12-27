# AGENTS.md

Guidance for AI agents and contributors working in this project.

## Snowflake environment

- Database: `DEMO_DB`
- Schema: `TPCH_TRANSFORMED`
- Warehouse: `DEMO_WH`

## dbt commands

Run all commands from the repository root.

- Build the whole project: `dbt build --project-dir dbt/`
- Build a single model: `dbt build --select <model_name> --project-dir dbt/`

## Conventions

- Model files use snake_case names (for example `orders_summary.sql`).
- Source data is `SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`. All raw tables must be referenced through `dbt/models/_sources.yml` using `{{ source('tpch', '<table>') }}`; never hard-code raw table names in models.

## Git workflow

- Feature branches follow the pattern `feature/<description>`.
- Pull requests are required before merging to `main`.

## Tooling

- This project uses CoCo Desktop. Do not use the `cortex` CLI command.
