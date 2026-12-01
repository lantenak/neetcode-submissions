-- Write your query below
WITH cte_1 AS (
    SELECT
        user_id,
        visit_date,
        LEAD(visit_date) OVER (PARTITION BY user_id ORDER BY visit_date ASC) AS ld
    FROM user_visits
),

cte_2 AS (
    SELECT
        user_id,
        visit_date AS start_dt,
        COALESCE(ld, '2021-01-01'::DATE) AS end_dt
    FROM cte_1
),

cte_3 AS (
    SELECT
        user_id,
        (end_dt - start_dt) AS diff
    FROM cte_2
)

SELECT
    user_id,
    MAX(diff) AS biggest_window
FROM cte_3
GROUP BY user_id
ORDER BY user_id ASC;
