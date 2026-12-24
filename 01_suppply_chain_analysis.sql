-- AI-Based Supply Chain Risk Analysis System
-- SQL Business Analysis

-- 1. Check total number of orders
SELECT COUNT(*) AS total_orders
FROM supply_chain_data;

-- 2. Check risky orders
SELECT COUNT(*) AS risky_orders
FROM supply_chain_data
WHERE late_delivery_risk = 1;

-- 3. Risky orders by shipping mode
SELECT
    shipping_mode,
    COUNT(*) AS risky_orders
FROM supply_chain_data
WHERE late_delivery_risk = 1
GROUP BY shipping_mode
ORDER BY risky_orders DESC;
-- 4. Risky orders by customer segment
SELECT
    customer_segment,
    COUNT(*) AS risky_orders
FROM supply_chain_data
WHERE late_delivery_risk = 1
GROUP BY customer_segment
ORDER BY risky_orders DESC;


-- 5. Total sales by market
SELECT
    market,
    ROUND(SUM(sales_per_customer), 2) AS total_sales
FROM supply_chain_data
GROUP BY market
ORDER BY total_sales DESC;


-- 6. Risky orders by product category
SELECT
    category_name,
    COUNT(*) AS risky_orders
FROM supply_chain_data
WHERE late_delivery_risk = 1
GROUP BY category_name
ORDER BY risky_orders DESC
LIMIT 10;
-- 7. Overall delivery risk percentage
SELECT
    COUNT(*) AS total_orders,
    SUM(late_delivery_risk) AS risky_orders,
    ROUND(
        SUM(late_delivery_risk) * 100.0 / COUNT(*), 2
    ) AS risk_percentage
FROM supply_chain_data;