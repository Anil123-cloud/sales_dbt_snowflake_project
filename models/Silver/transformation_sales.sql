{{ config(materialized='table') }}

SELECT 
     coalesce(initcap(trim(customer_name)), 'unknown') as customer_name,
     initcap(trim(product)) AS product,
     initcap(trim(category)) AS category,
     coalesce(quantity, 0) AS quantity,
     price,
     sale_date,
     coalesce(initcap(trim(region)), 'unknown') AS region 
 FROM {{  ref('staging_sales') }}    