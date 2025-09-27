-- Insert sample customers with their respective regions
INSERT INTO customers (name, region) VALUES
('John Doe', 'Kigali'),           -- Customer 1
('Jane Smith', 'Kigali'),         -- Customer 2
('Alice Uwase', 'Musanze'),       -- Customer 3
('Eric Nshimiyimana', 'Huye'),    -- Customer 4
('Grace Umutoni', 'Rubavu'),      -- Customer 5
('David Mugabo', 'Kigali'),       -- Customer 6
('Claudine Imanishimwe', 'Musanze'), -- Customer 7
('Paul Rukundo', 'Huye'),         -- Customer 8
('Sarah Uwimana', 'Rubavu'),      -- Customer 9
('Brian Habimana', 'Kigali');     -- Customer 10

-- Insert sample products with their categories
INSERT INTO products (name, category) VALUES
('Coffee Beans', 'Beverages'),   -- Product 1
('Milk', 'Dairy'),               -- Product 2
('Rice 5kg', 'Grains'),          -- Product 3
('Cooking Oil 1L', 'Oils'),      -- Product 4
('Bread', 'Bakery'),             -- Product 5
('Sugar 1kg', 'Grains'),         -- Product 6
('Tea Leaves', 'Beverages'),     -- Product 7
('Soap Bar', 'Household'),       -- Product 8
('Biscuits', 'Snacks'),          -- Product 9
('Juice 1L', 'Beverages');       -- Product 10

-- Insert sample sales transactions for Jan to May 2024
INSERT INTO transactions (customer_id, product_id, sale_date, quantity, amount) VALUES
(1, 1, '2024-01-15', 2, 50000),   -- John buys Coffee Beans
(2, 2, '2024-01-20', 5, 25000),   -- Jane buys Milk
(3, 3, '2024-02-05', 1, 12000),   -- Alice buys Rice
(4, 4, '2024-02-10', 3, 18000),   -- Eric buys Oil
(5, 5, '2024-02-15', 4, 16000),   -- Grace buys Bread
(6, 6, '2024-03-01', 2, 8000),    -- David buys Sugar
(7, 7, '2024-03-05', 1, 6000),    -- Claudine buys Tea
(8, 8, '2024-03-10', 6, 24000),   -- Paul buys Soap
(9, 9, '2024-03-15', 10, 20000),  -- Sarah buys Biscuits
(10, 10, '2024-03-20', 5, 25000), -- Brian buys Juice
(1, 2, '2024-04-02', 3, 15000),   -- John buys Milk
(2, 3, '2024-04-07', 2, 24000),   -- Jane buys Rice
(3, 4, '2024-04-15', 1, 6000),    -- Alice buys Oil
(4, 5, '2024-04-20', 7, 28000),   -- Eric buys Bread
(5, 6, '2024-04-25', 4, 16000),   -- Grace buys Sugar
(6, 7, '2024-05-01', 2, 12000),   -- David buys Tea
(7, 8, '2024-05-08', 3, 12000),   -- Claudine buys Soap
(8, 9, '2024-05-12', 8, 16000),   -- Paul buys Biscuits
(9, 10, '2024-05-18', 6, 30000),  -- Sarah buys Juice
(10, 1, '2024-05-25', 4, 100000); -- Brian buys Coffee


-- June 2024 transactions
INSERT INTO transactions (customer_id, product_id, sale_date, quantity, amount) VALUES
(1, 3, '2024-06-03', 2, 24000),   -- John buys Rice
(2, 4, '2024-06-07', 1, 6000),    -- Jane buys Oil
(3, 5, '2024-06-12', 5, 20000),   -- Alice buys Bread
(4, 6, '2024-06-18', 3, 12000),   -- Eric buys Sugar
(5, 7, '2024-06-22', 2, 12000),   -- Grace buys Tea
(6, 8, '2024-06-28', 4, 16000);   -- David buys Soap


-- July 2024 transactions
INSERT INTO transactions (customer_id, product_id, sale_date, quantity, amount) VALUES
(7, 9, '2024-07-02', 6, 12000),   -- Claudine buys Biscuits
(8, 10, '2024-07-08', 3, 15000),  -- Paul buys Juice
(9, 1, '2024-07-15', 2, 50000),   -- Sarah buys Coffee
(10, 2, '2024-07-20', 7, 35000),  -- Brian buys Milk
(1, 4, '2024-07-25', 1, 6000),    -- John buys Oil
(2, 5, '2024-07-29', 4, 16000);   -- Jane buys Bread

-- August 2024 transactions
INSERT INTO transactions (customer_id, product_id, sale_date, quantity, amount) VALUES
(3, 6, '2024-08-03', 5, 20000),   -- Alice buys Sugar
(4, 7, '2024-08-09', 2, 12000),   -- Eric buys Tea
(5, 8, '2024-08-14', 6, 24000),   -- Grace buys Soap
(6, 9, '2024-08-20', 10, 20000),  -- David buys Biscuits
(7, 10, '2024-08-24', 5, 25000),  -- Claudine buys Juice
(8, 1, '2024-08-30', 3, 75000);   -- Paul buys Coffee

-- September 2024 transactions
INSERT INTO transactions (customer_id, product_id, sale_date, quantity, amount) VALUES
(9, 2, '2024-09-04', 8, 40000),   -- Sarah buys Milk
(10, 3, '2024-09-10', 2, 24000),  -- Brian buys Rice
(1, 4, '2024-09-15', 4, 24000),   -- John buys Oil
(2, 5, '2024-09-20', 6, 24000),   -- Jane buys Bread
(3, 6, '2024-09-25', 2, 8000),    -- Alice buys Sugar
(4, 7, '2024-09-28', 3, 18000);   -- Eric buys Tea

