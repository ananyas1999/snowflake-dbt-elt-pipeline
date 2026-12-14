# dbt_elt

dbt project for the Snowflake ELT pipeline. It transforms raw orders landed in
`DBT_ELT.STAGING.ORDERS` (created by `../snowflake_setup/snowflake_setup.sql`)
into analytics-ready models in Snowflake.

## Models

- `models/staging/stg_orders.sql` - cleaned and typed view over the raw
  `snowflake_source.orders` source, with column descriptions and not-null
  tests in `models/staging/schema.yml`.
- `models/base/orders.sql` - incremental model keyed by `ORDER_ID`; on
  incremental runs it processes rows whose `change_time` is newer than the
  maximum already loaded, so CDC updates merge into the existing records.
- `models/marts/fct_orders.sql` - daily order summary (order count, revenue,
  and units by `order_date`), with descriptions and tests in
  `models/marts/schema.yml`.

## Running

Prerequisites: dbt installed and a `dbt_elt` profile configured for Snowflake
(the profile name is set in `dbt_project.yml`), with the raw orders table
created and loaded.

```bash
dbt run
dbt test
dbt docs generate
```

See the repository root `README.md` for the full pipeline architecture and
setup steps.
