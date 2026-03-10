{{ config(materialized= 'table' , transient = false) }}

SELECT 
      PAYMENT_ID,
      PAYMENT_AMOUNT,
      PAYMENT_METHOD,
      PAYMENT_STATUS,
      PAYMENT_TIMESTAMP

 FROM {{ ref('payments_clean') }}     
