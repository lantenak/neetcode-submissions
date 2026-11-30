-- Write your query below
WITH customer_product AS (
    SELECT
        customer_id,
        product_id,
        COUNT(*) AS cnt
    FROM orders
    GROUP BY
        customer_id,
        product_id
),

ranked AS (
    SELECT
        customer_id,
        product_id,
        RANK() OVER (PARTITION BY customer_id ORDER BY cnt DESC) AS rnk
    FROM customer_product
)

SELECT
    r.customer_id,
    r.product_id,
    p.product_name
FROM ranked r
INNER JOIN products p ON r.product_id = p.product_id
INNER JOIN customers c ON r.customer_id = c.customer_id
WHERE r.rnk = 1;
