
SELECT 
      {{ dbt_utils.generate_surrogate_key(['REGION']) }} AS REGION_KEY,
      REGION
  FROM (
        SELECT DISTINCT REGION
        
    FROM {{ ref('transformed_sales') }}
  )