-- Task 1

CREATE SCHEMA LibraryManagement;

USE LibraryManagement;

CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(255)
);

CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    genre_name VARCHAR(255)
);

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id)
        REFERENCES authors (author_id),
    FOREIGN KEY (genre_id)
        REFERENCES genres (genre_id)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(255),
    emai VARCHAR(255)
);

CREATE TABLE borrowed_books (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    user_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id)
        REFERENCES books (book_id),
    FOREIGN KEY (user_id)
        REFERENCES users (user_id)
);


-- Task 2

INSERT INTO authors (author_name)
VALUES ('Oleksandr'), ('Tetyana');

INSERT INTO genres (genre_name)
VALUES ('Fiction'), ('Non-Fiction');

INSERT INTO books (title, publication_year, author_id, genre_id)
VALUES ('Book 1', '2009', 1, 1), ('Books 2', '1986', 2, 2);

INSERT INTO users (user_name, email)
VALUES ('Shamoiev', 'shamoiev@dom.com'), ('Borovyiy', 'borovyiy@dom.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date)
VALUES (1, 1, '2025-05-05', '2025-09-09'), (2, 2, '2025-06-06', '2025-10-10');

-- Task 3

USE neo_db;

SELECT
    o.id AS order_id,
    o.date,
    c.name AS customer_name,
    e.last_name AS employee_last_name,
    sh.name AS shipper_name,
    p.name AS product_name,
    s.name AS supplier_name,
    ct.name,
    p.price,
    od.quantity,
    p.unit
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id;

-- Task 4
-- Task 4.1

SELECT
    COUNT(*)
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id;

-- 4.2

SELECT
    COUNT(*)
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        LEFT JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        RIGHT JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        LEFT JOIN
    categories ct ON p.category_id = ct.id;

-- Кількість рядків лишається однаковою - 518. Це говорить про те, шо дані консистентні. Всі зовнішні ключі заповнені і існують.

-- 4.3

SELECT
    o.id AS order_id,
    o.date,
    c.name AS customer_name,
    e.last_name AS employee_last_name,
    sh.name AS shipper_name,
    p.name AS product_name,
    s.name AS supplier_name,
    ct.name,
    p.price,
    od.quantity,
    p.unit
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id
WHERE
    e.employee_id > 3
        AND e.employee_id <= 10;

-- 4.4

SELECT
    ct.name, COUNT(*), AVG(od.quantity) AS average_item_quantity
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id
GROUP BY ct.name;

-- 4.5

SELECT
    ct.name, COUNT(*), AVG(od.quantity) AS average_item_quantity
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id
GROUP BY ct.name
HAVING AVG(od.quantity) > 21;

-- 4.6

SELECT
    ct.name, COUNT(*), AVG(od.quantity) AS average_item_quantity
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id
GROUP BY ct.name
HAVING AVG(od.quantity) > 21
ORDER BY COUNT(*);

-- 4.7

SELECT
    ct.name, COUNT(*), AVG(od.quantity) AS average_item_quantity
FROM
    order_details od
        INNER JOIN
    orders o ON od.order_id = o.id
        INNER JOIN
    products p ON od.product_id = p.id
        INNER JOIN
    customers c ON o.customer_id = c.id
        INNER JOIN
    employees e ON o.employee_id = e.employee_id
        INNER JOIN
    shippers sh ON o.shipper_id = sh.id
        INNER JOIN
    suppliers s ON p.supplier_id = s.id
        INNER JOIN
    categories ct ON p.category_id = ct.id
GROUP BY ct.name
HAVING AVG(od.quantity) > 21
ORDER BY COUNT(*)
LIMIT 1 , 4;
