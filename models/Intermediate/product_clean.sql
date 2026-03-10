{{ config(materialized='table') }}

SELECT 
      PRODUCT_ID,
      PRODUCT_NAME,
      CATEGORY,
      PRICE,
      STOCK_QUANTITY,
      CREATED_DATE
FROM {{ ref('staging_product') }}      