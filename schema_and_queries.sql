DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    category_id INT NOT NULL REFERENCES categories(id)
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_id INT NOT NULL REFERENCES orders(id),
    product_id INT NOT NULL REFERENCES products(id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO categories (name) values
	('peripherals'),
	('accessories'),
	('components');
	
select * from categories ;

INSERT INTO products (name, price, stock, category_id) values
	('Wireless Mouse',      390.00,  25, 1),
    ('Mechanical Keyboard', 1290.00, 10, 1),
    ('USB-C Hub',           590.00,   0, 2),
    ('Laptop Stand',        450.00,  15, 2),
    ('SSD 1TB',             2490.00,  8, 3),
    ('RAM 16GB',            1790.00, 12, 3);

SELECT * FROM products;

INSERT INTO customers  (name, email) values
	('Somchai', 'somchai@example.com'),
    ('Malee',   'malee@example.com'),
    ('Anan',    'anan@example.com');

select *from customers ;

INSERT INTO orders (customer_id) values (1),(2) ;

select *from orders ;

INSERT INTO order_items (order_id ,product_id,quantity,unit_price) values 
	(1, 1, 2, 390.00),
	(1,2,1,1290.00),
	(1,3,1,590.00),
	(2,5,1,2490.00),
	(2,6,2,1790.00);
	
select *from order_items ;

update products
set price = 420.00
where id = 1 ;

select id, name,price from products where id = 1 ;

--delete from categories where id = 1 ;


--ข้อที่ 1 : inner join + order by
select p.name as product , p.price , c.name as category
from products p 
inner join categories c on c.id = p.category_id 
order by p.price desc ;

--ข้อที่ 2 : JOIN 3 ตาราง + SUM + GROUP BY 
select o.id as order_id, c.name as customer , sum (oi.quantity * oi.unit_price) as order_total
from orders o
join customers c on c.id = o.customer_id 
join order_items oi on oi.order_id = o.id
group by o.id , c.name 
order by o.id;

insert into categories (name) values ('Furniture') ;

--ข้อที่ 3 : เพิ่มหมวดว่าง + LEFT JOIN + GROUP BY
select c.name as category , count(p.id) as product_count
from categories c 
left join products p on p.category_id = c.id 
group by c.name 
order by c.name ;

--เทียบ inner join 
--select c.name as category , count(p.id) as product_count
--from categories c 
--inner join products p on p.category_id = c.id 
--group by c.name 
--order by c.name ;

delete from categories where name = 'Furniture';






