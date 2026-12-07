
	CREATE DATABASE IF NOT EXISTS OnlineShopping;
	USE OnlineShopping;

	
	CREATE TABLE customers (
		CustomerID INT PRIMARY KEY,
		FirstName VARCHAR(50) NOT NULL,
		LastName VARCHAR(50) NOT NULL,
		Email VARCHAR(100) NOT NULL UNIQUE,
		Phone VARCHAR(20),
		Address VARCHAR(150)
	);


	CREATE TABLE admins (
		AdminID INT PRIMARY KEY,
		FirstName VARCHAR(50) NOT NULL,
		LastName VARCHAR(50) NOT NULL,
		Email VARCHAR(100) NOT NULL UNIQUE,
		Role VARCHAR(50) NOT NULL
	);

	
	CREATE TABLE categories (
		CategoryID INT PRIMARY KEY,
		CategoryName VARCHAR(100) NOT NULL,
		Description VARCHAR(150)
	);

	CREATE TABLE products (
		ProductID INT PRIMARY KEY,
		CategoryID INT NOT NULL,
		AdminID INT NOT NULL,
		ProductName VARCHAR(100) NOT NULL,
		Description VARCHAR(150),
		Price DECIMAL(10,2) NOT NULL,
		Stock INT NOT NULL DEFAULT 0,
		FOREIGN KEY (CategoryID) REFERENCES categories(CategoryID),
		FOREIGN KEY (AdminID) REFERENCES admins(AdminID)
	);

	
	CREATE TABLE productimages (
		ImageID INT PRIMARY KEY,
		ProductID INT NOT NULL,
		ImageURL VARCHAR(255) NOT NULL,
		FOREIGN KEY (ProductID) REFERENCES products(ProductID)
	);


	CREATE TABLE carts (
		CartID INT PRIMARY KEY,
		CustomerID INT NOT NULL,
		DateCreated DATETIME NOT NULL,
		FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
	);


	CREATE TABLE cartitems (
		CartItemID INT PRIMARY KEY,
		CartID INT NOT NULL,
		ProductID INT NOT NULL,
		Quantity INT NOT NULL,
		FOREIGN KEY (CartID) REFERENCES carts(CartID),
		FOREIGN KEY (ProductID) REFERENCES products(ProductID)
	);

	
	CREATE TABLE shippingaddresses (
		AddressID INT PRIMARY KEY,
		CustomerID INT NOT NULL,
		Street VARCHAR(150) NOT NULL,
		City VARCHAR(100) NOT NULL,
		Province VARCHAR(100) NOT NULL,
		PostalCode VARCHAR(20),
		FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
	);

	
	CREATE TABLE orders (
		OrderID INT PRIMARY KEY,
		CustomerID INT NOT NULL,
		AddressID INT NOT NULL,
		OrderDate DATE NOT NULL,
		TotalAmount DECIMAL(10,2) NOT NULL,
		OrderStatus VARCHAR(50) NOT NULL,
		FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
		FOREIGN KEY (AddressID) REFERENCES shippingaddresses(AddressID)
	);

	
	CREATE TABLE orderdetails (
		DetailID INT PRIMARY KEY,
		OrderID INT NOT NULL,
		ProductID INT NOT NULL,
		Quantity INT NOT NULL,
		UnitPrice DECIMAL(10,2) NOT NULL,
		Subtotal DECIMAL(10,2) NOT NULL,
		FOREIGN KEY (OrderID) REFERENCES orders(OrderID),
		FOREIGN KEY (ProductID) REFERENCES products(ProductID)
	);


	CREATE TABLE payments (
		PaymentID INT PRIMARY KEY,
		OrderID INT NOT NULL,
		PaymentDate DATE NOT NULL,
		PaymentMethod VARCHAR(50) NOT NULL,
		Amount DECIMAL(10,2) NOT NULL,
		PaymentStatus VARCHAR(50) NOT NULL,
		FOREIGN KEY (OrderID) REFERENCES orders(OrderID)
	);

	CREATE TABLE shipments (
		ShipmentID INT PRIMARY KEY,
		OrderID INT NOT NULL,
		Courier VARCHAR(100) NOT NULL,
		TrackingNumber VARCHAR(100) NOT NULL,
		ShipmentStatus VARCHAR(50) NOT NULL,
		ShippedDate DATE,
		FOREIGN KEY (OrderID) REFERENCES orders(OrderID)
	);

	CREATE TABLE reviews (
		ReviewID INT PRIMARY KEY,
		CustomerID INT NOT NULL,
		ProductID INT NOT NULL,
		Rating INT NOT NULL,
		Comment VARCHAR(255),
		ReviewDate DATE NOT NULL,
		FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
		FOREIGN KEY (ProductID) REFERENCES products(ProductID)
	);


	CREATE TABLE wishlists (
		WishlistID INT PRIMARY KEY,
		CustomerID INT NOT NULL,
		WishlistName VARCHAR(100) NOT NULL,
		DateCreated DATETIME NOT NULL,
		FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID)
	);

	
	CREATE TABLE wishlistitems (
		WishlistItemID INT PRIMARY KEY,
		WishlistID INT NOT NULL,
		ProductID INT NOT NULL,
		DateAdded DATETIME NOT NULL,
		FOREIGN KEY (WishlistID) REFERENCES wishlists(WishlistID),
		FOREIGN KEY (ProductID) REFERENCES products(ProductID)
	);



	INSERT INTO customers VALUES
	(1, 'John', 'Santos', 'john@gmail.com', '09171234567', 'Talibon, Bohol'),
	(2, 'Maria', 'Reyes', 'maria@gmail.com', '09181234567', 'Ubay, Bohol'),
	(3, 'Pedro', 'Cruz', 'pedro@gmail.com', '09191234567', 'Trinidad, Bohol'),
	(4, 'Ana', 'Garcia', 'ana@gmail.com', '09201234567', 'Getafe, Bohol'),
	(5, 'Mark', 'Lopez', 'mark@gmail.com', '09211234567', 'Bien Unido, Bohol');


	INSERT INTO admins VALUES
	(1, 'James', 'Brown', 'james@gmail.com', 'Administrator'),
	(2, 'Sarah', 'Miller', 'sarah@gmail.com', 'Product Manager'),
	(3, 'David', 'Wilson', 'david@gmail.com', 'Order Manager'),
	(4, 'Emily', 'Davis', 'emily@gmail.com', 'Customer Support'),
	(5, 'Michael', 'Taylor', 'michael@gmail.com', 'Staff');

	/* 3. CATEGORIES - 5 records */
	INSERT INTO categories VALUES
	(1, 'Electronics', 'Electronic devices and gadgets'),
	(2, 'Clothing', 'Fashion and apparel products'),
	(3, 'Shoes', 'Different types of footwear'),
	(4, 'Home Appliances', 'Household appliances'),
	(5, 'Accessories', 'Personal accessories');

	
	INSERT INTO products VALUES
	(1, 1, 1, 'Smartphone', 'Android smartphone', 12000.00, 50),
	(2, 2, 2, 'T-Shirt', 'Cotton printed shirt', 350.00, 50),
	(3, 3, 3, 'Sneakers', 'Casual rubber shoes', 1800.00, 30),
	(4, 4, 4, 'Electric Fan', 'Stand electric fan', 1500.00, 15),
	(5, 5, 5, 'Wrist Watch', 'Digital wrist watch', 900.00, 25);

	
	INSERT INTO productimages VALUES
	(1, 1, 'images/smartphone.jpg'),
	(2, 2, 'images/tshirt.jpg'),
	(3, 3, 'images/sneakers.jpg'),
	(4, 4, 'images/electricfan.jpg'),
	(5, 5, 'images/wristwatch.jpg');

	INSERT INTO carts VALUES
	(1, 1, '2026-11-01 09:00:00'),
	(2, 2, '2026-11-02 10:00:00'),
	(3, 3, '2026-11-03 11:00:00'),
	(4, 4, '2026-11-04 12:00:00'),
	(5, 5, '2026-11-05 13:00:00');

	
	INSERT INTO cartitems VALUES
	(1, 1, 1, 1),
	(2, 2, 2, 2),
	(3, 3, 3, 1),
	(4, 4, 4, 1),
	(5, 5, 5, 2);

	
	INSERT INTO shippingaddresses VALUES
	(1, 1, 'Main Street', 'Talibon', 'Bohol', '6325'),
	(2, 2, 'Rizal Street', 'Ubay', 'Bohol', '6315'),
	(3, 3, 'Bonifacio Street', 'Trinidad', 'Bohol', '6324'),
	(4, 4, 'Mabini Street', 'Getafe', 'Bohol', '6334'),
	(5, 5, 'Quezon Street', 'Bien Unido', 'Bohol', '6326');


	INSERT INTO orders VALUES
	(1, 1, 1, '2026-11-20', 12000.00, 'Processing'),
	(2, 2, 2, '2026-11-21', 700.00, 'Shipped'),
	(3, 3, 3, '2026-11-22', 1800.00, 'Delivered'),
	(4, 4, 4, '2026-11-23', 1500.00, 'Pending'),
	(5, 5, 5, '2026-11-24', 1800.00, 'Delivered');

	INSERT INTO orderdetails VALUES
	(1, 1, 1, 1, 12000.00, 12000.00),
	(2, 2, 2, 2, 350.00, 700.00),
	(3, 3, 3, 1, 1800.00, 1800.00),
	(4, 4, 4, 1, 1500.00, 1500.00),
	(5, 5, 5, 2, 900.00, 1800.00);

	
	INSERT INTO payments VALUES
	(1, 1, '2026-11-20', 'GCash', 12000.00, 'Paid'),
	(2, 2, '2026-11-21', 'Cash on Delivery', 700.00, 'Pending'),
	(3, 3, '2026-11-22', 'Bank Transfer', 1800.00, 'Paid'),
	(4, 4, '2026-11-23', 'GCash', 1500.00, 'Pending'),
	(5, 5, '2026-11-24', 'Cash on Delivery', 1800.00, 'Paid');

	
	INSERT INTO shipments VALUES
	(1, 1, 'J&T Express', 'JT10001', 'Preparing', '2026-11-21'),
	(2, 2, 'J&T Express', 'JT10002', 'In Transit', '2026-11-22'),
	(3, 3, 'LBC', 'LBC10003', 'Delivered', '2026-11-23'),
	(4, 4, 'Flash Express', 'FE10004', 'Preparing', '2026-11-24'),
	(5, 5, 'LBC', 'LBC10005', 'Delivered', '2026-11-25');

	
	INSERT INTO reviews VALUES
	(1, 1, 1, 5, 'Excellent product', '2026-11-25'),
	(2, 2, 2, 4, 'Good quality', '2026-11-25'),
	(3, 3, 3, 5, 'Very comfortable', '2026-11-26'),
	(4, 4, 4, 4, 'Works properly', '2026-11-26'),
	(5, 5, 5, 5, 'Beautiful design', '2026-11-27');


	INSERT INTO wishlists VALUES
	(1, 1, 'My Favorites', '2026-11-01 10:00:00'),
	(2, 2, 'Shopping List', '2026-11-02 10:00:00'),
	(3, 3, 'Birthday Wishlist', '2026-11-03 10:00:00'),
	(4, 4, 'Dream Products', '2026-11-04 10:00:00'),
	(5, 5, 'Saved Items', '2026-11-05 10:00:00');

	
	INSERT INTO wishlistitems VALUES
	(1, 1, 2, '2026-11-01 11:00:00'),
	(2, 2, 3, '2026-11-02 11:00:00'),
	(3, 3, 1, '2026-11-03 11:00:00'),
	(4, 4, 5, '2026-11-04 11:00:00'),
	(5, 5, 4, '2026-11-05 11:00:00');



	SHOW TABLES;
