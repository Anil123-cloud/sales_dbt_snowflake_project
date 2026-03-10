{{ config(materialized='table') }}

SELECT 
      PAYMENT_ID,
      PAYMENT_AMOUNT,
      PAYMENT_METHOD,
      PAYMENT_STATUS,
      PAYMENT_TIMESTAMP
FROM {{ ref('staging_payments') }}      