CREATE TABLE products (
    pro_id SERIAL PRIMARY KEY ,
    pro_name VARCHAR(100) NOT NULL ,
    pro_price DECIMAL(10, 2) NOT NULL ,
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION update_last_modified()
RETURNS TRIGGER AS $$
BEGIN
    NEW.last_modified := CURRENT_TIMESTAMP;
    RETURN NEW;
end;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER trg_update_last_modified
BEFORE UPDATE ON products
FOR EACH ROW
EXECUTE FUNCTION update_last_modified();

INSERT INTO products (pro_name , pro_price, last_modified) VALUES
    ('Áo sơ mi', 300000, CURRENT_TIMESTAMP),
    ('Giày thể thao', 800000, CURRENT_TIMESTAMP),
    ('Laptop Dell', 15000000, CURRENT_TIMESTAMP);

UPDATE products
SET pro_price = 850000
WHERE pro_id = 2;

SELECT * FROM products;