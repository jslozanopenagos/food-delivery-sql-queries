-- -----------------------------------------------------
-- DB selection
-- -----------------------------------------------------
USE food_delivery_app_db;

-- -----------------------------------------------------
-- LEFT JOIN
-- -----------------------------------------------------

-- 1. All users and their customers (if they are customers)
SELECT u.username, c.address, c.phone_number
FROM users u
LEFT JOIN customers c ON u.user_id = c.customer_id;

-- 2. All managers and their establishments
SELECT m.manager_id, u.username, fe.name AS establishment
FROM managers m
LEFT JOIN manager_establishments me ON m.manager_id = me.manager_id
LEFT JOIN food_establishments fe ON me.establishment_id = fe.establishment_id
LEFT JOIN users u ON u.user_id = m.manager_id;

-- 3. All couriers and their assigned orders
SELECT co.courier_id, u.username, o.order_id, o.order_status
FROM couriers co
LEFT JOIN users u ON co.courier_id = u.user_id
LEFT JOIN orders o ON co.courier_id = o.courier_id;

-- 4. MIN/MAX price of items
SELECT fe.name AS restaurant_name, MIN(mi.price) AS cheapest_item, MAX(mi.price) AS most_expensive_item
FROM restaurants r
LEFT JOIN food_establishments fe ON r.restaurant_id = fe.establishment_id
LEFT JOIN restaurant_menu_items rmi ON r.restaurant_id = rmi.restaurant_id
LEFT JOIN menu_items mi ON rmi.restaurant_item_id = mi.item_id
GROUP BY fe.name;

-- 5. Supermarkets and their items
SELECT s.supermarket_id, fe.name AS supermarket_name, mi.name, si.stock_quantity
FROM supermarkets s
LEFT JOIN food_establishments fe ON s.supermarket_id = fe.establishment_id
LEFT JOIN supermarket_items si ON s.supermarket_id = si.supermarket_id
LEFT JOIN menu_items mi ON si.supermarket_item_id = mi.item_id;

-- 6.Total spent per customer
SELECT u.username, SUM(o.total_price) AS total_spent
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN users u ON c.customer_id = u.user_id
GROUP BY u.username;

-- 7. Orders and their payments (if any)
SELECT o.order_id, o.total_price, p.payment_id, p.payment_status
FROM orders o
LEFT JOIN payments p ON o.order_id = p.order_id;

-- 8. Payments and their digital details
SELECT p.payment_id, p.amount, pd.payment_provider
FROM payments p
LEFT JOIN payments_digital pd ON p.payment_id = pd.payment_id;

-- 9. Payments and their cash details
SELECT p.payment_id, p.amount, pc.cash_received
FROM payments p
LEFT JOIN payments_cash pc ON p.payment_id = pc.payment_id;

-- 10. Customers and all orders (even if no order yet)
SELECT c.customer_id, u.username, o.order_id, o.total_price
FROM customers c
LEFT JOIN users u ON c.customer_id = u.user_id
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- -----------------------------------------------------
-- RIGHT JOIN
-- -----------------------------------------------------

-- 1. Customers and users (show all users, even if not customers)
SELECT u.username, c.address
FROM customers c
RIGHT JOIN users u ON c.customer_id = u.user_id;

-- 2. Establishments and managers
SELECT fe.name, m.manager_id, u.username
FROM food_establishments fe
RIGHT JOIN manager_establishments me ON fe.establishment_id = me.establishment_id
RIGHT JOIN managers m ON me.manager_id = m.manager_id
RIGHT JOIN users u ON m.manager_id = u.user_id;

-- 3. Orders and couriers
SELECT o.order_id, u.username AS courier, o.order_status
FROM orders o
RIGHT JOIN couriers c ON o.courier_id = c.courier_id
RIGHT JOIN users u ON c.courier_id = u.user_id;

-- 4. Menu items and restaurants
SELECT mi.name, fe.name AS restaurant
FROM menu_items mi
RIGHT JOIN restaurant_menu_items rmi ON mi.item_id = rmi.restaurant_item_id
RIGHT JOIN restaurants r ON rmi.restaurant_id = r.restaurant_id
RIGHT JOIN food_establishments fe ON r.restaurant_id = fe.establishment_id;

-- 5. Menu items and supermarkets
SELECT mi.name, si.stock_quantity, fe.name AS supermarket
FROM menu_items mi
RIGHT JOIN supermarket_items si ON mi.item_id = si.supermarket_item_id
RIGHT JOIN supermarkets s ON si.supermarket_id = s.supermarket_id
RIGHT JOIN food_establishments fe ON s.supermarket_id = fe.establishment_id;

-- 6. SUM (total paid per payment status):
SELECT p.payment_status, SUM(o.total_price) AS total_paid
FROM payments p
RIGHT JOIN orders o ON p.order_id = o.order_id
GROUP BY p.payment_status;

-- 7. Digital payments and customers
SELECT pd.payment_provider, u.username
FROM payments_digital pd
RIGHT JOIN customers c ON pd.customer_id = c.customer_id
RIGHT JOIN users u ON c.customer_id = u.user_id;

-- 8. Cash payments and couriers
SELECT pc.payment_id, pc.cash_received, u.username
FROM payments_cash pc
RIGHT JOIN couriers c ON pc.courier_id = c.courier_id
RIGHT JOIN users u ON c.courier_id = u.user_id;

-- 9. Orders and establishments
SELECT o.order_id, fe.name AS establishment, o.total_price
FROM orders o
RIGHT JOIN food_establishments fe ON o.establishment_id = fe.establishment_id;

-- 10. Orders and customers
SELECT o.order_id, u.username, o.total_price
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id
RIGHT JOIN users u ON c.customer_id = u.user_id;

-- -----------------------------------------------------
-- INNER JOIN 
-- -----------------------------------------------------

-- 1. Customers and their users
SELECT u.username, c.address
FROM users u
INNER JOIN customers c ON u.user_id = c.customer_id;

-- 2. Managers and their establishments
SELECT u.username, fe.name AS establishment
FROM managers m
INNER JOIN users u ON m.manager_id = u.user_id
INNER JOIN manager_establishments me ON m.manager_id = me.manager_id
INNER JOIN food_establishments fe ON me.establishment_id = fe.establishment_id;

-- 3. Couriers and orders
SELECT u.username AS courier, o.order_id, o.order_status
FROM couriers c
INNER JOIN users u ON c.courier_id = u.user_id
INNER JOIN orders o ON c.courier_id = o.courier_id;

-- 4. Restaurants and their menu items
SELECT fe.name AS restaurant, mi.name AS item
FROM restaurants r
INNER JOIN food_establishments fe ON r.restaurant_id = fe.establishment_id
INNER JOIN restaurant_menu_items rmi ON r.restaurant_id = rmi.restaurant_id
INNER JOIN menu_items mi ON rmi.restaurant_item_id = mi.item_id;

-- 5. Supermarkets and their items
SELECT fe.name AS supermarket, mi.name, si.stock_quantity
FROM supermarkets s
INNER JOIN food_establishments fe ON s.supermarket_id = fe.establishment_id
INNER JOIN supermarket_items si ON s.supermarket_id = si.supermarket_id
INNER JOIN menu_items mi ON si.supermarket_item_id = mi.item_id;

-- 6. Orders and customers
SELECT o.order_id, u.username, o.total_price
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN users u ON c.customer_id = u.user_id;

-- 7. Orders and couriers
SELECT o.order_id, u.username AS courier, o.order_status
FROM orders o
INNER JOIN couriers c ON o.courier_id = c.courier_id
INNER JOIN users u ON c.courier_id = u.user_id;

-- 8. Orders and payments
SELECT p.payment_status, AVG(o.total_price) AS avg_order_amount
FROM orders o
INNER JOIN payments p ON o.order_id = p.order_id
GROUP BY p.payment_status;

-- 9. Payments and digital providers
SELECT p.payment_id, p.amount, pd.payment_provider
FROM payments p
INNER JOIN payments_digital pd ON p.payment_id = pd.payment_id;

-- 10. Payments and cash receipts
SELECT p.payment_id, p.amount, pc.cash_received
FROM payments p
INNER JOIN payments_cash pc ON p.payment_id = pc.payment_id;

-- -----------------------------------------------------
-- Big Query ->   who ordered what,                      
--                from which establishment,            
--                with what payment method/provider,   
--                and order details.                   
-- -----------------------------------------------------

SELECT 
    o.order_id,
    u_c.username AS customer_name,
    u_co.username AS courier_name,
    fe.name AS establishment_name,
    mi.name AS item_name,
    oi.quantity,
    oi.price,
    o.total_price,
    p.payment_method,
    p.payment_status,
    pd.payment_provider,
    pc.cash_received,
    o.order_status,
    o.delivery_status,
    o.delivery_address,
    o.delivery_time
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN users u_c ON c.customer_id = u_c.user_id
LEFT JOIN couriers co ON o.courier_id = co.courier_id
LEFT JOIN users u_co ON co.courier_id = u_co.user_id
INNER JOIN food_establishments fe ON o.establishment_id = fe.establishment_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN menu_items mi ON oi.item_id = mi.item_id
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN payments_digital pd ON p.payment_id = pd.payment_id
LEFT JOIN payments_cash pc ON p.payment_id = pc.payment_id;

-- -----------------------------------------------------
-- GROUP BY
-- -----------------------------------------------------

-- 1. Total orders per customer
SELECT u.username AS customer, COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN users u ON c.customer_id = u.user_id
GROUP BY u.username;

-- 2. Average rating per establishment
SELECT fe.name, AVG(fe.rating) AS avg_rating
FROM food_establishments fe
GROUP BY fe.name;

-- 3. Total revenue per establishment
SELECT fe.name, SUM(o.total_price) AS total_revenue
FROM orders o
JOIN food_establishments fe ON o.establishment_id = fe.establishment_id
GROUP BY fe.name;

-- -----------------------------------------------------
-- HAVING
-- -----------------------------------------------------

-- 1. Customers with more than 2 orders
SELECT u.username, COUNT(o.order_id) AS order_count
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN users u ON c.customer_id = u.user_id
GROUP BY u.username
HAVING COUNT(o.order_id) > 2;

-- 2. Establishments with average rating above 4.5
SELECT fe.name, AVG(fe.rating) AS avg_rating
FROM food_establishments fe
GROUP BY fe.name
HAVING AVG(fe.rating) > 4.5;

-- 3. Couriers delivering more than 1 order
SELECT u.username AS courier, COUNT(o.order_id) AS delivered_orders
FROM orders o
JOIN couriers c ON o.courier_id = c.courier_id
JOIN users u ON c.courier_id = u.user_id
GROUP BY u.username
HAVING COUNT(o.order_id) > 1;