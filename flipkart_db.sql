create table products(
product_id serial primary key,
name varchar(100) not null,
sku_code char(8) unique not null,
price numeric (10,2) default 0 check (price >= 0 ),
stock_quantity int default 0 check (stock_quantity >= 0),
is_available boolean default TRUE,
category text not null ,
added_on  date default current_date,
last_update timestamp default now()
);

INSERT INTO products (name, sku_code, price , stock_quantity, is_available, category)
VALUES
('Wireless Mouse', 'WM123456', 699.99, 50, TRUE, 'Electronics'),
('Bluetooth Speaker', 'BS234567', 1499.00, 30, TRUE, 'Electronics'),
('Laptop Stand', 'LS345678', 799.50, 20, TRUE, 'Accessories'),
('USB-C Hub', 'UC456789', 1299.99, 15, TRUE, 'Accessories'),
('Notebook', 'NB567890', 99.99, 100, TRUE, 'Stationery'),
('Pen Set', 'PS678901', 199.00, 200, TRUE, 'Stationery'),
('Coffee Mug', 'CM789012', 299.00, 75, TRUE, 'Home & Kitchen'),
('LED Desk Lamp', 'DL890123', 899.00, 40, TRUE, 'Home & Kitchen'),
('Yoga Mat', 'YM901234', 499.00, 25, TRUE, 'Fitness'),
('Water Bottle', 'WB012345', 349.00, 60, TRUE, 'Fitness');

SELECT *FROM products;

select name,price from products;

select *from products
where category = 'Electronics';

select category from products
group by category;

select category,count(*) from products
group by category
having count(*) > 1;

select *from products
order by price desc;

select *from products
limit 3;

select name as Item_name ,price as Item_price
from products;

select Distinct category from products ;

select *from products
where category !='Electronics';

select *from products
where price <1000 and  category = 'Electronics';

select *from products
where price between 400 and 1000 ;

select *from products
where category = 'Electronics' or category ='Fitness'or category = 'Home&Kitchen';

select *from products where category in ('Electronics','Home & Kitchen','Fitness');

select * from products 
where sku_code like 'W%';

select * from products 
where sku_code like '%123%';

select * from products 
where sku_code like '_B%';

select *from products where not category = 'Electronics';

select  count(product_id) from products;

select sum(price) from products
where category ='Electronics' or category = 'Fitness';

select round(avg(price)) from products;

select min(price)from products;

select max(price)from products;

select*from products;

select name,price from products
where price = (select min (price )from products);

select avg(price) from products
where category in('Home & kitchen','Fitness');


select name,stock_quantity from products
where is_available = True and stock_quantity > 50 
and price !=299.00;

select category,max(price) as Max_price from products
group by category;

select distinct upper(category) as category_upper
from products
order by category_upper desc;

select *from products;

select substring(sku_code,1,2) from products;

select lower(substring(sku_code,1,2))as sku_code_lower from products;

select left(sku_code,2)from products;

select concat_ws(' ',name,category,sku_code) as product_with_category from products;

select name,replace(sku_code,left(sku_code,2),'GG' ) from products;


select name ,price,
case when (price > 1000) then 'Expensive'
	 when price  between 500 and 1000 then 'moderate'
	 else 'cheap'
End as price_tag from products;

alter table products
add column price_tag text;

update products
set price_tag 
case  
	when price > 1000 then 'Expensive'
	when price between 500 and 1000 then 'moderate'
	else 'cheap'
end;

select name,
case
	when is_available then 'in_stock'
	else 'out of stock'
end as availability_status
from products;

select name,
case
	when stock_quantity >100 then 'high stock'
	when stock_quantity between 30 and 100 then 'medium'
	else 'low stock'

end as stock_leve
from products;

