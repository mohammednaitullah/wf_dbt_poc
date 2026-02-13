# SAP Interface Files DBT Project

This DBT project processes SAP interface files landing in Snowflake following a medallion architecture:

- **Staging Models**: Standardize, clean, and enrich SAP interface data (see `models/staging`).
- **Reusable Macros**: Implement all Informatica maplets and business logic as DBT macros (see `macros/`).
- **Mart Models**: Create final and archive sets with explicit union-all logic per record type (see `models/marts`).
- **Test Coverage**: All partitioning columns (`eff_fm_tistmp`) have not-null checks. CASE macro outputs use accepted_values tests. All unions use explicit column selection.
- **Configurable Parameters**: All filter values, schema/table names, IDs, etc., are configured in `dbt_project.yml`.

## Running

1. Update your connection in `profiles.yml`.
2. Adjust values in `dbt_project.yml` as needed for your env, including schema and ID values.
3. Run: `dbt run --full-refresh` to build all models, or `dbt build` for tests and docs as well.

## Table/Model Orchestration

- Staging models build first, then marts in parallel. Archives incrementally append, main marts full-refresh truncate.

## Lineage & Docs

- View full DAG and docs at: `dbt docs serve`.
