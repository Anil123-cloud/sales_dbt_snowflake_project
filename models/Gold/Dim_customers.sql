{{ config(materialized='table' , transient= false )  }}

SELECT 
      {{ dbt_utils.generate_surrogate_key(['CUSTOMER_NAME']) }} AS CUSTOMER_KEY,
      CUSTOMER_NAME
  FROM (
    SELECT 
         DISTINCT CUSTOMER_NAME
  FROM  {{ ref('transformed_sales') }}
  ) 