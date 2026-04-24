create database hackathon;
use hackathon;

create table Category (
	category_id varchar(10) primary key,
	category_name varchar(100) unique not null,
	description text not null
);

create table products (
	product_id VARCHAR(10) primary key,
	product_name VARCHAR(150) not null,
	price DECIMAL(10, 2),
	status VARCHAR(50) ,
	category_id VARCHAR(10),
    foreign key (category_id) references Category (category_id)
);

create table Orders (
	order_id int primary key auto_increment,
	order_date datetime,
	total_amount decimal(15,2),
	customer_name varchar(100) not null
);

create table Order_detail (
	detail_id INT primary key auto_increment,
	order_id INT ,
	product_id VARCHAR(10),
	quantity INT not null,
	subtotal DECIMAL(12, 2),
    foreign key (order_id) references Oders(order_id),
    foreign key (product_id) references products (product_id)
);

insert into Category(category_id,category_name,description)
values 	('C01','CoffeeAll', 'types of coffee beans and brews'),
		('C02','Tea & Fruit','Fresh fruit juices and tea'),
        ('C03','Bakery','Cakes and pastries');
        
insert into Product(product_id, product_name, price, status, category_id)
values 	('P001','Espresso','35000.00','Available','C01'),
		('P002','Matcha Latte','45000.00','Available','C02'),
        ('P003','Tiramisu','55000.00','Available','C03'),
        ('P004','Cold Brew','50000.00','Out of Stock','C01'),
        ('P005','Croissant','30000.00','Available','C03');
        
insert into Orders(order_id,order_date,total_amount,customer_name)
values 	('1','2025-01-01 08:30:00','80000.00','Mr. An'),
		('2','2025-01-01 09:15:00','45000.00','Ms. Hoa'),
		('3','2025-01-02 14:00:00','140000.00','Mr. Binh'),
		('4','2025-01-03 10:00:00','35000.00','Anonymous'),
        ('5','2025-01-03 11:20:00','90000.00','Ms. Lan');
        
insert into Order_detail(detail_id,order_id,product_id,quantity,subtotal)
values 	('1','1','P001','1','35000.00'),
		('2','2','P004','1','50000.00'),
		('3','3','P002','3','135000.00'),
		('4','4','P001','2','70000.00'),
		('5','5','P003','2','110000.00');

-- Chuyển trạng thái (status) của sản phẩm 'Cold Brew' sang 'Available'
update product
set status = 'Available'
where product_id = 'P004';

-- Tăng giá bán (price) thêm 10% cho tất cả các sản phẩm thuộc danh mục 'Bakery' (mã 'C03')
update product
set price = price * 1.1
where product_id = 'C03';

-- Xóa các chi tiết đơn hàng (order_details) có số lượng  bằng 0 hoặc tổng chi tiết đơn nhỏ hơn 50000
delete from Order_detail
where quantity = '0'
and subtotal < '50000';

-- phần 2
-- Liệt kê product_id, product_name, price của các sản phẩm có giá từ 40,000 trở lên và đang còn hàng (Available)
select product_id, product_name, price from products
where status = 'avaiable'
and price > '40000';

-- Lấy thông tin order_id, order_date, customer_name của các khách hàng có tên bắt đầu bằng chữ 'M'
select order_id, order_date, customer_name from Orders
where customer_name = 'M';

-- Hiển thị danh sách sản phẩm gồm: product_name, price. Sắp xếp theo giá giảm dần.
select product_name, price from products
order by price DESC;

-- Lấy 3 đơn hàng mới nhất (dựa vào order_date)
select order_id,order_date,total_amount,customer_name from Orders
order by order_date ASC
limit 3;

-- Hiển thị danh sách sản phẩm, bỏ qua 2 sản phẩm đầu tiên và lấy 3 sản phẩm tiếp theo.
select order_id,order_date,total_amount,customer_name from Orders
order by order_date DESC
limit 5;

-- phần 3
-- Hiển thị product_name, price và tên danh mục (category_name) của từng sản phẩm
SELECT p.product_name,
       p.price,
       c.category_name
FROM products p
INNER JOIN Category c
ON p.category_id = c.category_id;

-- Liệt kê tất cả danh mục và các sản phẩm thuộc danh mục đó. Hiển thị cả những danh mục chưa có sản phẩm nào
SELECT c.category_id,
       c.category_name,
       p.product_name
FROM Category c
LEFT JOIN products p
ON c.category_id = p.category_id;

-- Tính tổng doanh thu của quán theo từng ngày. 
SELECT DATE(order_date) AS order_day,
       SUM(total_amount) AS total_revenue
FROM Orders
GROUP BY DATE(order_date);

-- Thống kê những đơn hàng (order_id) có từ 2 loại sản phẩm khác nhau trở lên trong order_detail.
SELECT order_id,
       COUNT(DISTINCT product_id) AS total_products
FROM Order_detail
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;




        

