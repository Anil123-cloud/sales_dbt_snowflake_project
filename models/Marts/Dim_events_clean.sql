{{ config(materialized= 'table' , transient = false) }}

SELECT 
      EVENT_ID,
      EVENT_TYPE,
      EVENT_TIMESTAMP 

FROM {{ ref('events_clean') }}      