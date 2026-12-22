-- Kemi's Phone Repairs: the practice shop of the course, for PostgreSQL 18.
-- The same rows as shop.sql, with PostgreSQL's own types.
-- All people, numbers and prices are invented.

CREATE TABLE staff (
    id          integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        text NOT NULL,
    role        text NOT NULL,
    manager_id  integer REFERENCES staff (id)
);

CREATE TABLE customers (
    id         integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name       text NOT NULL,
    phone      text NOT NULL UNIQUE,
    email      text,
    town       text NOT NULL,
    joined_on  date NOT NULL
);

CREATE TABLE suppliers (
    id     integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name   text NOT NULL,
    phone  text NOT NULL
);

CREATE TABLE parts (
    id           integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name         text NOT NULL UNIQUE,
    supplier_id  integer REFERENCES suppliers (id),
    price        numeric(12, 2) NOT NULL CHECK (price > 0),
    stock        integer NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE jobs (
    id             integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id    integer NOT NULL REFERENCES customers (id),
    technician_id  integer REFERENCES staff (id),
    device         text NOT NULL CHECK (device IN ('phone', 'tablet', 'laptop')),
    problem        text NOT NULL,
    status         text NOT NULL CHECK (status IN ('waiting', 'in progress', 'finished')),
    urgent         boolean NOT NULL DEFAULT false,
    price          numeric(12, 2),
    received_on    date NOT NULL,
    finished_on    date
);

CREATE TABLE job_parts (
    job_id      integer NOT NULL REFERENCES jobs (id),
    part_id     integer NOT NULL REFERENCES parts (id),
    quantity    integer NOT NULL CHECK (quantity > 0),
    unit_price  numeric(12, 2) NOT NULL,
    PRIMARY KEY (job_id, part_id)
);

CREATE TABLE payments (
    id       integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    job_id   integer NOT NULL REFERENCES jobs (id),
    amount   numeric(12, 2) NOT NULL CHECK (amount > 0),
    method   text NOT NULL CHECK (method IN ('cash', 'card', 'transfer')),
    paid_on  date NOT NULL
);

INSERT INTO staff (name, role, manager_id) VALUES
    ('Kemi Adeyemi', 'owner', NULL),
    ('Tunde Bello', 'senior technician', 1),
    ('Ngozi Okafor', 'technician', 2),
    ('Sani Musa', 'technician', 2),
    ('Bola Ajayi', 'front desk', 1),
    ('Efe Omoruyi', 'trainee', 3);

INSERT INTO customers (name, phone, email, town, joined_on) VALUES
    ('Amina Yusuf', '0800 555 0101', 'amina@example.com', 'Ikeja', '2025-06-14'),
    ('Chidi Nwosu', '0800 555 0102', NULL, 'Yaba', '2025-07-02'),
    ('Funke Alabi', '0800 555 0103', 'funke@example.com', 'Surulere', '2025-07-19'),
    ('Ibrahim Lawal', '0800 555 0104', NULL, 'Ikeja', '2025-09-08'),
    ('Grace Eze', '0800 555 0105', 'grace@example.com', 'Lekki', '2025-10-23'),
    ('Segun Ojo', '0800 555 0106', NULL, 'Yaba', '2025-11-30'),
    ('Halima Abubakar', '0800 555 0107', 'halima@example.com', 'Ikeja', '2026-01-05'),
    ('Emeka Obi', '0800 555 0108', NULL, 'Surulere', '2026-01-17'),
    ('Blessing Udo', '0800 555 0109', 'blessing@example.com', 'Lekki', '2026-02-03'),
    ('Yemi Cole', '0800 555 0110', 'yemi@example.com', 'Ikeja', '2026-02-20'),
    ('Zainab Bako', '0800 555 0111', NULL, 'Yaba', '2026-03-09'),
    ('Daniel Essien', '0800 555 0112', 'daniel@example.com', 'Surulere', '2026-03-16');

INSERT INTO suppliers (name, phone) VALUES
    ('Ikeja Screens', '0800 555 0201'),
    ('Volt Batteries', '0800 555 0202'),
    ('Nwosu Parts', '0800 555 0102');

INSERT INTO parts (name, supplier_id, price, stock) VALUES
    ('Phone screen', 1, 18000, 6),
    ('Phone battery', 2, 9500, 12),
    ('Charging port', 3, 4500, 15),
    ('Tablet screen', 1, 32000, 2),
    ('Laptop battery', 2, 28000, 3),
    ('Laptop keyboard', 3, 22000, 4),
    ('Back cover', 3, 6000, 9),
    ('Speaker', 3, 3500, 20),
    ('Camera module', 1, 15000, 0),
    ('Screen protector', NULL, 1500, 40);

INSERT INTO jobs (customer_id, technician_id, device, problem, status, urgent, price, received_on, finished_on) VALUES
    (1, 2, 'phone', 'Cracked screen', 'finished', false, 25000, '2026-01-06', '2026-01-08'),
    (2, 3, 'phone', 'Battery drains fast', 'finished', false, 14000, '2026-01-09', '2026-01-10'),
    (3, 2, 'laptop', 'Keyboard not working', 'finished', true, 35000, '2026-01-14', '2026-01-19'),
    (1, 4, 'tablet', 'Cracked screen', 'finished', false, 45000, '2026-01-20', '2026-01-26'),
    (5, 3, 'phone', 'Will not charge', 'finished', true, 9000, '2026-01-27', '2026-01-27'),
    (7, 2, 'phone', 'Cracked screen', 'finished', false, 25000, '2026-02-02', '2026-02-05'),
    (4, 4, 'phone', 'No sound', 'finished', false, 8000, '2026-02-04', '2026-02-06'),
    (2, 3, 'laptop', 'Battery drains fast', 'finished', false, 38000, '2026-02-10', '2026-02-16'),
    (9, 2, 'phone', 'Cracked screen', 'finished', true, 27000, '2026-02-13', '2026-02-14'),
    (1, 4, 'phone', 'Battery drains fast', 'finished', false, 14000, '2026-02-18', '2026-02-20'),
    (8, 3, 'phone', 'Will not charge', 'finished', false, 9000, '2026-02-25', '2026-02-27'),
    (3, 2, 'phone', 'Cracked screen', 'finished', false, 25000, '2026-03-02', '2026-03-04'),
    (5, 4, 'laptop', 'Will not start', 'finished', true, 40000, '2026-03-05', '2026-03-12'),
    (7, 3, 'tablet', 'Cracked screen', 'finished', false, 45000, '2026-03-11', '2026-03-17'),
    (2, 4, 'phone', 'No sound', 'finished', false, 8000, '2026-03-17', '2026-03-18'),
    (12, 2, 'phone', 'Broken back cover', 'finished', false, 12000, '2026-03-19', '2026-03-20'),
    (4, 3, 'phone', 'Battery drains fast', 'finished', true, 15000, '2026-03-23', '2026-03-23'),
    (9, 2, 'laptop', 'Keyboard not working', 'finished', false, 35000, '2026-03-30', '2026-04-03'),
    (8, 4, 'phone', 'Cracked screen', 'finished', false, 25000, '2026-04-01', '2026-04-04'),
    (1, 3, 'phone', 'Camera is blurred', 'in progress', false, 22000, '2026-04-08', NULL),
    (7, 2, 'phone', 'Will not charge', 'finished', false, 9000, '2026-04-13', '2026-04-14'),
    (3, 4, 'laptop', 'Battery drains fast', 'in progress', true, 38000, '2026-04-20', NULL),
    (12, NULL, 'tablet', 'Will not start', 'waiting', false, NULL, '2026-04-27', NULL),
    (6, NULL, 'phone', 'Cracked screen', 'waiting', true, NULL, '2026-04-28', NULL);

INSERT INTO job_parts (job_id, part_id, quantity, unit_price) VALUES
    (1, 1, 1, 17000),
    (1, 10, 1, 1500),
    (2, 2, 1, 9000),
    (3, 6, 1, 22000),
    (4, 4, 1, 30000),
    (4, 10, 2, 1500),
    (5, 3, 1, 4500),
    (6, 1, 1, 17000),
    (7, 8, 2, 3500),
    (8, 5, 1, 28000),
    (9, 1, 1, 18000),
    (9, 7, 1, 6000),
    (10, 2, 1, 9500),
    (11, 3, 1, 4500),
    (12, 1, 1, 18000),
    (12, 10, 1, 1500),
    (13, 3, 1, 4500),
    (13, 5, 1, 28000),
    (14, 4, 1, 32000),
    (15, 8, 1, 3500),
    (16, 7, 1, 6000),
    (17, 2, 1, 9500),
    (18, 6, 1, 22000),
    (19, 1, 1, 18000),
    (19, 10, 1, 1500),
    (21, 3, 1, 4500);

INSERT INTO payments (job_id, amount, method, paid_on) VALUES
    (1, 25000, 'transfer', '2026-01-08'),
    (2, 14000, 'cash', '2026-01-10'),
    (3, 15000, 'transfer', '2026-01-14'),
    (3, 20000, 'transfer', '2026-01-19'),
    (4, 45000, 'card', '2026-01-26'),
    (5, 9000, 'cash', '2026-01-27'),
    (6, 25000, 'card', '2026-02-05'),
    (7, 8000, 'cash', '2026-02-06'),
    (8, 18000, 'transfer', '2026-02-10'),
    (8, 20000, 'transfer', '2026-02-16'),
    (9, 27000, 'transfer', '2026-02-14'),
    (10, 14000, 'cash', '2026-02-20'),
    (11, 5000, 'cash', '2026-02-27'),
    (12, 25000, 'card', '2026-03-04'),
    (13, 20000, 'transfer', '2026-03-05'),
    (13, 20000, 'transfer', '2026-03-12'),
    (14, 45000, 'card', '2026-03-17'),
    (15, 8000, 'cash', '2026-03-18'),
    (17, 15000, 'transfer', '2026-03-23'),
    (18, 35000, 'transfer', '2026-04-03'),
    (19, 25000, 'card', '2026-04-04'),
    (21, 9000, 'cash', '2026-04-14'),
    (22, 10000, 'transfer', '2026-04-20');
