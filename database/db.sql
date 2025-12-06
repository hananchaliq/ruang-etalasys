-- =============================
-- DATABASE: ruang_etalasyss
-- =============================

-- -----------------------------
-- USERS (Admin Only)
-- -----------------------------
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin') DEFAULT 'admin',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, password) VALUES
('admin', '{PASSWORD_HASH}');  -- ganti manual pakai password_hash()


-- -----------------------------
-- STORE MODULE (Products, Customers, Transactions)
-- -----------------------------

CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  price INT NOT NULL,
  stock INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (name, price, stock) VALUES
('Aqua Botol', 5000, 120),
('Indomie Goreng', 3500, 200),
('Susu UHT', 9000, 80);


CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150),
  phone VARCHAR(50),
  address TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (name, phone, address) VALUES
('Budi', '081234000111', 'Geliting'),
('Sari', '081234000222', 'Nangatevi');


CREATE TABLE transactions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  total INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL
);

CREATE TABLE transaction_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  transaction_id INT NOT NULL,
  product_id INT NOT NULL,
  qty INT NOT NULL,
  price INT NOT NULL,
  FOREIGN KEY (transaction_id) REFERENCES transactions(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);


-- -----------------------------
-- WAREHOUSE MODULE
-- -----------------------------
CREATE TABLE warehouse_stock (
  id INT AUTO_INCREMENT PRIMARY KEY,
  item_name VARCHAR(255) NOT NULL,
  qty INT NOT NULL,
  location VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO warehouse_stock (item_name, qty, location) VALUES
('Kardus Besar', 120, 'Rak A1'),
('Bubble Wrap', 300, 'Rak B2'),
('Plastik Packing', 500, 'Rak C1');


-- -----------------------------
-- EMPLOYEES MODULE
-- -----------------------------
CREATE TABLE employees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  position VARCHAR(100),
  email VARCHAR(150),
  phone VARCHAR(50),
  address TEXT,
  joined_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO employees (name, position, email, phone, address, joined_date) VALUES
('Hanan', 'Staff', 'hanan@example.com', '0812340101', 'Geliting', '2024-01-05'),
('Fahim', 'Staff', 'fahim@example.com', '0812340102', 'Geliting', '2024-01-10'),
('Hanum', 'Staff', 'hanum@example.com', '0812340103', 'Geliting', '2024-01-11'),
('Farras', 'Staff', 'farras@example.com', '0812340104', 'Geliting', '2024-01-12'),
('Falih', 'Staff', 'falih@example.com', '0812340105', 'Geliting', '2024-01-15'),
('Firsa', 'Staff', 'firsa@example.com', '0812340106', 'Geliting', '2024-01-16');


CREATE TABLE attendance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  date DATE NOT NULL,
  status ENUM('present','absent','leave') DEFAULT 'present',
  notes TEXT,
  FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE
);

INSERT INTO attendance (employee_id, date, status) VALUES
(1, '2025-01-01', 'present'),
(1, '2025-01-02', 'present'),
(2, '2025-01-01', 'absent');


-- -----------------------------
-- PARTNERS MODULE
-- -----------------------------
CREATE TABLE partners (
  id INT AUTO_INCREMENT PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL,
  contact_person VARCHAR(150),
  email VARCHAR(150),
  phone VARCHAR(50),
  address TEXT,
  contract_start DATE,
  contract_duration_months INT,
  status ENUM('active','completed','paused') DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO partners (company_name, contact_person, email, phone, address, contract_start, contract_duration_months, status)
VALUES
('PT Sukses Makmur', 'Rian', 'rian@sukses.com', '0812000111', 'Kupang', '2024-12-01', 6, 'active');


CREATE TABLE partner_progress (
  id INT AUTO_INCREMENT PRIMARY KEY,
  partner_id INT NOT NULL,
  month_index INT NOT NULL,
  progress_percent INT NOT NULL,
  notes TEXT,
  recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (partner_id) REFERENCES partners(id) ON DELETE CASCADE
);

INSERT INTO partner_progress (partner_id, month_index, progress_percent, notes) VALUES
(1, 1, 20, 'Setup awal berjalan'),
(1, 2, 40, 'Integrasi sistem 40%'),
(1, 3, 60, 'Progres stabil');
```

---
# 🟦 db.sql Selesai Lengkap Tanpa Terpotong

```sql
CREATE TABLE warehouse_stock (
  id INT AUTO_INCREMENT PRIMARY KEY,
  item_name VARCHAR(255) NOT NULL,
  qty INT NOT NULL,
  location VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);