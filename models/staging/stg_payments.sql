WITH source AS (SELECT * FROM {{ ref('raw_payments') }})

SELECT
    id AS payment_id
    , order_id
    , payment_method
    , amount / 100.0 AS amount
FROM source
