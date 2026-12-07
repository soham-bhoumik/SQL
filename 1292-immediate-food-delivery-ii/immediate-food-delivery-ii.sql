
SELECT
    ROUND(
        100.0 * COUNT(CASE WHEN C = 0 THEN 1 END) / COUNT(*),
        2
    ) AS immediate_percentage
FROM (
    SELECT
        CASE
            WHEN order_date = customer_pref_delivery_date THEN 0
            ELSE 1
        END AS C
    FROM (
        SELECT
            *,
            RANK() OVER(
                PARTITION BY customer_id
                ORDER BY order_date
            ) AS rn
        FROM Delivery
    ) T
    WHERE rn = 1
) X;
