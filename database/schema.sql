CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  signup_date DATE,
  phone VARCHAR(15),
  address VARCHAR(200)
);

CREATE TABLE Restaurants (
  restaurant_id INT PRIMARY KEY,
  name VARCHAR(100),
  cuisine_type VARCHAR(50),
  location VARCHAR(100),
  registration_date DATE
);

CREATE TABLE Drivers (
  driver_id INT PRIMARY KEY,
  name VARCHAR(100),
  phone VARCHAR(15),
  current_status ENUM('available','busy','offline'),
  last_location VARCHAR(100)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  restaurant_id INT,
  order_time DATETIME,
  status ENUM('pending','picked_up','delivered','cancelled'),
  total_amount DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
  FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE MenuItems (
  menu_item_id INT PRIMARY KEY,
  restaurant_id INT,
  item_name VARCHAR(100),
  category VARCHAR(50),
  price DECIMAL(10,2),
  is_available TINYINT(1),
  FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE OrderItems (
  order_item_id INT PRIMARY KEY,
  order_id INT,
  menu_item_id INT,
  quantity INT,
  item_price DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (menu_item_id) REFERENCES MenuItems(menu_item_id)
);

CREATE TABLE OrderAssignments (
  assignment_id INT PRIMARY KEY,
  driver_id INT,
  order_id INT,
  assigned_time DATETIME,
  pickup_time DATETIME,
  delivery_time DATETIME,
  status ENUM('assigned','en_route','delivered'),
  FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE Feedback (
  feedback_id INT PRIMARY KEY,
  order_id INT,
  customer_id INT,
  rating TINYINT,
  comment VARCHAR(255),
  feedback_time DATETIME,
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
