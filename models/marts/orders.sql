WITH orders AS (SELECT * FROM {{ ref('stg_orders') }})

, payments AS (SELECT * FROM {{ ref('stg_payments') }})

, order_payments AS (
    SELECT
        order_id
        , SUM(amount) AS amount
    FROM payments
    GROUP BY order_id
)

SELECT
    orders.order_id
    , orders.customer_id
    , orders.order_date
    , orders.status
    , COALESCE(order_payments.amount, 0) AS amount
FROM orders
LEFT JOIN order_payments
    ON orders.order_id = order_payments.order_id
