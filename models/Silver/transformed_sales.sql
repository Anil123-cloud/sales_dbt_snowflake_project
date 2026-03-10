{{ config(materialized='table') }}

SELECT * FROM {{ ref('transformation_sales') }}
WHERE PRICE IS NOT NULL 
AND QUANTITY > 0