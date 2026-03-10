{{ config(materialized = 'table') }}

SELECT 
      TRANSACTION_ID,
      AMOUNT,
      TRANSACTION_TYPE,
      STATUS,
      TRANSACTION_TIMESTAMP
FROM {{ ref('staging_transactions') }}
      