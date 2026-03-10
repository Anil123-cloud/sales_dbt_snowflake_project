{{ config(materialized= 'table' , transient = false) }}

SELECT 
      TRANSACTION_ID,
      AMOUNT,
      TRANSACTION_TYPE,
      STATUS,
      TRANSACTION_TIMESTAMP 

FROM {{ ref('transactions_clean') }}      