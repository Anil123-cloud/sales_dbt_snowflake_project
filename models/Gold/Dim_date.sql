{{ config(materialized='table' , transient= false )  }}

SELECT 
      {{ dbt_utils.generate_surrogate_key(['SALE_DATE']) }} AS DATE_KEY,
      SALE_DATE
  FROM (
       SELECT DISTINCT SALE_DATE

  FROM  {{ ref('transformed_sales') }}
  ) 