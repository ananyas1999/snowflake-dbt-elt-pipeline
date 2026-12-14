{{ config(
    materialized='incremental',
    unique_key='ORDER_ID'
) }}

select *
from {{ ref('stg_orders') }}

{% if is_incremental() %}
where change_time > (
    select coalesce(max(change_time), '1900-01-01'::timestamp_ntz) from {{ this }}
)
{% endif %}
