{{ config(materialized= 'table' , transient = false) }}

SELECT 
      ORDER_ID,
      ORDER_AMOUNT,
      ORDER_STATUS,
      ORDER_CHANNEL,
      ORDER_TIMESTAMP

FROM {{ ref('order_clean') }}    