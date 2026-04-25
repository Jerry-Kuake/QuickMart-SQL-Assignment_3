 /* QuickMart Retail Database
   ========================== */

CREATE DATABASE QuickMart;


USE QuickMart;


/* CREATE TABLES */

--  Employees table
CREATE TABLE employees (
    employee_id   INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department    VARCHAR(50),
    salary        DECIMAL(10, 2),
    hire_date     DATE
);


-- Products table
CREATE TABLE products (
    product_id     INT PRIMARY KEY,
    product_name   VARCHAR(100) NOT NULL,
    category       VARCHAR(50),
    price          DECIMAL(10, 2),
    stock_quantity INT
);


-- Customers table
CREATE TABLE customers (
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city          VARCHAR(50),
    age           INT
);


-- Sales table (links products, customers and employees)
CREATE TABLE sales (
    sale_id     INT PRIMARY KEY,
    product_id  INT,
    customer_id INT,
    employee_id INT,
    quantity    INT,
    sale_date   DATE,
    FOREIGN KEY (product_id)  REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
    ); 
    

-- Insert into employees 
INSERT INTO employees (employee_id, employee_name, department, salary, hire_date) VALUES
(1,  'Kwame Mensah',     'Sales',      4500.00, '2020-03-15'),
(2,  'Ama Boateng',      'Marketing',  5200.00, '2019-07-22'),
(3,  'Kojo Asare',       'Sales',      4700.00, '2021-01-10'),
(4,  'Akosua Owusu',     'IT',         6800.00, '2018-11-05'),
(5,  'Yaw Darko',        'Finance',    7200.00, '2017-05-30'),
(6,  'Adwoa Nyarko',     'Sales',      4400.00, '2022-02-18'),
(7,  'Kwesi Appiah',     'HR',         5500.00, '2020-09-12'),
(8,  'Efua Ansah',       'IT',         7000.00, '2019-04-25'),
(9,  'Nana Osei',        'Marketing',  4900.00, '2021-08-03'),
(10, 'Abena Sarpong',    'Finance',    6500.00, '2018-12-19');


-- Insert into products (15 rows)
INSERT INTO products (product_id, product_name, category, price, stock_quantity) VALUES
(101, 'Laptop',           'Electronics',  4500.00, 25),
(102, 'Smartphone',       'Electronics',  2800.00, 60),
(103, 'Bluetooth Speaker','Electronics',   350.00, 80),
(104, 'Office Chair',     'Furniture',     950.00, 30),
(105, 'Dining Table',     'Furniture',    2200.00, 12),
(106, 'Bookshelf',        'Furniture',     680.00, 20),
(107, 'T-Shirt',          'Clothing',       80.00, 200),
(108, 'Jeans',            'Clothing',      150.00, 120),
(109, 'Sneakers',         'Clothing',      320.00, 75),
(110, 'Notebook',         'Stationery',     25.00, 500),
(111, 'Pen Set',          'Stationery',     45.00, 300),
(112, 'Backpack',         'Accessories',   220.00, 90),
(113, 'Wristwatch',       'Accessories',   480.00, 40),
(114, 'Rice (5kg)',       'Groceries',     120.00, 150),
(115, 'Cooking Oil (2L)', 'Groceries',      75.00, 180);


-- Insert into customers (12 rows)
INSERT INTO customers (customer_id, customer_name, city, age) VALUES
(201, 'Daniel Tetteh',     'Accra',     28),
(202, 'Linda Boateng',     'Kumasi',    34),
(203, 'Michael Owusu',     'Takoradi',  45),
(204, 'Patricia Asante',   'Accra',     22),
(205, 'Samuel Adjei',      'Tamale',    39),
(206, 'Grace Mensimah',    'Cape Coast',31),
(207, 'Joshua Quaye',      'Accra',     50),
(208, 'Esther Frimpong',   'Kumasi',    27),
(209, 'Frederick Bonsu',   'Ho',        41),
(210, 'Vivian Agyeman',    'Accra',     19),
(211, 'Richard Antwi',     'Sunyani',   36),
(212, 'Mercy Adomako',     'Koforidua', 24);


-- Insert into sales (20 rows)
INSERT INTO sales (sale_id, product_id, customer_id, employee_id, quantity, sale_date) VALUES
(301, 101, 201, 1, 1, '2024-01-15'),
(302, 107, 202, 3, 3, '2024-01-22'),
(303, 102, 203, 1, 2, '2024-02-05'),
(304, 110, 204, 6, 10, '2024-02-14'),
(305, 104, 205, 3, 1, '2024-02-28'),
(306, 113, 206, 6, 1, '2024-03-08'),
(307, 109, 207, 1, 2, '2024-03-15'),
(308, 114, 208, 3, 5, '2024-03-22'),
(309, 105, 209, 6, 1, '2024-04-01'),
(310, 108, 210, 1, 2, '2024-04-10'),
(311, 103, 211, 3, 1, '2024-04-18'),
(312, 112, 212, 6, 1, '2024-05-02'),
(313, 111, 201, 1, 4, '2024-05-15'),
(314, 115, 203, 3, 6, '2024-05-23'),
(315, 106, 204, 6, 1, '2024-06-04'),
(316, 102, 205, 1, 1, '2024-06-12'),
(317, 107, 206, 3, 5, '2024-06-25'),
(318, 101, 207, 6, 1, '2024-07-08'),
(319, 109, 208, 1, 1, '2024-07-19'),
(320, 114, 211, 3, 3, '2024-07-30');

