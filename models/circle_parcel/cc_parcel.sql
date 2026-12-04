WITH nb_products_parcel AS (
    SELECT
        parcel_id,
        SUM(quantity) AS qty,
        COUNT(DISTINCT model_name) AS nb_model
    FROM {{ ref("stg_cc_parcel_products") }}
    GROUP BY parcel_id
)



select
    parcel_id,
    parcel_tracking,
    transporter,
    priority,
    date_purchase,
    date_shipping,
    date_delivery,
    date_cancelled,

    EXTRACT(MONTH FROM date_purchase) AS month_purchase,

    CASE 
        WHEN date_cancelled IS NOT NULL THEN '1-Cancelled'
        WHEN date_delivery IS NOT NULL THEN '4-Delivered'
        WHEN date_shipping IS NOT NULL THEN '3-Shipping'
        WHEN date_purchase IS NOT NULL THEN '2-Purchased'
        
    END AS status,

    DATE_DIFF(date_shipping, date_purchase, DAY) AS expedition_time,
    DATE_DIFF(date_delivery, date_shipping, DAY) AS transport_time,
    DATE_DIFF(date_delivery, date_purchase, DAY) AS delivery_time,

    
    CASE
        WHEN date_delivery IS NULL THEN NULL
        WHEN DATE_DIFF(date_delivery, date_purchase, DAY) > 5 THEN DATE_DIFF(date_delivery, date_purchase, DAY)
        ELSE 0
    END AS delay,


    qty,
    nb_model


FROM {{ ref("stg_cc_parcel")}}
LEFT JOIN nb_products_parcel
    USING(parcel_id)


-----Ortalama teslim gün sayısını bulma
-----Bu sorguda 4.15 çıktı

/*

WITH a AS (
  SELECT 
    PARSE_DATE('%B %d, %Y', date_purchase) AS date_purchase,
    PARSE_DATE('%B %d, %Y', date_delivery) AS date_delivery
  FROM `woven-howl-515808-h2.raw_data_circle.raw_cc_parcel`
),

b AS (
  SELECT
    DATE_DIFF(date_delivery, date_purchase, DAY) AS delivery_time
  FROM a
)

SELECT
  ROUND(AVG(delivery_time), 2) AS avg_delivery_time
FROM b
*/