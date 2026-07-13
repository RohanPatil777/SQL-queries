SELECT product_category,
       SUM(quantity * price_per_unit) AS category_revenue,
       ROUND(
           SUM(quantity * price_per_unit) * 100 /
           (
               SELECT SUM(quantity * price_per_unit)
               FROM dmart_orders
               WHERE payment_status = 'Paid'
           ),
           2
       ) AS revenue_ratio
FROM dmart_orders
WHERE payment_status = 'Paid'
GROUP BY product_category;