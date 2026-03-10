{{ config(materialized='table') }}

WITH cleaned AS (

    SELECT
        INITCAP(TRIM(FULL_NAME)) AS FULL_NAME,
        coalesce(LOWER(TRIM(EMAIL)), 'unknown') AS EMAIL,
        PHONE,
        CITY,
        COUNTRY,
        CREATED_DATE,

        -- Remove extension + remove non-numeric characters
        REGEXP_REPLACE(
            REGEXP_REPLACE(PHONE, '(x|X)[0-9]+$', ''),
            '[^0-9]',
            ''
        ) AS digits

    FROM {{ ref('staging_customers') }}

)

SELECT
    FULL_NAME,
    EMAIL,
    PHONE,
    CITY,
    COUNTRY,
    CREATED_DATE,

    CASE
        WHEN LENGTH(digits) = 10 THEN '+1' || digits
        WHEN LENGTH(digits) = 11 AND LEFT(digits,1) = '1'
            THEN '+' || digits
        WHEN LEFT(digits,3) = '001'
            THEN '+' || SUBSTR(digits,4)
        ELSE NULL
    END AS standardized_phone

FROM cleaned


