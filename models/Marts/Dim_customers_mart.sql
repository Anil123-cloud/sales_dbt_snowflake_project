{{ config(materialized= 'table' , transient = false) }}

SELECT 
      {{ dbt_utils.generate_surrogate_key(['FULL_NAME']) }} AS customer_key,
      FULL_NAME,
      EMAIL,
      STANDARDIZED_PHONE,
      CITY,
      COUNTRY,
      CREATED_DATE
 FROM {{  ref('customers_clean')  }}    


