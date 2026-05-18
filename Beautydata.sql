---- ROLE
--INSERT INTO Role (role_name) VALUES ('Admin'), ('Customer'), ('Supplier'), ('Manager'),
--('Support'), ('Analyst'), ('Editor'), ('Guest'), ('Marketing'), ('Logistics');

---- USER
--INSERT INTO [User] (username, password_hash, role_id, email, status) VALUES 
--('admin_user', 'hash1', 1, 'admin@beauty.com', 'Active'),
--('jdoe88', 'hash2', 2, 'john@gmail.com', 'Active'),
--('supplier_global', 'hash3', 3, 'info@globalsupplies.com', 'Active'),
--('m_smith', 'hash4', 4, 'mary@beauty.com', 'Active'),
--('support_team', 'hash5', 5, 'support@beauty.com', 'Active'),
--('analyst_jane', 'hash6', 6, 'jane@beauty.com', 'Active'),
--('alice_w', 'hash7', 2, 'alice@yahoo.com', 'Active'),
--('bob_builder', 'hash8', 2, 'bob@outlook.com', 'Active'),
--('marketing_lead', 'hash9', 9, 'promo@beauty.com', 'Active'),
--('ship_master', 'hash10', 10, 'logistics@beauty.com', 'Active');

--ALTER TABLE Customer DROP CONSTRAINT UQ__Customer__B9BE370E1D785B28;\
--CREATE UNIQUE INDEX UIX_Customer_UserId 
--ON Customer(user_id) 
--WHERE user_id IS NOT NULL;

--INSERT INTO Customer (user_id, customer_name, email, skin_type, allergies) VALUES 
--(2, 'John Doe', 'john@gmail.com', 'Oily', 'Peanuts'),
--(7, 'Alice Wong', 'alice@yahoo.com', 'Dry', 'Fragrance'),
--(8, 'Bob Miller', 'bob@outlook.com', 'Combination', 'None'),
--(NULL, 'Sarah Green', 'sarah@me.com', 'Sensitive', 'Latex'),
--(NULL, 'Mike Ross', 'mike@law.com', 'Normal', 'None'),
--(NULL, 'Rachel Zane', 'rachel@law.com', 'Dry', 'Aloe Vera'),
--(NULL, 'Donna Paulsen', 'donna@pearson.com', 'Combination', 'None'),
--(NULL, 'Louis Litt', 'louis@mud.com', 'Oily', 'Beeswax'),
--(NULL, 'Harvey Specter', 'harvey@suits.com', 'Normal', 'None'),
--(NULL, 'Jessica Pearson', 'jessica@boss.com', 'Sensitive', 'Fragrance');

---- SUPPLIER
--INSERT INTO Supplier (supplier_name, contact_number, email) VALUES 
--('Global Cosmetics', '555-0101', 'sales@global.com'), ('Beauty Source', '555-0102', 'info@bsource.com'),
--('Nature Extracts', '555-0103', 'orders@nature.com'), ('Pure Chemicals', '555-0104', 'admin@pure.com'),
--('Skin First Co', '555-0105', 'contact@skinfirst.com'), ('Elite Packaging', '555-0106', 'box@elite.com'),
--('Organic Glow', '555-0107', 'hello@organic.com'), ('Modern Makeup', '555-0108', 'sales@modern.com'),
--('Herbal Roots', '555-0109', 'herbal@roots.com'), ('Luxe Ingredients', '555-0110', 'luxe@chem.com');

---- BRAND
--INSERT INTO Brand (brand_name, description) VALUES 
--('GlowKit', 'Highlighters'), ('Soothe', 'Skin relief'), ('LuxeSkin', 'Premium care'), ('PureColor', 'Organic makeup'),
--('Hydra', 'Deep hydration'), ('Velvet', 'Lip care'), ('EverLast', 'Foundation'), ('OceanMist', 'Natural sprays'),
--('Flora', 'Plant-based'), ('Bold', 'Vibrant colors');

---- CATEGORY
--INSERT INTO Category (category_name) VALUES 
--('Skincare'), ('Makeup'), ('Fragrance'), ('Haircare'), ('Body Care'), ('Sun Protection'), ('Tools'), ('Mens Grooming'), ('Organic'), ('K-Beauty');

---- PRODUCT
--INSERT INTO Product (supplier_id, brand_id, product_name, price) VALUES 
--(1, 1, 'Radiant Highlighter', 25.00), (2, 2, 'Calm Serum', 45.00), (3, 3, 'Night Repair Cream', 60.00), (4, 4, 'Matte Lipstick', 18.00),
--(5, 5, 'Moisturizing Gel', 30.00), (6, 6, 'Velvet Lip Liner', 12.00), (7, 7, 'Full Coverage Foundation', 35.00), (8, 8, 'Setting Spray', 20.00),
--(9, 9, 'Botanical Cleanser', 22.00), (10, 10, 'Vivid Eyeshadow Palette', 50.00);

---- PRODUCT VARIATION
--INSERT INTO Product_Variation (product_id, color, size, price) VALUES 
--(1, 'Gold', 'Standard', 25.00), (1, 'Rose Gold', 'Standard', 25.00), (4, 'Ruby Red', 'Standard', 18.00), (4, 'Nude Pink', 'Standard', 18.00),
--(7, 'Light', '30ml', 35.00), (7, 'Medium', '30ml', 35.00), (7, 'Dark', '30ml', 35.00), (3, 'Clear', '50ml', 60.00),
--(3, 'Clear', '100ml', 110.00), (10, 'Rainbow', 'XL', 50.00);

---- PRODUCT CATEGORY
--INSERT INTO Product_Category (product_id, category_id) VALUES 
--(1, 2), (2, 1), (3, 1), (4, 2), (5, 1), (6, 2), (7, 2), (8, 2), (9, 1), (10, 2);

-- INVENTORY
--INSERT INTO Inventory (variant_id, quantity_in_stock, reorder_level) VALUES 
--(1, 100, 20), (2, 85, 20), (3, 150, 30), (4, 200, 30), (5, 50, 10), (6, 45, 10), (7, 30, 5),
--(8, 60, 15), (9, 20, 5), (10, 10, 2);

---- PRODUCT IMAGE
--INSERT INTO Product_Image (product_id, image_url, is_primary) VALUES 
--(1, 'img1.jpg', 1), (2, 'img2.jpg', 1), (3, 'img3.jpg', 1), (4, 'img4.jpg', 1), (5, 'img5.jpg', 1), 
--(6, 'img6.jpg', 1), (7, 'img7.jpg', 1), (8, 'img8.jpg', 1), (9, 'img9.jpg', 1), (10, 'img10.jpg', 1);

-- Remove the problematic constraint if it still exists
-- (Check your error message for the exact name if this one differs)

-- 1. Remove the index if it already exists
--IF EXISTS (SELECT * FROM sys.indexes WHERE name = 'UIX_Customer_UserId' AND object_id = OBJECT_ID('Customer'))
--BEGIN
--    DROP INDEX UIX_Customer_UserId ON Customer;
--END

---- 2. Create the Filtered Unique Index
---- This allows multiple NULLs (Guests) but ensures UserIDs are unique
--CREATE UNIQUE INDEX UIX_Customer_UserId 
--ON Customer(user_id) 
--WHERE user_id IS NOT NULL;

--SELECT 
--    C.customer_id, 
--    C.customer_name, 
--    ISNULL(U.username, 'GUEST') AS Account_Status,
--    C.email,
--    C.skin_type
--FROM Customer C
--LEFT JOIN [User] U ON C.user_id = U.user_id;


-- 1. Clear existing data in reverse order of dependencies
--DELETE FROM Cart_Item;
--DELETE FROM Cart;
--DELETE FROM Customer;

---- 2. Reset the ID counters to 0 (so the next insert starts at 1)
--DBCC CHECKIDENT ('Customer', RESEED, 0);
--DBCC CHECKIDENT ('Cart', RESEED, 0);

---- 3. Re-insert Customers (Generates IDs 1 through 10)
--INSERT INTO Customer (user_id, customer_name, email, skin_type) VALUES 
--(2, 'John Doe', 'john@gmail.com', 'Oily'),
--(7, 'Alice Wong', 'alice@yahoo.com', 'Dry'),
--(8, 'Bob Miller', 'bob@outlook.com', 'Combination'),
--(NULL, 'Sarah Green', 'sarah@me.com', 'Sensitive'),
--(NULL, 'Mike Ross', 'mike@law.com', 'Normal'),
--(NULL, 'Rachel Zane', 'rachel@law.com', 'Dry'),
--(NULL, 'Donna Paulsen', 'donna@pearson.com', 'Combination'),
--(NULL, 'Louis Litt', 'louis@mud.com', 'Oily'),
--(NULL, 'Harvey Specter', 'harvey@suits.com', 'Normal'),
--(NULL, 'Jessica Pearson', 'jessica@boss.com', 'Sensitive');

---- 4. Insert Carts (Now mapping perfectly to Customer IDs 1-10)
--INSERT INTO Cart (customer_id) VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);

---- 5. Insert Cart Items (Ensure you have run your Product_Variation inserts first!)
--INSERT INTO Cart_Item (cart_id, variant_id, quantity) VALUES 
--(1, 1, 1), (2, 3, 2), (3, 5, 1), (4, 7, 1), (5, 9, 1), 
--(6, 2, 1), (7, 4, 3), (8, 6, 1), (9, 8, 2), (10, 10, 1);

---- PROMOTION
--INSERT INTO Promotion (promo_code, discount_percentage) VALUES 
--('SAVE10', 10.0), ('WELCOME', 15.0), ('SUMMER20', 20.0), ('GLOWUP', 5.0), ('BFF', 25.0),
--('FREESHIP', 0.0), ('FLASH', 30.0), ('HOLIDAY', 12.0), ('STUFF', 8.0), ('BIGSALE', 50.0);

-- ORDER & ORDER ITEMS
--INSERT INTO [Order] (customer_id, total_amount, order_status) VALUES 
--(1, 25.00, 'Shipped'), (2, 36.00, 'Delivered'), (3, 35.00, 'Processing'), (4, 35.00, 'Pending'), (5, 110.00, 'Cancelled'),
--(6, 25.00, 'Shipped'), (7, 54.00, 'Delivered'), (8, 12.00, 'Processing'), (9, 40.00, 'Shipped'), (10, 50.00, 'Delivered');

--INSERT INTO Order_Item (order_id, variant_id, quantity, subtotal) VALUES 
--(1, 1, 1, 25.00), (2, 3, 2, 36.00), (3, 5, 1, 35.00), (4, 6, 1, 35.00), (5, 9, 1, 110.00),
--(6, 2, 1, 25.00), (7, 4, 3, 54.00), (8, 8, 1, 12.00), (9, 8, 2, 40.00), (10, 10, 1, 50.00);

---- PAYMENT
--INSERT INTO Payment (order_id, payment_method, amount_paid, payment_status) VALUES 
--(1, 'Credit Card', 25.00, 'Completed'), (2, 'PayPal', 36.00, 'Completed'), (3, 'Debit Card', 35.00, 'Completed'),
--(4, 'Credit Card', 35.00, 'Completed'), (5, 'PayPal', 0.00, 'Failed'), (6, 'Apple Pay', 25.00, 'Completed'),
--(7, 'Credit Card', 54.00, 'Completed'), (8, 'Credit Card', 12.00, 'Completed'), (9, 'Debit Card', 40.00, 'Completed'),
--(10, 'PayPal', 50.00, 'Completed');

---- SHIPMENT
--INSERT INTO Shipment (order_id, tracking_number, carrier_name, delivery_status) VALUES 
--(1, 'TRK001', 'FedEx', 'In Transit'), (2, 'TRK002', 'UPS', 'Delivered'), (6, 'TRK003', 'FedEx', 'Shipped'),
--(7, 'TRK004', 'DHL', 'Delivered'), (9, 'TRK005', 'UPS', 'Shipped'), (3, 'TRK006', 'DHL', 'Pending'),
--(4, 'TRK007', 'FedEx', 'Pending'), (8, 'TRK008', 'UPS', 'Processing'), (10, 'TRK009', 'DHL', 'Delivered'),
--(2, 'TRK010', 'FedEx', 'Delivered');

-- REVIEW
--INSERT INTO Review (customer_id, variant_id, rating, comment) VALUES 
--(1, 1, 5, 'Amazing glow!'), (2, 3, 4, 'Very pigmented.'), (3, 5, 5, 'Perfect match.'), (4, 7, 3, 'A bit drying.'),
--(5, 9, 5, 'Worth the price.'), (6, 2, 4, 'Lovely scent.'), (7, 4, 5, 'New favorite lip.'), (8, 6, 2, 'Broken on arrival.'),
--(9, 8, 4, 'Good spray.'), (10, 10, 5, 'Colors are insane!');

-- WISHLIST & ITEMS
--INSERT INTO Wishlist (customer_id, wishlist_name) VALUES 
--(1, 'Bday List'), (2, 'Daily Needs'), (3, 'Wedding'), (4, 'Summer'), (5, 'Skincare'), 
--(6, 'Makeup'), (7, 'Gifts'), (8, 'Essentials'), (9, 'Later'), (10, 'Wish');
--INSERT INTO Wishlist_Item (wishlist_id, variant_id) VALUES 
--(1, 2), (2, 4), (3, 6), (4, 8), (5, 10), (6, 1), (7, 3), (8, 5), (9, 7), (10, 9);

-- AUDIT
INSERT INTO Audit (user_id, action, table_name) VALUES 
(1, 'INSERT', 'Product'), (1, 'UPDATE', 'Inventory'), (2, 'LOGIN', 'User'), (4, 'DELETE', 'Cart_Item'), (1, 'UPDATE', 'Order'),
(5, 'INSERT', 'Review'), (1, 'INSERT', 'User'), (4, 'UPDATE', 'Product'), (9, 'INSERT', 'Promotion'), (10, 'UPDATE', 'Shipment');


