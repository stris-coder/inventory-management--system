CREATE DATABASE inventory_db;
USE inventory_db ;
CREATE  TABLE Product( 
Product_id INT PRIMARY KEY, Product_name varchar(255),Product_quantity INT, Product_category varchar(255), Product_price Decimal(10, 2)); 

INSERT INTO Product( Product_id, Product_name, Product_quantity, Product_category, Product_price)
VALUES  (1, 'comb', 100, 'cosmetics', 30.00),
		(2, 'cream',509,' cosmetics', 90),
        (3, 'Applemobile', 1000, 'Electronics', 50000.00),
        (4, 'water', 3000, 'Essentials',30),
        (5, 'energy drink', 6000, 'Essentials',60),
		( 6, 'potato', 600, 'vegetable',60),
		(7 , 'Milk', 150, 'Dairy', 55),
        (8, 'Notebook', 250, 'Stationery', 45),
        (9, 'Pen', 500, 'Stationery', 10),
        (10, 'Headphones', 75, 'Electronics', 1200);
        
        
        
      


CREATE TABLE Sales( Product_id INT,
FOREIGN KEY (Product_id )REFERENCES Product(Product_id), Quantity_left INT, Quantity_sold INT, Product_category varchar(255) );

INSERT INTO Sales (Product_id, Quantity_left, Quantity_sold, Product_category)
VALUES 
(1, 45, 5, 'Electronics'),
(2, 30, 10, 'Electronics'),
(3, 20, 15, 'Stationery'),
(4, 50, 25, 'Grocery'),
(5, 60, 20, 'Clothing'),
(6, 35, 5, 'Footwear'),
(7, 40, 10, 'Electronics'),
(8, 25, 15, 'Books'),
(9, 70, 30, 'Grocery'),
(10, 15, 5, 'Accessories');

SELECT * FROM Sales;

SELECT * FROM Product;










