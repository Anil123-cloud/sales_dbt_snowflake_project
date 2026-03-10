{{ config(materialized='table') }}

SELECT 
      CUSTOMER_NAME,
      PRODUCT,
      CATEGORY,
      QUANTITY,
      PRICE,
      SALE_DATE,
      REGION 
FROM SALES_DATABASE.SALES_SCHEMA.SALES_RAW

