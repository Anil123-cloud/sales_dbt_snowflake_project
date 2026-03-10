{{ config(materialized='table' , transient= false )  }}

SELECT 
      {{ dbt_utils.generate_surrogate_key(['PRODUCT']) }} AS PRODUCT_KEY,
      PRODUCT,
      CATEGORY
  FROM (
        SELECT DISTINCT PRODUCT,
        category
    FROM {{ ref('transformed_sales') }}
  )