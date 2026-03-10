{{ config(materialized='table' , transient = false) }}

WITH customers AS (

    SELECT
        customer_key
    FROM {{ ref('Dim_customers_mart') }}

),

events AS (

    SELECT
        event_id,
        event_type,
        event_timestamp
    FROM {{ ref('Dim_events_clean') }}

),

orders AS (

    SELECT
        order_id,
        order_amount,
        order_status,
        order_channel,
        order_timestamp
    FROM {{ ref('Dim_order_clean') }}

),

payments AS (

    SELECT
        payment_id,
        payment_amount,
        payment_method,
        payment_status
    FROM {{ ref('Dim_payments_clean') }}

),

products AS (

    SELECT
        product_id,
        price,
        stock_quantity
    FROM {{ ref('Dim_product_clean') }}

),

transactions AS (

    SELECT
        transaction_id,
        amount,
        transaction_type,
        status
    FROM {{ ref('Dim_transactions_clean') }}

)

SELECT

    c.customer_key,
    e.event_id,
    o.order_id,
    p.payment_id,
    pr.product_id,
    t.transaction_id,

    o.order_amount,
    p.payment_amount,
    pr.price AS product_price,
    pr.stock_quantity,
    t.amount AS transaction_amount,

    e.event_timestamp,
    o.order_timestamp

FROM orders o

LEFT JOIN customers c
ON c.customer_key = o.order_id   -- adjust if order has customer_key

LEFT JOIN events e
ON e.event_id = o.order_id

LEFT JOIN payments p
ON p.payment_id = o.order_id

LEFT JOIN products pr
ON pr.product_id = o.order_id

LEFT JOIN transactions t
ON t.transaction_id = o.order_id 