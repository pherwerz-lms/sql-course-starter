-- Kemi's Phone Repairs: the practice shop of the course, for SQLite.
-- All people, numbers and prices are invented.

PRAGMA foreign_keys = ON;

CREATE TABLE staff (
    id          INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    role        TEXT NOT NULL,
    manager_id  INTEGER REFERENCES staff (id)
) STRICT;

CREATE TABLE customers (
    id         INTEGER PRIMARY KEY,
    name       TEXT NOT NULL,
    phone      TEXT NOT NULL UNIQUE,
    email      TEXT,
    town       TEXT NOT NULL,
    joined_on  TEXT NOT NULL
) STRICT;

CREATE TABLE suppliers (
    id     INTEGER PRIMARY KEY,
    name   TEXT NOT NULL,
    phone  TEXT NOT NULL
) STRICT;

CREATE TABLE parts (
    id           INTEGER PRIMARY KEY,
    name         TEXT NOT NULL UNIQUE,
    supplier_id  INTEGER REFERENCES suppliers (id),
    price        INTEGER NOT NULL CHECK (price > 0),
    stock        INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0)
) STRICT;

CREATE TABLE jobs (
    id             INTEGER PRIMARY KEY,
    customer_id    INTEGER NOT NULL REFERENCES customers (id),
    technician_id  INTEGER REFERENCES staff (id),
    device         TEXT NOT NULL CHECK (device IN ('phone', 'tablet', 'laptop')),
    problem        TEXT NOT NULL,
    status         TEXT NOT NULL CHECK (status IN ('waiting', 'in progress', 'finished')),
    urgent         INTEGER NOT NULL DEFAULT 0 CHECK (urgent IN (0, 1)),
    price          INTEGER,
    received_on    TEXT NOT NULL,
    finished_on    TEXT
) STRICT;

CREATE TABLE job_parts (
    job_id      INTEGER NOT NULL REFERENCES jobs (id),
    part_id     INTEGER NOT NULL REFERENCES parts (id),
    quantity    INTEGER NOT NULL CHECK (quantity > 0),
    unit_price  INTEGER NOT NULL,
    PRIMARY KEY (job_id, part_id)
) STRICT;

CREATE TABLE payments (
    id       INTEGER PRIMARY KEY,
    job_id   INTEGER NOT NULL REFERENCES jobs (id),
    amount   INTEGER NOT NULL CHECK (amount > 0),
    method   TEXT NOT NULL CHECK (method IN ('cash', 'card', 'transfer')),
    paid_on  TEXT NOT NULL
) STRICT;

INSERT INTO staff (id, name, role, manager_id) VALUES
    (1, 'Kemi Adeyemi', 'owner', NULL),
    (2, 'Tunde Bello', 'senior technician', 1),
    (3, 'Ngozi Okafor', 'technician', 2),
    (4, 'Sani Musa', 'technician', 2),
    (5, 'Bola Ajayi', 'front desk', 1),
    (6, 'Efe Omoruyi', 'trainee', 3);

INSERT INTO customers (id, name, phone, email, town, joined_on) VALUES
    (1, 'Amina Yusuf', '0800 555 0101', 'amina@example.com', 'Ikeja', '2025-06-14'),
    (2, 'Chidi Nwosu', '0800 555 0102', NULL, 'Yaba', '2025-07-02'),
    (3, 'Funke Alabi', '0800 555 0103', 'funke@example.com', 'Surulere', '2025-07-19'),
    (4, 'Ibrahim Lawal', '0800 555 0104', NULL, 'Ikeja', '2025-09-08'),
    (5, 'Grace Eze', '0800 555 0105', 'grace@example.com', 'Lekki', '2025-10-23'),
    (6, 'Segun Ojo', '0800 555 0106', NULL, 'Yaba', '2025-11-30'),
    (7, 'Halima Abubakar', '0800 555 0107', 'halima@example.com', 'Ikeja', '2026-01-05'),
    (8, 'Emeka Obi', '0800 555 0108', NULL, 'Surulere', '2026-01-17'),
    (9, 'Blessing Udo', '0800 555 0109', 'blessing@example.com', 'Lekki', '2026-02-03'),
    (10, 'Yemi Cole', '0800 555 0110', 'yemi@example.com', 'Ikeja', '2026-02-20'),
    (11, 'Zainab Bako', '0800 555 0111', NULL, 'Yaba', '2026-03-09'),
    (12, 'Daniel Essien', '0800 555 0112', 'daniel@example.com', 'Surulere', '2026-03-16');

INSERT INTO suppliers (id, name, phone) VALUES
    (1, 'Ikeja Screens', '0800 555 0201'),
    (2, 'Volt Batteries', '0800 555 0202'),
    (3, 'Nwosu Parts', '0800 555 0102');

INSERT INTO parts (id, name, supplier_id, price, stock) VALUES
    (1, 'Phone screen', 1, 18000, 6),
    (2, 'Phone battery', 2, 9500, 12),
    (3, 'Charging port', 3, 4500, 15),
    (4, 'Tablet screen', 1, 32000, 2),
    (5, 'Laptop battery', 2, 28000, 3),
    (6, 'Laptop keyboard', 3, 22000, 4),
    (7, 'Back cover', 3, 6000, 9),
    (8, 'Speaker', 3, 3500, 20),
    (9, 'Camera module', 1, 15000, 0),
    (10, 'Screen protector', NULL, 1500, 40);

INSERT INTO jobs (id, customer_id, technician_id, device, problem, status, urgent, price, received_on, finished_on) VALUES
    (1, 1, 2, 'phone', 'Cracked screen', 'finished', 0, 25000, '2026-01-06', '2026-01-08'),
    (2, 2, 3, 'phone', 'Battery drains fast', 'finished', 0, 14000, '2026-01-09', '2026-01-10'),
    (3, 3, 2, 'laptop', 'Keyboard not working', 'finished', 1, 35000, '2026-01-14', '2026-01-19'),
    (4, 1, 4, 'tablet', 'Cracked screen', 'finished', 0, 45000, '2026-01-20', '2026-01-26'),
    (5, 5, 3, 'phone', 'Will not charge', 'finished', 1, 9000, '2026-01-27', '2026-01-27'),
    (6, 7, 2, 'phone', 'Cracked screen', 'finished', 0, 25000, '2026-02-02', '2026-02-05'),
    (7, 4, 4, 'phone', 'No sound', 'finished', 0, 8000, '2026-02-04', '2026-02-06'),
    (8, 2, 3, 'laptop', 'Battery drains fast', 'finished', 0, 38000, '2026-02-10', '2026-02-16'),
    (9, 9, 2, 'phone', 'Cracked screen', 'finished', 1, 27000, '2026-02-13', '2026-02-14'),
    (10, 1, 4, 'phone', 'Battery drains fast', 'finished', 0, 14000, '2026-02-18', '2026-02-20'),
    (11, 8, 3, 'phone', 'Will not charge', 'finished', 0, 9000, '2026-02-25', '2026-02-27'),
    (12, 3, 2, 'phone', 'Cracked screen', 'finished', 0, 25000, '2026-03-02', '2026-03-04'),
    (13, 5, 4, 'laptop', 'Will not start', 'finished', 1, 40000, '2026-03-05', '2026-03-12'),
    (14, 7, 3, 'tablet', 'Cracked screen', 'finished', 0, 45000, '2026-03-11', '2026-03-17'),
    (15, 2, 4, 'phone', 'No sound', 'finished', 0, 8000, '2026-03-17', '2026-03-18'),
    (16, 12, 2, 'phone', 'Broken back cover', 'finished', 0, 12000, '2026-03-19', '2026-03-20'),
    (17, 4, 3, 'phone', 'Battery drains fast', 'finished', 1, 15000, '2026-03-23', '2026-03-23'),
    (18, 9, 2, 'laptop', 'Keyboard not working', 'finished', 0, 35000, '2026-03-30', '2026-04-03'),
    (19, 8, 4, 'phone', 'Cracked screen', 'finished', 0, 25000, '2026-04-01', '2026-04-04'),
    (20, 1, 3, 'phone', 'Camera is blurred', 'in progress', 0, 22000, '2026-04-08', NULL),
    (21, 7, 2, 'phone', 'Will not charge', 'finished', 0, 9000, '2026-04-13', '2026-04-14'),
    (22, 3, 4, 'laptop', 'Battery drains fast', 'in progress', 1, 38000, '2026-04-20', NULL),
    (23, 12, NULL, 'tablet', 'Will not start', 'waiting', 0, NULL, '2026-04-27', NULL),
    (24, 6, NULL, 'phone', 'Cracked screen', 'waiting', 1, NULL, '2026-04-28', NULL);

INSERT INTO job_parts (job_id, part_id, quantity, unit_price) VALUES
    (1, 1, 1, 17000), (1, 10, 1, 1500),
    (2, 2, 1, 9000),
    (3, 6, 1, 22000),
    (4, 4, 1, 30000), (4, 10, 2, 1500),
    (5, 3, 1, 4500),
    (6, 1, 1, 17000),
    (7, 8, 2, 3500),
    (8, 5, 1, 28000),
    (9, 1, 1, 18000), (9, 7, 1, 6000),
    (10, 2, 1, 9500),
    (11, 3, 1, 4500),
    (12, 1, 1, 18000), (12, 10, 1, 1500),
    (13, 5, 1, 28000), (13, 3, 1, 4500),
    (14, 4, 1, 32000),
    (15, 8, 1, 3500),
    (16, 7, 1, 6000),
    (17, 2, 1, 9500),
    (18, 6, 1, 22000),
    (19, 1, 1, 18000), (19, 10, 1, 1500),
    (21, 3, 1, 4500);

INSERT INTO payments (id, job_id, amount, method, paid_on) VALUES
    (1, 1, 25000, 'transfer', '2026-01-08'),
    (2, 2, 14000, 'cash', '2026-01-10'),
    (3, 3, 15000, 'transfer', '2026-01-14'),
    (4, 3, 20000, 'transfer', '2026-01-19'),
    (5, 4, 45000, 'card', '2026-01-26'),
    (6, 5, 9000, 'cash', '2026-01-27'),
    (7, 6, 25000, 'card', '2026-02-05'),
    (8, 7, 8000, 'cash', '2026-02-06'),
    (9, 8, 18000, 'transfer', '2026-02-10'),
    (10, 8, 20000, 'transfer', '2026-02-16'),
    (11, 9, 27000, 'transfer', '2026-02-14'),
    (12, 10, 14000, 'cash', '2026-02-20'),
    (13, 11, 5000, 'cash', '2026-02-27'),
    (14, 12, 25000, 'card', '2026-03-04'),
    (15, 13, 20000, 'transfer', '2026-03-05'),
    (16, 13, 20000, 'transfer', '2026-03-12'),
    (17, 14, 45000, 'card', '2026-03-17'),
    (18, 15, 8000, 'cash', '2026-03-18'),
    (19, 17, 15000, 'transfer', '2026-03-23'),
    (20, 18, 35000, 'transfer', '2026-04-03'),
    (21, 19, 25000, 'card', '2026-04-04'),
    (22, 21, 9000, 'cash', '2026-04-14'),
    (23, 22, 10000, 'transfer', '2026-04-20');
