use ecommerce;
show tables;
SELECT
    MIN(order_purchase_timestamp) AS first_order,
    MAX(order_purchase_timestamp) AS last_order
FROM olist_orders_dataset;
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(order_id) AS total_orders
FROM olist_orders_dataset
GROUP BY month
ORDER BY month;
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM olist_order_payments_dataset;
SELECT
    ROUND(AVG(payment_value), 2) AS average_payment
FROM olist_order_payments_dataset;
SELECT
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM olist_customers_dataset; 
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT c.customer_unique_id
    FROM olist_customers_dataset c
    JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(o.order_id) > 1
) AS repeat_buyers;
SELECT
    ROUND(
        (2997.0 / 96096) * 100, 2
    ) AS repeat_customer_percentage;
    SELECT
    product_id,
    COUNT(*) AS total_sold
FROM olist_order_items_dataset
GROUP BY product_id
ORDER BY total_sold DESC
LIMIT 10;
SELECT
    p.product_category_name,
    COUNT(*) AS total_sold
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_sold DESC
LIMIT 10;
SELECT
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    seller_id,
    ROUND(SUM(price), 2) AS total_revenue
FROM olist_order_items_dataset
GROUP BY seller_id
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    ROUND(SUM(payment_value), 2) AS total_payment
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_payment DESC;
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score DESC;
SELECT
    ROUND(AVG(review_score), 2) AS average_rating
FROM olist_order_reviews_dataset;
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    ROUND(SUM(p.payment_value), 2) AS monthly_revenue
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;
SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS total_revenue
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;
SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        AVG(DATEDIFF(order_delivered_customer_date,
                     order_purchase_timestamp)), 2
    ) AS avg_delivery_days
FROM olist_orders_dataset
WHERE order_status = 'delivered'
GROUP BY order_status;
SELECT
    COUNT(*) AS late_delivered_orders
FROM olist_orders_dataset
WHERE order_status = 'delivered'
AND order_delivered_customer_date > order_estimated_delivery_date;
SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM olist_orders_dataset
         WHERE order_status = 'delivered'),
        2
    ) AS late_delivery_percentage
FROM olist_orders_dataset
WHERE order_status = 'delivered'
AND order_delivered_customer_date > order_estimated_delivery_date;
SELECT
    CASE
        WHEN o.order_delivered_customer_date >
             o.order_estimated_delivery_date
        THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    ROUND(AVG(r.review_score), 2) AS average_rating,
    COUNT(*) AS total_reviews
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY delivery_status;
SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(AVG(r.review_score), 2) AS average_rating
FROM olist_order_items_dataset oi
JOIN olist_order_reviews_dataset r
    ON oi.order_id = r.order_id
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT oi.order_id) >= 50
ORDER BY average_rating DESC
LIMIT 10;
SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    ROUND(AVG(r.review_score), 2) AS average_rating
FROM olist_order_items_dataset oi
JOIN olist_order_reviews_dataset r
    ON oi.order_id = r.order_id
GROUP BY oi.seller_id
HAVING COUNT(DISTINCT oi.order_id) >= 50
ORDER BY average_rating DESC
LIMIT 10;
SELECT
    c.customer_city,
    COUNT(o.order_id) AS total_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY total_orders DESC
LIMIT 10;
SELECT
    ROUND(SUM(freight_value), 2) AS total_freight_cost,
    ROUND(AVG(freight_value), 2) AS average_freight_cost
FROM olist_order_items_dataset;
SELECT
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price
FROM olist_order_items_dataset;
SELECT
    payment_type,
    COUNT(DISTINCT order_id) AS total_orders
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_orders DESC;
SELECT
    (SELECT COUNT(*) FROM olist_orders_dataset) AS total_orders,

    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM olist_customers_dataset) AS total_customers,

    (SELECT ROUND(SUM(payment_value), 2)
     FROM olist_order_payments_dataset) AS total_revenue,

    (SELECT ROUND(AVG(payment_value), 2)
     FROM olist_order_payments_dataset) AS average_payment,

    (SELECT ROUND(AVG(review_score), 2)
     FROM olist_order_reviews_dataset) AS average_rating,

    (SELECT COUNT(*)
     FROM olist_orders_dataset
     WHERE order_status = 'delivered') AS delivered_orders;