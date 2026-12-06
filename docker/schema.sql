CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(190) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'user',
  roomno VARCHAR(50) NULL,
  profile_picture VARCHAR(255) NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS rooms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  price DECIMAL(10,2) NOT NULL DEFAULT 0,
  image VARCHAR(255) NULL,
  category_id INT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  room_id INT NULL,
  total_price DECIMAL(10,2) NOT NULL DEFAULT 0,
  Amount INT NOT NULL DEFAULT 0,
  unit_price DECIMAL(10,2) NOT NULL DEFAULT 0,
  status VARCHAR(30) NOT NULL DEFAULT 'pending',
  created_at DATETIME NULL,
  KEY user_idx (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  unit_price DECIMAL(10,2) NOT NULL DEFAULT 0,
  KEY order_idx (order_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO users (username, email, password, role, roomno) VALUES
 ('admin', 'admin@cafeteria.local', '$2b$10$LLrygiVNIgepHXznwPqoSO/NPQtx1rqPJYe5xjIWm963LGrRssZhG', 'admin', 'Office'),
 ('student', 'student@cafeteria.local', '$2b$10$MksIL6s8utyOJZKCbvVSw.tw2a6LgwpxhkPIKY5c4oLwgYrSuJyiy', 'user', 'A-12');

INSERT INTO rooms (room_number) VALUES ('A-101'), ('A-102'), ('B-201'), ('Lab-1');

INSERT INTO categories (name) VALUES ('Drinks'), ('Snacks'), ('Meals');

INSERT INTO products (name, price, image, category_id) VALUES
 ('Tea', 10.00, NULL, 1),
 ('Coffee', 15.00, NULL, 1),
 ('Nescafe', 20.00, NULL, 1),
 ('Orange Juice', 12.00, NULL, 1),
 ('Chips', 10.00, NULL, 2),
 ('Chocolate', 15.00, NULL, 2),
 ('Croissant', 18.00, NULL, 2),
 ('Cheese Sandwich', 25.00, NULL, 3),
 ('Pizza Slice', 30.00, NULL, 3),
 ('Chicken Meal', 45.00, NULL, 3);

INSERT INTO orders (user_id, room_id, total_price, Amount, unit_price, status, created_at) VALUES
 (2, 1, 30.00, 2, 15.00, 'completed', NOW() - INTERVAL 2 DAY),
 (2, 3, 45.00, 1, 45.00, 'pending', NOW() - INTERVAL 3 HOUR);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
 (1, 2, 2, 15.00),
 (2, 10, 1, 45.00);
