# Customer Analytics dbt Project
# Customer Analytics dbt Project

Snowflake-native dbt project for customer analytics.

## Project Structure

- `models/staging/` - Cleans and standardizes raw source data
- `models/intermediate/` - Business transformations and reusable logic
- `models/marts/` - Analytics-ready tables and views
- `snapshots/` - Historical tracking of changing records
- `seeds/` - Static reference data
- `macros/` - Reusable dbt SQL logic
- `tests/` - Custom data quality tests

## Data Flow

Raw Snowflake tables
→ Staging
→ Intermediate
→ Marts

## Validation

The project is validated using:

- dbt build
- dbt tests
- dbt snapshots
- dbt seeds

Current development environment: `DEV`
Snowflake-native dbt project for customer analytics.
