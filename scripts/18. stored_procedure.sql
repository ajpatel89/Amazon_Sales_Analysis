/* 
Stored Procedure
- Create a function as soon as the product is sold, the same quantity should reduce from the inventory table. 
- After adding any sales records, it should update the stock in the inventory table, based on the product and qty purchased. 
*/

CREATE OR REPLACE PROCEDURE add_sales
(
    p_order_id INT,
    p_order_date INT,
    p_customer_id INT,
    p_seller_id INT,
    p_order_item_id INT,
    p_product_id INT,
    p_quantity INT
)
LANGUAGE plpgsql
AS $$
DECLARE 
    v_count INT;
    v_price FLOAT;
    v_product VARCHAR(50);
BEGIN 
    -- Check product details and price
    SELECT 
        price, 
        product_name
    INTO
        v_price, 
        v_product
    FROM 
        products 
    WHERE 
        product_id = p_product_id;
    
    -- Check if sufficient stock is available in inventory
    SELECT
        COUNT(*)
    INTO
        v_count
    FROM
        inventory
    WHERE
        product_id = p_product_id 
        AND stock >= p_quantity;

    IF v_count > 0 THEN
        -- Insert into orders table
        INSERT INTO orders(order_id, order_date, customer_id, seller_id)
        VALUES
            (p_order_id, CURRENT_DATE, p_customer_id, p_seller_id);
        
        -- Insert into order_items table
        INSERT INTO order_items(order_item_id, order_id, product_id, quantity, price_per_unit, total_sales)
        VALUES
            (p_order_item_id, p_order_id, p_product_id, p_quantity, v_price, v_price * p_quantity);
        
        -- Update inventory stock
        UPDATE
            inventory
        SET
            stock = stock - p_quantity
        WHERE
            product_id = p_product_id;

        RAISE NOTICE 'Thank you, the product sale has been added and the inventory updated for: %', v_product;

    ELSE
        RAISE NOTICE 'The product is currently unavailable or stock is insufficient for: %', p_product_id;
    END IF;

END;
$$;
