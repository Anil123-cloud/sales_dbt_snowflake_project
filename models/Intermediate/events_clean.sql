{{ config(materialized='table') }}

SELECT 
      EVENT_ID,
      EVENT_TYPE,
      EVENT_TIMESTAMP
FROM {{ ref('staging_events') }}      