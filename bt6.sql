CREATE OR REPLACE FUNCTION update_product_price(
    p_category_id INT, 
    p_increase_percent NUMERIC
) 
RETURNS VOID AS $$
DECLARE
    product_record RECORD; 
    new_price NUMERIC(10, 2); 
BEGIN
    -- Vòng lặp FOR để duyệt qua tất cả sản phẩm trong category_id đã cho
    FOR product_record IN 
        SELECT 
            product_id, 
            price 
        FROM 
            Products 
        WHERE 
            category_id = p_category_id 
    LOOP
        new_price := product_record.price * (1 + p_increase_percent / 100);
        
        UPDATE Products
        SET price = new_price
        WHERE product_id = product_record.product_id;
        
        RAISE NOTICE 'Updated Product ID %: Old Price %, New Price %', 
                     product_record.product_id, product_record.price, new_price;
    END LOOP;
END;
$$ LANGUAGE plpgsql;


SELECT update_product_price(1, 10);

SELECT * FROM Products 
WHERE category_id = 1;

SELECT * FROM Products ORDER BY category_id, price;