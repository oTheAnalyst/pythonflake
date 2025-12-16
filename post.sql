SELECT 
date_part('month', submit_date) as mth,
AVG(mean(stars),2) average_star_rating,
product_id
FROM reviews
GROUP BY mth, product_id

;




