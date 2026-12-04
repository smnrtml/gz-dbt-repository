{{ config(
    materialized='table',
    partition_by={
      "field": "date_purchase",
      "data_type": "date",
      "granularity": "day"
    }
) }}

SELECT
    pr.parcel_id,
    pr.model_name,
    pr.quantity,
    p.parcel_tracking,
    p.transporter,
    p.priority,
    p.date_purchase,
    p.date_shipping,
    p.date_delivery,
    p.date_cancelled,
    p.month_purchase,
    p.status,
    p.expedition_time,
    p.transport_time,
    p.delivery_time,
    p.delay

FROM {{ ref('stg_cc_parcel_products') }} AS pr
LEFT JOIN {{ ref('cc_parcel') }} AS p
    USING (parcel_id)
