# Snowflake ELT Pipeline with dbt

## Architecture Overview

![Pipeline Architecture](architecture.png)

This project simulates a Change Data Capture (CDC) pipeline using Jupyter for data generation, AWS S3 as the landing zone, Snowflake as the data warehouse, and dbt for transformation.

Incremental models process new data based on `MAX(CHANGE_TIME)`.

## Overview

This project demonstrates a modern ELT pipeline using:

- Python (data generation)
- AWS S3 (raw storage)
- Snowflake (data warehouse)
- dbt (transformations and incremental models)
- SQL

## Architecture

Raw layer:

- `DBT_ELT.STAGING.ORDERS`

Staging layer (dbt view):

- `DBT_ELT.ANALYTICS.STG_ORDERS`

Incremental model:

- `DBT_ELT.ANALYTICS.ORDERS`

Analytics mart:

- `DBT_ELT.ANALYTICS.FCT_ORDERS`

## Key Features

- Incremental loading using dbt
- Layered warehouse architecture (raw, staging, mart)
- Cloud storage integration
- Data quality testing
- Production-style schema separation

## Repository Structure

- `dbt_elt/` - dbt project, including models, macros, analyses, seeds, snapshots, and tests
- `dbt_elt/dbt_project.yml` - dbt project configuration
- `notebooks/` - notebooks used for data generation and exploration
- `architecture.png` - pipeline architecture diagram

## How to Run

Prerequisites: a Snowflake account with the raw orders data loaded, dbt installed, and a configured dbt profile for Snowflake.

1. Load raw data into Snowflake.
2. Change into the dbt project directory:

   ```bash
   cd dbt_elt
   ```

3. Build and test the models:

   ```bash
   dbt run
   dbt test
   dbt docs generate
   ```

This project simulates a real-world cloud data engineering workflow.
