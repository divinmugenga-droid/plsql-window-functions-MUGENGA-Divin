-- Customers table: stores all customer information
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY, -- unique customer ID
    name VARCHAR(100) NOT NULL,                -- customer name
    region VARCHAR(100) NOT NULL               -- region for segmentation
);

-- Products table: stores product information
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY, -- unique product ID
    name VARCHAR(100) NOT NULL,                -- product name
    category VARCHAR(100) NOT NULL             -- product category for segmentation
);

-- Transactions table: stores all sales transactions
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY, -- unique transaction ID
    customer_id INT NOT NULL,                      -- foreign key to customer
    product_id INT NOT NULL,                       -- foreign key to product
    sale_date DATE NOT NULL,                       -- date of transaction
    amount INT NOT NULL,                           -- amount of sale
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
