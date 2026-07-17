-- Query 1: Add a chair.
INSERT INTO products (name, price, can_be_returned) VALUES ('chair', 44.00, 'f');

-- Query 2: Add a stool.
INSERT INTO products (name, price, can_be_returned) VALUES ('stool', 25.99, 't');

-- Query 3: Add a table.
INSERT INTO products (name, price, can_be_returned) VALUES ('table', 124.00, 'f');

-- Query 4: Display all products.
SELECT * FROM products;

-- Query 5: Display all product names.
SELECT name FROM products;

-- Query 6: Display all product names and prices.
SELECT name, price FROM products;

-- Query 7: Add a new product.
INSERT INTO products (name, price, can_be_returned) VALUES ('lamp', 39.99, 't');

-- Query 8: Display returnable products.
SELECT * FROM products WHERE can_be_returned = 't';

-- Query 9: Display products costing less than $44.
SELECT * FROM products WHERE price < 44.00;

-- Query 10: Display products priced from $22.50 through $99.99.
SELECT * FROM products WHERE price BETWEEN 22.50 AND 99.99;

-- Query 11: Discount every product by $20.
UPDATE products SET price = price - 20.00;

-- Query 12: Delete products costing less than $25.
DELETE FROM products WHERE price < 25.00;

-- Query 13: Increase every remaining price by $20.
UPDATE products SET price = price + 20.00;

-- Query 14: Make every product returnable.
UPDATE products SET can_be_returned = 't';
