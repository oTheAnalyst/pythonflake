WITH cte1 AS (
  SELECT 
      u.city,
      RANK() OVER ( ORDER BY count(t.order_id) DESC) AS total_rank,
      COUNT(t.order_id) as total_orders
  FROM trades as t
  LEFT JOIN users as u
  ON t.user_id = u.user_id 
  WHERE t.status ILIKE 'Completed'
  GROUP BY u.city
)
SELECT 
      city,
      total_orders
FROM cte1
WHERE total_rank <= 3
ORDER BY total_orders DESC


        




