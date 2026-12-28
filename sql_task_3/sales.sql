
-- 66. Duplicate customer email addresses.
SELECT LOWER(email) AS email_address, COUNT(*) AS occurrences
FROM customers
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;

-- 67. Highest-selling product in each category (by quantity sold).
WITH product_sales AS (
    SELECT p.product_id, p.product_name, p.category,
           COALESCE(SUM(oi.quantity),0) AS quantity_sold
    FROM products p LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.category
),
ranked_sales AS (
    SELECT *, RANK() OVER (
        PARTITION BY category ORDER BY quantity_sold DESC
    ) AS sales_rank
    FROM product_sales
)
SELECT product_id, product_name, category, quantity_sold
FROM ranked_sales WHERE sales_rank = 1;

-- 68. Transaction using BEGIN, COMMIT and ROLLBACK.
-- Successful transaction example:
BEGIN;
UPDATE products SET stock = stock - 1
WHERE product_id = 1 AND stock >= 1;
-- Check the affected row count. If it is 1, continue:
COMMIT;

-- Rollback example (demonstration only; changes are undone):
BEGIN;
UPDATE products SET price = price + 100 WHERE product_id = 1;
ROLLBACK;

-- END OF ASSIGNMENT
