-- =========================
-- ROLE
-- =========================
CREATE TABLE Role (
    role_id INT PRIMARY KEY IDENTITY(1,1),
    role_name VARCHAR(50) NOT NULL UNIQUE
);

-- =========================
-- USER
-- =========================
CREATE TABLE [User] (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role_id INT,
	 email VARCHAR(150) UNIQUE,
    status VARCHAR(30),
    failed_login_attempts INT DEFAULT 0,
    reset_token VARCHAR(255),
    last_login DATETIME,

    FOREIGN KEY (role_id) REFERENCES Role(role_id)
);

-- =========================
-- CUSTOMER
-- =========================
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
	address TEXT,
    phone_number VARCHAR(30),
    skin_type VARCHAR(50),
    allergies TEXT,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (user_id) REFERENCES [User](user_id)
);
-- =========================
-- SUPPLIER
-- =========================
CREATE TABLE Supplier (
    supplier_id INT PRIMARY KEY IDENTITY(1,1),
    supplier_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(30),
    email VARCHAR(150),
    address TEXT
);
-- =========================
-- BRAND
-- =========================
CREATE TABLE Brand (
    brand_id INT PRIMARY KEY IDENTITY(1,1),
    brand_name VARCHAR(100) NOT NULL,
    description TEXT,
    logo VARCHAR(255)
);
-- =========================
-- CATEGORY
-- =========================
CREATE TABLE Category (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    category_name VARCHAR(100) NOT NULL UNIQUE
);
-- =========================
-- PRODUCT
-- =========================
CREATE TABLE Product (
    product_id INT PRIMARY KEY IDENTITY(1,1),
    supplier_id INT,
    brand_id INT,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2),
    expiry_date DATE,
    description TEXT,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE(),
    is_active BIT DEFAULT 1,

    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id),
	 FOREIGN KEY (brand_id) REFERENCES Brand(brand_id)
);

-- =========================
-- PRODUCT VARIATION
-- =========================
CREATE TABLE Product_Variation (
    variant_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT,
    color VARCHAR(50),
    shape VARCHAR(50),
    size VARCHAR(50),
    price DECIMAL(10,2),

    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
-- =========================
-- PRODUCT CATEGORY
-- =========================
CREATE TABLE Product_Category (
    product_id INT,
    category_id INT,

    PRIMARY KEY (product_id, category_id),

    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);
-- =========================
-- INVENTORY
-- =========================
CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY IDENTITY(1,1),
    variant_id INT UNIQUE,
    quantity_in_stock INT DEFAULT 0,
    reorder_level INT DEFAULT 0,
    last_updated DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (variant_id) REFERENCES Product_Variation(variant_id)
);
-- =========================
-- PRODUCT IMAGE
-- =========================
CREATE TABLE Product_Image (
    image_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT,
    image_url VARCHAR(255),
    is_primary BIT DEFAULT 0,

    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
-- =========================
-- CART
-- =========================
CREATE TABLE Cart (
    cart_id INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
-- =========================
-- CART ITEM
-- =========================
CREATE TABLE Cart_Item (
    cart_item_id INT PRIMARY KEY IDENTITY(1,1),
    cart_id INT,
    variant_id INT,
    quantity INT NOT NULL,
    added_at DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (cart_id) REFERENCES Cart(cart_id),
    FOREIGN KEY (variant_id) REFERENCES Product_Variation(variant_id)
);
-- =========================
-- PROMOTION
-- =========================
CREATE TABLE Promotion (
    promotion_id INT PRIMARY KEY IDENTITY(1,1),
    promo_code VARCHAR(50) UNIQUE,
    discount_percentage DECIMAL(5,2),
    start_date DATE,
    end_date DATE
);
-- =========================
-- ORDER
-- =========================
CREATE TABLE [Order] (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT,
    order_date DATETIME DEFAULT GETDATE(),
    total_amount DECIMAL(10,2),
    order_status VARCHAR(50),
    shipping_address TEXT,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE(),
    promotion_id INT,

    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (promotion_id) REFERENCES Promotion(promotion_id)
);
-- =========================
-- ORDER ITEM
-- =========================
CREATE TABLE Order_Item (
    order_item_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT,
    variant_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES [Order](order_id),
    FOREIGN KEY (variant_id) REFERENCES Product_Variation(variant_id)
);
-- =========================
-- PAYMENT
-- =========================
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT,
    payment_method VARCHAR(50),
    amount_paid DECIMAL(10,2),
    payment_date DATETIME,
    payment_status VARCHAR(50),
    transaction_id VARCHAR(100),

    FOREIGN KEY (order_id) REFERENCES [Order](order_id)
);
-- =========================
-- SHIPMENT
-- =========================
CREATE TABLE Shipment (
    shipment_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT,
    tracking_number VARCHAR(100),
    carrier_name VARCHAR(100),
    delivery_status VARCHAR(50),
    shipped_date DATETIME,
    delivery_date DATETIME,
    estimated_delivery DATETIME,

    FOREIGN KEY (order_id) REFERENCES [Order](order_id)
);
-- =========================
-- REVIEW
-- =========================
CREATE TABLE Review (
    review_id INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT,
    variant_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (variant_id) REFERENCES Product_Variation(variant_id)
);
-- =========================
-- WISHLIST
-- =========================
CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT,
    wishlist_name VARCHAR(100),

    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
-- =========================
-- WISHLIST ITEM
-- =========================
CREATE TABLE Wishlist_Item (
    wishlist_item_id INT PRIMARY KEY IDENTITY(1,1),
    wishlist_id INT,
    variant_id INT,
    added_at DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (wishlist_id) REFERENCES Wishlist(wishlist_id),
    FOREIGN KEY (variant_id) REFERENCES Product_Variation(variant_id)
);
-- =========================
-- AUDIT
-- =========================
CREATE TABLE Audit (
    log_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    action VARCHAR(255),
    table_name VARCHAR(100),
    timestamp DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (user_id) REFERENCES [User](user_id)
);