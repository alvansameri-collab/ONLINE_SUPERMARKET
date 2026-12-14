create schema Online_supermarkert

use Online_supermarkert ;

create table customers( 
customer_id int AUTO_INCREMENT primary key, 
first_name varchar(50) not null, 
LAST_NAME varchar(50) not null,
EMAIL varchar(50) not null, 
PHONE_NUMBER varchar(20), 
REGISTRATION_DATE DATE, 
COURNTY varchar(50)
)

create table orders ( 
order_id int auto_increment primary key,
ORDER_DATE DATE,
TOTAL_amount decimal(10, 2),
o_status varchar(20) DEFAULT 'pending',
customer_id int,
foreign key (customer_id) references customers(customer_ID)
)

SELECT
    suppliers_id,
    suppliers_name
FROM Suppliers;

CREATE TABLE Suppliers (
suppliers_id INT AUTO_INCREMENT PRIMARY KEY,
suppliers_name VARCHAR(100) NOT NULL,
contact_name VARCHAR(100),
phone VARCHAR(20),
country VARCHAR(50)
)

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    suppliers_id INT,
    FOREIGN KEY (suppliers_id) REFERENCES Suppliers(suppliers_id)
);


CREATE TABLE Order_Details (
order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT,
product_id INT,
quantity INT NOT NULL,
price_each DECIMAL(10,2) NOT NULL,
FOREIGN KEY (order_id)
REFERENCES Orders(order_id),
FOREIGN KEY (product_id)
REFERENCES Products(product_id)
)

USE online_supermarket;

SELECT order_id, customer_id, order_date
FROM Orders
ORDER BY order_id;

CREATE TABLE Transactions (
transaction_id INT AUTO_INCREMENT PRIMARY KEY,
transaction_date DATE NOT NULL, 
payment_method VARCHAR(50),
amount DECIMAL(10, 2) NOT NULL,
order_id INT,
FOREIGN KEY (order_id) REFERENCES Orders(order_id)
)

select *
from orders
order by TOTAL_AMOUNT desc 
limit 5


select *, YEAR(ORDER_DATE)
from orders
order by YEAR('2026-11-09')

select *, YEAR(ORDER_DATE)
from orders
where YEAR(ORDER_DATE) = YEAR(NOW()) - 1

select *
from orders
where MONTH(ORDER_DATE) = 2

select *,
CASE
when TOTAL_AMOUNT < 100 then 'LOW'
when TOTAL_AMOUNT < 1000 then 'MEDIUM'
when TOTAL_AMOUNT < 1000 then 'HIGH'
end as ORDER_VALUE
from ORDERS


create view customers_orders as 
select C.CUSTOMER_ID, C.FIRST_NAME, C.LAST_NAME, O.ORDER_ID, O.TOTAL_AMOUNT
from ORDERS O join CUSTOMERS C
on O.CUSTOMER_ID = C.CUSTOMER_ID;


update orders o
set TOTAL_AMOUNT = TOTAL_AMOUNT + 25.000
where ORDER_ID = 10;

SELECT product_id, product_name
FROM Products
ORDER BY product_id;

SELECT
    C.customer_id,
    C.first_name,
    C.last_name,
    O.order_id,
    O.order_date,
    O.total_amount,
    O.o_status
FROM Customers C
INNER JOIN Orders O
    ON C.customer_id = O.customer_id;

SELECT
    C.customer_id,
    C.first_name,
    C.last_name,
    O.order_id,
    O.total_amount
FROM Customers C
LEFT JOIN Orders O
    ON C.customer_id = O.customer_id;

SELECT
    C.customer_id,
    C.first_name,
    C.last_name,
    O.order_id,
    O.total_amount
FROM Customers C
RIGHT JOIN Orders O
    ON C.customer_id = O.customer_id;

SELECT
    P.product_id,
    P.product_name,
    P.category,
    P.price,
    S.suppliers_name
FROM Products P
INNER JOIN Suppliers S
    ON P.suppliers_id = S.suppliers_id;

SELECT
    O.order_id,
    O.order_date,
    P.product_name,
    OD.quantity,
    OD.price_each,
    OD.quantity * OD.price_each AS total_value
FROM Orders O
INNER JOIN Order_Details OD
    ON O.order_id = OD.order_id
INNER JOIN Products P
    ON OD.product_id = P.product_id;

SELECT
    C.customer_id,
    C.first_name,
    C.last_name,
    SUM(OD.quantity * OD.price_each) AS total_spent
FROM Customers C
INNER JOIN Orders O
    ON C.customer_id = O.customer_id
INNER JOIN Order_Details OD
    ON O.order_id = OD.order_id
GROUP BY
    C.customer_id,
    C.first_name,
    C.last_name;

SELECT
    S.suppliers_id,
    S.suppliers_name
FROM Suppliers S
LEFT JOIN Products P
    ON S.suppliers_id = P.suppliers_id
WHERE P.product_id IS NULL;

SELECT
    order_id,
    total_amount,
    CASE
        WHEN total_amount < 89 THEN 'LOW'
        WHEN total_amount < 100 THEN 'MEDIUM'
        ELSE 'HIGH'
    END AS order_value
FROM Orders;

CREATE PROCEDURE GetCustomerOrders(IN customerNumber INT)
BEGIN
    SELECT
        C.customer_id,
        C.first_name,
        C.last_name,
        O.order_id,
        O.order_date,
        O.total_amount,
        O.o_status
    FROM Customers C
    INNER JOIN Orders O
        ON C.customer_id = O.customer_id
    WHERE C.customer_id = customerNumber;
END

select o.order_id, o.order_date, p.product_name, od.quantity,
od.price_each, od.quantity * od.price_each as total_value
from orders o
join order_details od on o.order_id = od.order_id
join products p on p.product_id = od.product_id

select c.customer_id, c.first_name, c.last_name, sum(od.price_each * od.quantity)
from customers c
join orders o on c.customer_id = o.customer_id 
join order_details od on od.order_id = o.order_id
group by c.customer_id, c.first_name, c. last_name

select *
from suppliers s 
left join products p on p.suppliers_id = p.suppliers_id
where p.product_id is null

SELECT  o.*
FROM orders o
LEFT JOIN customers c ON O.CUSTOMER_ID = O.ORDER_ID
WHERE c.first_name like 'L%'

CREATE PROCEDURE GetCustomerById(IN CUS_ID INT)
BEGIN
    SELECT customer_id, first_name, last_name
    FROM customers
    WHERE customer_id = CUS_ID;
end;

SELECT C.CUSTOMER_ID, C.FIRST_NAME, C.LAST_NAME, O.ORDER_ID, O.TOTAL_AMOUNT, O.ORDER_DATE
FROM ORDERS O
JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
WHERE C.FIRST_NAME = 'YUKI';

call GetCustomerById(1)

CREATE PROCEDURE GetOrdersByCustomerName(IN CUS_NAME VARCHAR(50))
BEGIN
    SELECT C.CUSTOMER_ID, C.FIRST_NAME, C.LAST_NAME,
           O.ORDER_ID, O.TOTAL_AMOUNT, O.ORDER_DATE
    FROM ORDERS O
    JOIN CUSTOMERS C ON O.CUSTOMER_ID = C.CUSTOMER_ID
    WHERE C.FIRST_NAME = CUS_NAME;
end;

SELECT COUNT(*)
FROM Orders;

SELECT SUM(total_amount)
FROM Orders;

SELECT AVG(total_amount)
FROM Orders;

call GetOrdersByCustomerName('John')
call GetOrdersByCustomerName('YUKI')

update orders o
set TOTAL_AMOUNT = TOTAL_AMOUNT + 250.000
where ORDER_ID = 9;

commit;

INSERT INTO PRODUCTS (PRODUCT_NAME, CATEGORY, PRICE, STOCK, SUPPLIERS_ID) VALUES ('MILK', 'FOOD', 2, 100,1)

DELETE FROM Products
WHERE product_id = 8;

SELECT
    category,
    AVG(price) AS average_price
FROM Products
GROUP BY category;

SELECT
    category,
    AVG(price) AS average_price
FROM Products
GROUP BY category
HAVING AVG(price) > 100;

