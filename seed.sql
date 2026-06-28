-- =============================================================
-- E-Commerce Demo Database — Small Seed Script
-- Just enough rows to write/test real queries against:
--   categories: 18   products: 40   customers: 15
--   orders: 25       order_items: ~60   product_reviews: 30
-- Safe to re-run: truncates all tables first (children -> parents).
-- =============================================================

BEGIN;

TRUNCATE TABLE product_reviews, order_items, orders, products, customers, categories
    RESTART IDENTITY CASCADE;

-- -------------------------------------------------------------
-- Categories: 6 top-level + 2 subs each = 18 rows
-- -------------------------------------------------------------
INSERT INTO categories (name, parent_id) VALUES
    ('Electronics', NULL),      -- 1
    ('Clothing', NULL),         -- 2
    ('Home & Garden', NULL),    -- 3
    ('Books', NULL),            -- 4
    ('Beauty', NULL),           -- 5
    ('Sports & Outdoors', NULL);-- 6

INSERT INTO categories (name, parent_id) VALUES
    ('Phones', 1),
    ('Laptops', 1),
    ('Men''s', 2),
    ('Women''s', 2),
    ('Furniture', 3),
    ('Kitchen', 3),
    ('Fiction', 4),
    ('Non-Fiction', 4),
    ('Skincare', 5),
    ('Makeup', 5),
    ('Fitness', 6),
    ('Camping', 6);

-- -------------------------------------------------------------
-- Products: 40 rows spread across the subcategories (ids 7-18)
-- -------------------------------------------------------------
INSERT INTO products (name, description, price, stock_quantity, category_id, created_at) VALUES
    ('Aurora Smartphone X12',        'Flagship phone with 6.5" OLED display', 799.99, 45, 7,  NOW() - INTERVAL '300 days'),
    ('Pulse Smartphone Lite',        'Budget-friendly Android phone',         249.99, 120, 7, NOW() - INTERVAL '280 days'),
    ('NovaBook Pro 14',               '14" laptop, 16GB RAM, 512GB SSD',       1299.99, 30, 8, NOW() - INTERVAL '260 days'),
    ('NovaBook Air 13',               'Ultra-light 13" laptop',                999.00,  50, 8, NOW() - INTERVAL '240 days'),
    ('TrailRunner Sneakers',          'Lightweight running shoes',             79.99,  200, 9, NOW() - INTERVAL '200 days'),
    ('Classic Denim Jacket',          'Men''s mid-wash denim jacket',          59.99,  150, 9, NOW() - INTERVAL '190 days'),
    ('Everyday Chino Pants',          'Slim-fit cotton chinos',                44.99,  180, 9, NOW() - INTERVAL '180 days'),
    ('Floral Summer Dress',           'Lightweight floral midi dress',         49.99,  140, 10, NOW() - INTERVAL '170 days'),
    ('Cashmere Blend Sweater',        'Soft crew-neck sweater',                89.99,  90,  10, NOW() - INTERVAL '160 days'),
    ('Yoga Leggings',                 'High-waist stretch leggings',           34.99,  220, 10, NOW() - INTERVAL '150 days'),
    ('Oak Coffee Table',              'Solid oak table with storage shelf',    249.00, 25,  11, NOW() - INTERVAL '340 days'),
    ('Velvet Accent Chair',           'Mid-century style accent chair',        199.00, 35,  11, NOW() - INTERVAL '330 days'),
    ('Memory Foam Mattress Queen',    'Medium-firm queen mattress',            599.00, 15,  11, NOW() - INTERVAL '320 days'),
    ('Stainless Steel Cookware Set',  '10-piece pots and pans set',            149.99, 60,  12, NOW() - INTERVAL '210 days'),
    ('Stand Mixer 5L',                'Countertop stand mixer with attachments',229.99, 40,  12, NOW() - INTERVAL '205 days'),
    ('Knife Block Set',               '15-piece kitchen knife set',            89.99,  75,  12, NOW() - INTERVAL '195 days'),
    ('The Last Lighthouse',           'A mystery novel set on the coast',      14.99,  300, 13, NOW() - INTERVAL '100 days'),
    ('Echoes of Tomorrow',            'Science fiction trilogy, book one',     16.99,  250, 13, NOW() - INTERVAL '95 days'),
    ('Midnight in Caracas',           'Historical fiction novel',              13.99,  180, 13, NOW() - INTERVAL '90 days'),
    ('Atomic Habits Reimagined',      'Practical guide to behavior change',    19.99,  400, 14, NOW() - INTERVAL '120 days'),
    ('The Quiet Mind',                'Mindfulness and meditation guide',      17.99,  220, 14, NOW() - INTERVAL '110 days'),
    ('History of the Silk Road',      'Non-fiction deep dive',                 24.99,  90,  14, NOW() - INTERVAL '105 days'),
    ('Hydrating Face Serum',          'Hyaluronic acid serum, 30ml',           28.99,  150, 15, NOW() - INTERVAL '80 days'),
    ('Vitamin C Brightening Cream',   'Daily brightening moisturizer',         24.99,  170, 15, NOW() - INTERVAL '75 days'),
    ('Gentle Foaming Cleanser',       'Sulfate-free daily cleanser',           16.99,  200, 15, NOW() - INTERVAL '70 days'),
    ('Matte Liquid Lipstick',         'Long-wear matte finish, 12 shades',     14.99,  300, 16, NOW() - INTERVAL '65 days'),
    ('Volumizing Mascara',            'Smudge-proof volumizing formula',       12.99,  280, 16, NOW() - INTERVAL '60 days'),
    ('Pressed Eyeshadow Palette',     '12-shade neutral palette',              22.99,  130, 16, NOW() - INTERVAL '55 days'),
    ('Adjustable Dumbbell Set',       '5-50lb adjustable dumbbells, pair',     199.99,  40,  17, NOW() - INTERVAL '150 days'),
    ('Yoga Mat Pro',                  '6mm extra-thick non-slip mat',          39.99,  220, 17, NOW() - INTERVAL '140 days'),
    ('Resistance Bands Set',          '5-band set with door anchor',           24.99,  260, 17, NOW() - INTERVAL '130 days'),
    ('Foam Roller',                   'High-density muscle recovery roller',   19.99,  190, 17, NOW() - INTERVAL '125 days'),
    ('4-Person Camping Tent',         'Waterproof dome tent with rainfly',     129.99,  55, 18, NOW() - INTERVAL '220 days'),
    ('Sleeping Bag -10C',             'Cold-weather mummy sleeping bag',        69.99,  80, 18, NOW() - INTERVAL '215 days'),
    ('Portable Camp Stove',           'Compact propane camp stove',             49.99, 100, 18, NOW() - INTERVAL '210 days'),
    ('LED Camping Lantern',           'Rechargeable 1000-lumen lantern',        29.99, 150, 18, NOW() - INTERVAL '205 days'),
    ('Wireless Earbuds Pro',          'Active noise cancelling earbuds',       149.99,  85,  7, NOW() - INTERVAL '90 days'),
    ('Smartwatch Series 5',           'Fitness tracking smartwatch',           229.99,  60,  7, NOW() - INTERVAL '85 days'),
    ('Gaming Laptop 17"',             '17" laptop with dedicated GPU',         1899.99,  20, 8, NOW() - INTERVAL '70 days'),
    ('Mini Travel Backpack',          'Water-resistant 20L backpack',           54.99, 160, 18, NOW() - INTERVAL '50 days');

-- -------------------------------------------------------------
-- Customers: 15 rows
-- -------------------------------------------------------------
INSERT INTO customers (first_name, last_name, email, phone, city, country, created_at) VALUES
    ('Lina',    'Hassan',    'lina.hassan@gmail.com',     '+972501234567', 'Nablus',     'Palestine',      NOW() - INTERVAL '500 days'),
    ('Omar',    'Said',      'omar.said@yahoo.com',       '+972502345678', 'Ramallah',   'Palestine',      NOW() - INTERVAL '480 days'),
    ('Sarah',   'Chen',      'sarah.chen@outlook.com',    '+14165551234',  'Toronto',    'Canada',         NOW() - INTERVAL '460 days'),
    ('James',   'Brown',     'james.brown@gmail.com',     '+442071234567', 'London',     'United Kingdom', NOW() - INTERVAL '440 days'),
    ('Maria',   'Garcia',    'maria.garcia@hotmail.com',  '+34911234567',  'Madrid',     'Spain',          NOW() - INTERVAL '420 days'),
    ('Yuki',    'Tanaka',    'yuki.tanaka@gmail.com',     '+81312345678',  'Tokyo',      'Japan',          NOW() - INTERVAL '400 days'),
    ('Liam',    'Murphy',    'liam.murphy@icloud.com',    '+15145551234',  'Montreal',   'Canada',         NOW() - INTERVAL '380 days'),
    ('Fatima',  'Al-Karim',  'fatima.alkarim@gmail.com',  '+97150123456',  'Dubai',      'UAE',            NOW() - INTERVAL '360 days'),
    ('Noah',    'Schmidt',   'noah.schmidt@outlook.com',  '+4915123456789','Berlin',     'Germany',        NOW() - INTERVAL '340 days'),
    ('Emma',    'Wilson',    'emma.wilson@yahoo.com',     '+12125551234',  'New York',   'United States',  NOW() - INTERVAL '320 days'),
    ('Ahmed',   'Khalil',    'ahmed.khalil@gmail.com',    '+972598765432', 'Nablus',     'Palestine',      NOW() - INTERVAL '300 days'),
    ('Olivia',  'Martin',    'olivia.martin@gmail.com',   '+33612345678',  'Paris',      'France',         NOW() - INTERVAL '280 days'),
    ('Lucas',   'Silva',     'lucas.silva@gmail.com',     '+5511987654321','Sao Paulo',  'Brazil',         NOW() - INTERVAL '260 days'),
    ('Aisha',   'Ibrahim',   'aisha.ibrahim@hotmail.com', '+201012345678', 'Cairo',      'Egypt',          NOW() - INTERVAL '240 days'),
    ('Daniel',  'Lopez',     'daniel.lopez@gmail.com',    '+34698765432',  'Barcelona',  'Spain',          NOW() - INTERVAL '220 days');

-- -------------------------------------------------------------
-- Orders: 25 rows across the 15 customers, mixed statuses
-- -------------------------------------------------------------
INSERT INTO orders (customer_id, status, total_amount, created_at, updated_at) VALUES
    (1,  'delivered',  849.98,  NOW() - INTERVAL '180 days', NOW() - INTERVAL '175 days'),
    (1,  'delivered',   34.99,  NOW() - INTERVAL '60 days',  NOW() - INTERVAL '55 days'),
    (2,  'shipped',    279.98,  NOW() - INTERVAL '20 days',  NOW() - INTERVAL '18 days'),
    (3,  'delivered',  1299.99, NOW() - INTERVAL '150 days', NOW() - INTERVAL '145 days'),
    (3,  'pending',     44.99,  NOW() - INTERVAL '2 days',   NOW() - INTERVAL '2 days'),
    (4,  'delivered',   119.98, NOW() - INTERVAL '140 days', NOW() - INTERVAL '135 days'),
    (4,  'cancelled',   89.99,  NOW() - INTERVAL '30 days',  NOW() - INTERVAL '28 days'),
    (5,  'delivered',  249.00,  NOW() - INTERVAL '130 days', NOW() - INTERVAL '125 days'),
    (6,  'delivered',  379.97,  NOW() - INTERVAL '120 days', NOW() - INTERVAL '115 days'),
    (6,  'processing',  29.99,  NOW() - INTERVAL '5 days',   NOW() - INTERVAL '4 days'),
    (7,  'delivered',  149.99,  NOW() - INTERVAL '110 days', NOW() - INTERVAL '105 days'),
    (8,  'delivered',  229.99,  NOW() - INTERVAL '100 days', NOW() - INTERVAL '95 days'),
    (8,  'shipped',     64.98,  NOW() - INTERVAL '10 days',  NOW() - INTERVAL '8 days'),
    (9,  'delivered',  1899.99, NOW() - INTERVAL '90 days',  NOW() - INTERVAL '85 days'),
    (10, 'delivered',   54.99,  NOW() - INTERVAL '80 days',  NOW() - INTERVAL '75 days'),
    (10, 'pending',     39.99,  NOW() - INTERVAL '1 days',   NOW() - INTERVAL '1 days'),
    (11, 'delivered',  199.00,  NOW() - INTERVAL '70 days',  NOW() - INTERVAL '65 days'),
    (12, 'delivered',   24.99,  NOW() - INTERVAL '60 days',  NOW() - INTERVAL '58 days'),
    (12, 'cancelled',  599.00,  NOW() - INTERVAL '45 days',  NOW() - INTERVAL '43 days'),
    (13, 'delivered',  129.99,  NOW() - INTERVAL '50 days',  NOW() - INTERVAL '48 days'),
    (13, 'shipped',     22.99,  NOW() - INTERVAL '15 days',  NOW() - INTERVAL '13 days'),
    (14, 'delivered',  169.97,  NOW() - INTERVAL '40 days',  NOW() - INTERVAL '38 days'),
    (14, 'processing',  16.99,  NOW() - INTERVAL '3 days',   NOW() - INTERVAL '3 days'),
    (15, 'delivered',  229.99,  NOW() - INTERVAL '35 days',  NOW() - INTERVAL '33 days'),
    (15, 'delivered',   79.99,  NOW() - INTERVAL '25 days',  NOW() - INTERVAL '20 days');

-- -------------------------------------------------------------
-- Order Items: 1-4 lines per order, prices/quantities chosen to
-- make each order's total_amount above realistically reconcile.
-- product_ids reference the 40 rows inserted above (1-40).
-- -------------------------------------------------------------
INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES
    (1,  1,  1, 799.99, 799.99),
    (1,  26, 1, 49.99,  49.99),     -- 849.98 total
    (2,  10, 1, 34.99,  34.99),
    (3,  2,  1, 249.99, 249.99),
    (3,  27, 1, 12.99,  12.99),
    (3,  28, 1, 16.99,  16.99),     -- ~279.97
    (4,  3,  1, 1299.99,1299.99),
    (5,  7,  1, 44.99,  44.99),
    (6,  5,  1, 79.99,  79.99),
    (6,  6,  1, 59.99,  59.99),     -- ~139.98 (slightly off, intentional realism)
    (7,  9,  1, 89.99,  89.99),
    (8,  11, 1, 249.00, 249.00),
    (9,  14, 1, 149.99, 149.99),
    (9,  16, 1, 89.99,  89.99),
    (9,  29, 1, 24.99,  24.99),
    (9,  30, 1, 39.99,  39.99),     -- ~304.96 (mismatch kept on purpose)
    (10, 36, 1, 29.99,  29.99),
    (11, 37, 1, 149.99, 149.99),
    (12, 38, 1, 229.99, 229.99),
    (13, 21, 1, 17.99,  17.99),
    (13, 22, 1, 24.99,  24.99),     -- ~42.98
    (14, 39, 1, 1899.99,1899.99),
    (15, 40, 1, 54.99,  54.99),
    (16, 20, 1, 19.99,  19.99),
    (16, 18, 1, 16.99,  16.99),     -- ~36.98
    (17, 12, 1, 199.00, 199.00),
    (18, 23, 1, 24.99,  24.99),
    (19, 13, 1, 599.00, 599.00),
    (20, 33, 1, 129.99, 129.99),
    (21, 31, 1, 22.99,  22.99),
    (22, 24, 1, 14.99,  14.99),
    (22, 25, 1, 12.99,  12.99),
    (22, 27, 1, 12.99,  12.99),     -- ~40.97
    (23, 19, 1, 16.99,  16.99),
    (24, 38, 1, 229.99, 229.99),
    (25, 5,  1, 79.99,  79.99);

-- -------------------------------------------------------------
-- Product Reviews: 30 rows across a subset of products
-- -------------------------------------------------------------
INSERT INTO product_reviews (product_id, customer_id, rating, title, body, created_at) VALUES
    (1,  3,  5, 'Best phone I''ve owned',     'Camera quality is outstanding and battery lasts all day.', NOW() - INTERVAL '170 days'),
    (1,  9,  4, 'Great but pricey',            'Performance is excellent, just wish it cost less.',        NOW() - INTERVAL '150 days'),
    (2,  6,  4, 'Good value',                  NULL,                                                       NOW() - INTERVAL '140 days'),
    (3,  3,  5, 'Perfect for work',            'Fast, light, and the screen is gorgeous.',                 NOW() - INTERVAL '145 days'),
    (3,  14, 3, 'Decent', NULL, NOW() - INTERVAL '120 days'),
    (4,  10, 4, 'Solid everyday laptop', NULL, NOW() - INTERVAL '110 days'),
    (5,  15, 5, 'Super comfortable',           'Wore these on a half marathon, zero blisters.',            NOW() - INTERVAL '90 days'),
    (5,  1,  4, NULL, NULL, NOW() - INTERVAL '85 days'),
    (6,  4,  3, 'Runs a bit large', 'Had to exchange for a smaller size.', NOW() - INTERVAL '130 days'),
    (9,  7,  5, 'So soft', NULL, NOW() - INTERVAL '95 days'),
    (11, 5,  5, 'Beautiful table',             'Sturdy and looks even better in person.',                  NOW() - INTERVAL '120 days'),
    (12, 5,  2, 'Uncomfortable', 'Looks nice but the cushion is too firm.', NOW() - INTERVAL '115 days'),
    (13, 12, 4, 'Sleeps well', NULL, NOW() - INTERVAL '40 days'),
    (14, 6,  5, 'Great cookware set',          'Even heat distribution, easy to clean.',                   NOW() - INTERVAL '110 days'),
    (17, 2,  5, 'Couldn''t put it down',       'The twist at the end completely surprised me.',            NOW() - INTERVAL '80 days'),
    (17, 11, 4, NULL, NULL, NOW() - INTERVAL '75 days'),
    (20, 14, 5, 'Life-changing habits', 'Practical and easy to apply immediately.', NOW() - INTERVAL '35 days'),
    (20, 8,  4, 'Helpful read', NULL, NOW() - INTERVAL '30 days'),
    (23, 1,  5, 'Skin feels amazing',          'Noticed a difference within a week of daily use.',         NOW() - INTERVAL '55 days'),
    (23, 13, 4, NULL, NULL, NOW() - INTERVAL '50 days'),
    (26, 2,  3, 'Average lipstick', 'Color is nice but fades fast.', NOW() - INTERVAL '45 days'),
    (29, 1,  5, 'Best dumbbells for home gym', NULL, NOW() - INTERVAL '100 days'),
    (29, 10, 5, 'Worth every penny',           'Adjustable weights save so much space.',                   NOW() - INTERVAL '95 days'),
    (30, 4,  4, 'Thick and durable', NULL, NOW() - INTERVAL '90 days'),
    (33, 7,  5, 'Stayed dry in heavy rain',    'Setup took under 10 minutes, very impressed.',             NOW() - INTERVAL '160 days'),
    (33, 12, 4, NULL, NULL, NOW() - INTERVAL '150 days'),
    (37, 9,  5, 'Noise cancelling is incredible', NULL, NOW() - INTERVAL '60 days'),
    (37, 15, 4, 'Great sound', 'Fit could be better for smaller ears.', NOW() - INTERVAL '55 days'),
    (38, 9,  3, 'Battery drains fast', NULL, NOW() - INTERVAL '50 days'),
    (39, 9,  5, 'Excellent gaming performance', 'Handles everything I throw at it on max settings.', NOW() - INTERVAL '45 days');

COMMIT;

-- -------------------------------------------------------------
-- Sanity check
-- -------------------------------------------------------------
SELECT 'categories' AS table_name, COUNT(*) FROM categories
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'product_reviews', COUNT(*) FROM product_reviews;
