-- DARSDAGI TOPSHIRIQ --
-- 1.TEACHERS jadvali
CREATE TABLE teachers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2.COURSES jadvali
CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    teacher_id INT REFERENCES teachers(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3.STUDENTS jadvali
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    course_id INT REFERENCES courses(id) ON DELETE SET NULL,
    teacher_id INT REFERENCES teachers(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- MA'LUMOTLAR
INSERT INTO teachers (full_name, email) VALUES ('Alibek Aminboyev', 'ali@gmail.com');
INSERT INTO teachers (full_name, email) VALUES ('Sanjar Xaytboyev', 'sanjar@gmail.com');

INSERT INTO courses (name, description, teacher_id) VALUES ('Python asoslari', 'Boshlang''ich daraja', 1);
INSERT INTO courses (name, description, teacher_id) VALUES ('JavaScript asoslari', 'Frontend dars', 2);

INSERT INTO students (full_name, email, course_id, teacher_id)
VALUES ('Behruz Komilov', 'Behruz@gmail.com', 1, 1);

INSERT INTO students (full_name, email, course_id, teacher_id)
VALUES ('Alisher Gayratov', 'Alisher@gmail.com', 2, 2);

-- UYGA VAZIFA -- 

-- 1. Jadvallarni yaratish 

CREATE TABLE Customers (
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(100) NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE Products (
    id    SERIAL PRIMARY KEY,
    name  VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL
);

CREATE TABLE Orders (
    id          SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES Customers(id),
    CONSTRAINT fk_orders_product
        FOREIGN KEY (product_id) REFERENCES Products(id)
);

-- 2. Ma'lumotlarni qo'shish 

INSERT INTO Customers (name, phone) VALUES
('Sanjar Xaytboyev',     '+998777547220'),
('Behruz Komilov',  '+99997831022'),
('Alisher Gayratov',     '+998948754555'),
('Firdavs Boboyev',    '+998956584868'),
('Nodirbek Rustamboyev',    '+998978522464');

INSERT INTO Products (name, price) VALUES
('Noutbuk',      7500000.00),
('Smartfon',     4200000.00),
('Klaviatura',    250000.00),
('Sichqoncha',    12000.00),
('Monitor',      200000.00);

INSERT INTO Orders (customer_id, product_id, quantity) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 1),
(4, 4, 3);

-- 3.Buyurtmalar haqida ma'lumot
SELECT
    c.id          AS customer_id,
    c.name        AS customer_name,
    o.id          AS order_id,
    p.name        AS product_name,
    o.quantity
FROM Customers c
JOIN Orders   o ON c.id = o.customer_id
JOIN Products p ON o.product_id = p.id
ORDER BY c.id;

-- 4. Buyurtma soni 
SELECT
    c.name AS mijoz,
    p.name AS mahsulot,
    o.quantity AS miqdor,
    (p.price * o.quantity) AS jami_narx
FROM Orders o
JOIN Customers c ON o.customer_id = c.id
JOIN Products  p ON o.product_id  = p.id;

-- 5.LEFT JOIN yordamida sotib olinmagan mahsulotlarni aniqlash
SELECT
    p.id,
    p.name AS product_name
FROM Products p
LEFT JOIN Orders o ON p.id = o.product_id
WHERE o.id IS NULL;

-- 6.Ikkita jadvalni FULL JOIN orqali birlashtirish
SELECT
    c.name AS customer_name,
    p.name AS product_name,
    o.quantity
FROM Customers c
FULL JOIN Orders   o ON c.id = o.customer_id
FULL JOIN Products p ON o.product_id = p.id;


-- IKKINCHI VAZIFA

-- 1. Ko'pga-ko'p munosabat yaratish 

CREATE TABLE Students (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Enrollments
CREATE TABLE Enrollments (
    student_id INT NOT NULL,
    course_id  INT NOT NULL,
    PRIMARY KEY (student_id, course_id),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES Students(id),
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_id) REFERENCES Courses(id)
);

-- Ma'lumotlarni qo'shish
INSERT INTO Students (name) VALUES
('Sanjar'),
('Behruz'),
('Alisher'),
('Firdavs'),
('Nodirbek');

INSERT INTO Courses (name) VALUES
('Matematika'),
('Fizika'),
('Dasturlash'),
('Ingliz tili'),
('Tarix');

INSERT INTO Enrollments (student_id, course_id) VALUES
(1, 1), (1, 3),
(2, 2), (2, 4),
(3, 1), (3, 3),
(5, 2);

