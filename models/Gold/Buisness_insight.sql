{{ config(materialized='table' , transient= false )  }}

SELECT 
     D.CUSTOMER_KEY,
     P.PRODUCT_KEY,
     A.DATE_KEY,
     R.REGION_KEY,
     F.QUANTITY,
     F.PRICE,
     (F.QUANTITY * F.PRICE) AS TOTAL_AMOUNT,
 FROM {{ ref('transformation_sales')  }}  F 
 JOIN {{ ref('Dim_customers') }} D 
 ON F.CUSTOMER_NAME = D.CUSTOMER_NAME 
 JOIN {{ ref('Dim_products') }} P 
 ON F.PRODUCT = P.PRODUCT 
 JOIN {{ ref('Dim_date') }} A 
 ON F.SALE_DATE = A.SALE_DATE 
 JOIN {{  ref('Dim_region') }} R 
 ON F.REGION = R.REGION  

WHERE (F.QUANTITY * F.PRICE) > 0

 