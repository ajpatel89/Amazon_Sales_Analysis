-- create category table

CREATE TABLE category (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- create customers table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name  VARCHAR(50),
    last_name   VARCHAR (50),
    state       VARCHAR(50),
    address     VARCHAR(50) DEFAULT('xxxx')
);

-- create sellers table

CREATE TABLE sellers (
    seller_id   INT PRIMARY KEY,
    seller_name VARCHAR(50),
    origin      VARCHAR(50)
);

-- create products table

CREATE TABLE products (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(50), 
    price        FLOAT, 
    cogs         FLOAT,
    category_id  INT, -- foreign key (fk)
    CONSTRAINT product_fk_category FOREIGN KEY (category_id) REFERENCES category(category_id) -- creates relationship with category table
);

-- create orders table

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT, --fk
    seller_id INT, -- fk
    order_status VARCHAR(50),
    CONSTRAINT orders_fk_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id), 
    CONSTRAINT orders_fk_sellers FOREIGN KEY (seller_id) REFERENCES sellers(seller_id) 
);

-- create order_items table

CREATE TABLE order_items (
    order_item_id  INT PRIMARY KEY,
    order_id       INT, -- fk
    product_id     INT, -- fk
    quantity       INT,
    price_per_unit FLOAT,
    CONSTRAINT order_items_fk_orders   FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    CONSTRAINT order_items_fk_products FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- create payments table

CREATE TABLE payments (
    payment_id     INT PRIMARY KEY,
    order_id       INT, --fk
    payment_date   DATE,
    payment_status VARCHAR(50), -- fk
    CONSTRAINT payments_fk_orders FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- create shipping table

CREATE TABLE shipping (
    shipping_id         INT PRIMARY KEY,
    order_id            INT, -- fk
    shipping_date       DATE,
    return_date         DATE,
    shipping_provider   VARCHAR(50),
    delivery_status     VARCHAR(50),
    CONSTRAINT shipping_fk_orders   FOREIGN KEY (order_id)   REFERENCES orders(order_id)
);

-- create inventory table

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT, -- fk
    stock INT,
    warehouse_id INT,
    last_stock_date DATE,
    CONSTRAINT inventory_fk_products FOREIGN KEY (product_id) REFERENCES products(product_id)
);