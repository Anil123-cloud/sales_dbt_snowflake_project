{{ config(materialized = 'view') }}

SELECT * FROM 
{{ source('sales_dbt_snowflake_project', 'payments_raw') }}