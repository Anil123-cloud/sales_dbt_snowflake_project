{{ config(materialized='table') }}

SELECT 
      ORDER_ID,
      ORDER_AMOUNT,
      ORDER_STATUS,
      ORDER_CHANNEL,
      ORDER_TIMESTAMP
FROM {{ ref('staging_order') }}      
