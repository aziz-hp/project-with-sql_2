--Car Dealership Management System Using SQL

create database cars_
use cars_
go

--1.step create statement.

-- Create Cars table
CREATE TABLE Cars (
    car_id INT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    year INT,
    price DECIMAL(10,2),
    available INT DEFAULT 1
);

-- Create Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    city VARCHAR(50)
);

-- Create Employees table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(50)
);

-- Create Sales table (must be last because of foreign keys)
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    car_id INT,
    customer_id INT,
    employee_id INT,
    sale_date DATE,
    FOREIGN KEY (car_id) REFERENCES Cars(car_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

--2.step insert values.

INSERT INTO Cars (car_id, brand, model, year, price, available) VALUES
(1, 'Toyota', 'Camry', 2020, 25000, 1),
(2, 'BMW', 'X5', 2022, 60000, 1),
(3, 'Mercedes', 'C-Class', 2021, 55000, 1),
(4, 'Hyundai', 'Elantra', 2019, 18000, 1),
(5, 'Kia', 'Sportage', 2020, 22000, 1),
(6, 'Chevrolet', 'Malibu', 2018, 17000, 1),
(7, 'Honda', 'Civic', 2021, 23000, 1),
(8, 'Ford', 'Focus', 2019, 20000, 1),
(9, 'Nissan', 'Altima', 2020, 24000, 1),
(10, 'Audi', 'A4', 2022, 45000, 1);

INSERT INTO Customers (customer_id, name, phone, city) VALUES
(1, 'Ali Karimov', '998901111111', 'Tashkent'),
(2, 'Vali Hasanov', '998902222222', 'Samarkand'),
(3, 'John Smith', '998903333333', 'Bukhara'),
(4, 'Anna Lee', '998904444444', 'Tashkent'),
(5, 'David Kim', '998905555555', 'Namangan'),
(6, 'Sara Ali', '998906666666', 'Andijan'),
(7, 'Michael Brown', '998907777777', 'Fergana'),
(8, 'Emma Wilson', '998908888888', 'Khiva'),
(9, 'Chris Evans', '998909999999', 'Tashkent'),
(10, 'Olivia Davis', '998900000000', 'Samarkand');

INSERT INTO Employees (employee_id, name, position) VALUES
(1, 'Akmal Rakhimov', 'Sales Manager'),
(2, 'Dilshod Umarov', 'Salesperson'),
(3, 'Jasmina Aliyeva', 'Salesperson'),
(4, 'Bekzod Karimov', 'Salesperson'),
(5, 'Aziza Tursunova', 'Manager');

INSERT INTO Sales (sale_id, car_id, customer_id, employee_id, sale_date) VALUES
(1, 1, 2, 1, '2024-01-10'),
(2, 3, 1, 2, '2024-02-15'),
(3, 5, 4, 3, '2024-03-12'),
(4, 2, 6, 1, '2024-04-01'),
(5, 7, 3, 4, '2024-05-20'),
(6, 4, 5, 2, '2024-06-18'),
(7, 6, 7, 3, '2024-07-22'),
(8, 8, 8, 4, '2024-08-30'),
(9, 9, 9, 5, '2024-09-05'),
(10, 10, 10, 1, '2024-10-10');

--3.step analytical queries.

--1Q: Function: Get Total Sales by Employee.

CREATE FUNCTION dbo.get_employee_sales (@emp_id INT)
RETURNS INT
AS
BEGIN
    DECLARE @total INT;

    SELECT @total = COUNT(*)
    FROM Sales
    WHERE employee_id = @emp_id;

    RETURN @total;
END;
GO

--2Q: Total Revenue.

CREATE FUNCTION dbo.get_total_revenue()
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @total DECIMAL(10,2);

    SELECT @total = SUM(c.price)
    FROM Sales s
    JOIN Cars c ON s.car_id = c.car_id;

    RETURN ISNULL(@total, 0);
END;
GO

--3Q: Check if Car is Available.

CREATE FUNCTION dbo.is_car_available (@c_id INT)
RETURNS VARCHAR(20)
AS
BEGIN
    DECLARE @status VARCHAR(20);

    SELECT @status =
        CASE
            WHEN available = 1 THEN 'Available'
            ELSE 'Sold'
        END
    FROM Cars
    WHERE car_id = @c_id;

    RETURN @status;
END;
GO

--4Q: Advanced Query (Window Function – very impressive).

SELECT 
    c.brand,
    c.model,
    c.price,
    RANK() OVER (ORDER BY c.price DESC) AS price_rank
FROM Cars c;

--5Q: View (clean and professional).

CREATE VIEW dbo.sales_details
AS
SELECT 
    c.brand,
    c.model,
    cust.name AS customer,
    e.name AS employee,
    s.sale_date
FROM Sales s
JOIN Cars c ON s.car_id = c.car_id
JOIN Customers cust ON s.customer_id = cust.customer_id
JOIN Employees e ON s.employee_id = e.employee_id;
GO