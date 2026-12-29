{{
  config(
    materialized='incremental',
    unique_key=['id'],
    incremental_strategy='merge',
    on_schema_change = 'append_new_columns'
  )
}}


select 
* 
from 
{{ source("dbo", "orders")}}


{% if is_incremental() %}
  -- Subtracting a lookback window (e.g., 3 days) prevents missing late-arriving data
  where created_at >= (
      select dateadd(day, -3, coalesce(max(created_at), '1900-01-01')) 
      from {{ this }}
  )
{% endif %}


