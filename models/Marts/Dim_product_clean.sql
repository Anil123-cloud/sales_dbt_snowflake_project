{{ config(materialized= 'table' , transient = false) }}

SELECT 
      PRODUCT_ID,
      PRODUCT_NAME,
      CATEGORY,
      PRICE,
      STOCK_QUANTITY,
      CREATED_DATE

FROM {{ ref('product_clean') }}      