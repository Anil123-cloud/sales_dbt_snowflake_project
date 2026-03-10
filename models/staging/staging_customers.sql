{{ config(materialized = 'view') }}

SELECT * FROM 
{{ source('sales_dbt_snowflake_project', 'customers_raw') }}