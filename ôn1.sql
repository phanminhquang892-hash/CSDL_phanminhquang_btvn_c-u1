create database minimart;
use minimart;

-- tạo bảng customers
create table customers(
	id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) not null unique,
    address varchar(100),
    customer_type varchar(10) not null
);

-- tạo bảng products
create table products(
	id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(50) not null,
    price decimal(10,2) not null,
    stock int not null
);

-- tạo bảng orders
create table orders(
	id int primary key auto_increment,
    customer_id int,
    order_date date not null,
    status varchar(20) not null,
    foreign key (customer_id) references customers(id)
);

-- tạo bảng order_details
create table order_details(
	id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int not null,
    total_price decimal(10,2) not null,
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

-- thêm dữ liệu customers (7 khách, có vip và có người chưa mua)
insert into customers(full_name, phone, address, customer_type) 
values
('nguyen van a','0901111111','ha noi','vip'),
('tran thi b','0902222222','hcm','normal'),
('le van c','0903333333','da nang','vip'),
('pham thi d','0904444444','ha noi','normal'),
('vu van e','0905555555','can tho','normal'),
('nguyen thi f','0906666666','hcm','normal'),
('do van g','0907777777','ha noi','normal');

-- thêm dữ liệu products (10 sp, 3 danh mục, có 1 sp hết hàng)
insert into products(product_name, category, price, stock) 
values
('coca cola','nuoc giai khat',15000,50),
('pepsi','nuoc giai khat',14000,40),
('7up','nuoc giai khat',13000,0),
('banh mi','thuc pham',10000,100),
('mi tom','thuc pham',5000,200),
('sua tuoi','do uong',30000,60),
('tra sua','do uong',25000,30),
('nuoc cam','nuoc giai khat',20000,20),
('banh quy','thuc pham',22000,80),
('nuoc suoi','nuoc giai khat',10000,90);

-- thêm dữ liệu orders (5 đơn, có 1 cancelled)
insert into orders(customer_id, order_date, status) 
values
(1,'2025-05-01','completed'),
(2,'2025-05-02','completed'),
(3,'2025-05-03','cancelled'),
(1,'2025-05-04','completed'),
(4,'2025-05-05','completed');

-- thêm dữ liệu order_details (12 dòng, mỗi đơn 2-3 sp)
insert into order_details(order_id, product_id, quantity, total_price) 
values
(1,1,2,30000),
(1,4,3,30000),
(2,2,1,14000),
(2,5,5,25000),
(3,3,2,26000),
(3,6,1,30000),
(4,1,5,75000),
(4,7,2,50000),
(4,8,1,20000),
(5,9,2,44000),
(5,10,3,30000),
(5,4,1,10000);

-- trừ 5 sản phẩm id = 1
update products
set stock = stock - 5
where id = 1;