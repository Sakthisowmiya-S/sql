create database ecommerce
use ecommerce
create table customers(
customer_id int primary key auto_increment,
customer_name varchar(20) not null,
email varchar(50) unique,
phone_no varchar(15),
registeration_date date)

select * from customers

create table customer_address(
address_id int primary key auto_increment,
customer_id int,
address varchar(50),
city varchar(20),
state varchar(30),
pincode varchar(10),
foreign key(customer_id)references customers(customer_id))

select * from customer_address

create table customer_login (
    login_id int primary key auto_increment,
    customer_id int unique,
    username varchar(50) unique,
    password varchar(255),
    foreign key (customer_id) references customers(customer_id)
)

create table customer_profile (
    profile_id int primary key auto_increment,
    customer_id int,
    address_id int,
    gender varchar(10),
    dob date,
    foreign key (customer_id) references customers(customer_id),
    foreign key(address_id) references customer_address(address_id)
)
select * from customer_profile

create table categories (
    category_id int primary key auto_increment,
    category_name varchar(100)
)
select * from categories
create table brands (
    brand_id int primary key auto_increment,
    brand_name varchar(100)
)
select * from brands

create table products (
    product_id int primary key auto_increment,
    product_name varchar(150),
    category_id int,
    brand_id int,
    price decimal(10,2),
    foreign key (category_id) references categories(category_id),
    foreign key (brand_id) references brands(brand_id)
)
select * from products

create table product_images (
    image_id int primary key auto_increment,
    product_id int,
    image_url varchar(255),
    foreign key (product_id) references products(product_id)
    )
    select * from product_images
    
    create table product_details (
    detail_id int primary key auto_increment,
    product_id int,
    description text,
    weight decimal(5,2),
    color varchar(50),
    foreign key (product_id) references products(product_id)
)
    
    create table product_ratings (
    rating_id int primary key auto_increment,
    product_id int,
    customer_id int,
    rating int check (rating between 1 and 5),
    review text,
    foreign key (product_id) references products(product_id),
    foreign key (customer_id) references customers(customer_id)
)

create table cart (
    cart_id int primary key auto_increment,
    customer_id int,
    created_date date,
    foreign key (customer_id) references customers(customer_id)
)

create table cart_items (
    cart_item_id int primary key auto_increment,
    cart_id int,
    product_id int,
    quantity int not null,
    foreign key (cart_id) references cart(cart_id),
    foreign key (product_id) references products(product_id)
)

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
)

create table order_items (
    order_item_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int not null,
    price decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
)

create table order_status (
    status_id int primary key auto_increment,
    order_id int,
    status varchar(50),
    updated_date datetime,
    foreign key (order_id) references orders(order_id)
)

create table order_returns (
    return_id int primary key auto_increment,
    order_id int,
    reason varchar(255),
    return_date date,
    foreign key (order_id) references orders(order_id)
)
create table payment_methods (
    method_id int primary key auto_increment,
    method_name varchar(50)
)

create table payments (
    payment_id int primary key auto_increment,
    order_id int,
    method_id int,
    amount decimal(10,2),
    payment_date datetime,
    foreign key (order_id) references orders(order_id),
    foreign key (method_id) references payment_methods(method_id)
)

create table payment_status (
    payment_status_id int primary key auto_increment,
    payment_id int,
    status varchar(50),
    foreign key (payment_id) references payments(payment_id)
)

create table coupons (
    coupon_id int primary key auto_increment,
    coupon_code varchar(50) unique,
    discount_percentage decimal(5,2),
    expiry_date date
)

insert into customers(customer_name,email,phone_no,registeration_date) values
('Arun Kumar','arun.kumar@gmail.com','9876543210','2025-01-05'),
('Priya','priya.sharma@gmail.com','9876543211','2025-01-06'),
('Karthik Raj','karthik.raj@gmail.com','9876543212','2025-01-07'),
('Divya','divya.nair@gmail.com','9876543213','2025-01-08'),
('Rahul','rahul.verma@gmail.com','9876543214','2025-01-09'),
('Sneha','sneha.reddy@gmail.com','9876543215','2025-01-10'),
('Vikram','vikram.singh@gmail.com','9876543216','2025-01-11'),
('Anjali','anjali.gupta@gmail.com','9876543217','2025-01-12'),
('Suresh Kumar','suresh.kumar@gmail.com','9876543218','2025-01-13'),
('Meena Devi','meena.devi@gmail.com','9876543219','2025-01-14'),
('Ajay Patel','ajay.patel@gmail.com','9876543220','2025-01-15'),
('Pooja','pooja.sharma@gmail.com','9876543221','2025-01-16'),
('Ramesh Babu','ramesh.babu@gmail.com','9876543222','2025-01-17'),
('Keerthana','keerthana.s@gmail.com','9876543223','2025-01-18'),
('Manoj Kumar','manoj.kumar@gmail.com','9876543224','2025-01-19'),
('Deepika ','deepika.rao@gmail.com','9876543225','2025-01-20'),
('Naveen Kumar','naveen.kumar@gmail.com','9876543226','2025-01-21'),
('Lakshmi Priya','lakshmi.priya@gmail.com','9876543227','2025-01-22'),
('Harish Kumar','harish.kumar@gmail.com','9876543228','2025-01-23'),
('Aishwarya','aishwarya.r@gmail.com','9876543229','2025-01-24'),
('Balaji','balaji.m@gmail.com','9876543230','2025-01-25'),
('Nithya','nithya.k@gmail.com','9876543231','2025-01-26'),
('Sanjay Kumar','sanjay.kumar@gmail.com','9876543232','2025-01-27'),
('Kavya','kavya.reddy@gmail.com','9876543233','2025-01-28'),
('Prakash','prakash.s@gmail.com','9876543234','2025-01-29'),
('Swathi','swathi.n@gmail.com','9876543235','2025-01-30'),
('Gokul Raj','gokul.raj@gmail.com','9876543236','2025-02-01'),
('Rekha Devi','rekha.devi@gmail.com','9876543237','2025-02-02'),
('Dinesh Kumar','dinesh.kumar@gmail.com','9876543238','2025-02-03'),
('Varsha','varsha.m@gmail.com','9876543239','2025-02-04'),
('Senthil Kumar','senthil.kumar@gmail.com','9876543240','2025-02-05'),
('Monika','monika.s@gmail.com','9876543241','2025-02-06'),
('Ashok Kumar','ashok.kumar@gmail.com','9876543242','2025-02-07'),
('Yamini','yamini.r@gmail.com','9876543243','2025-02-08'),
('Saravanan','saravanan.p@gmail.com','9876543244','2025-02-09'),
('Gayathri','gayathri.v@gmail.com','9876543245','2025-02-10'),
('Mohan Raj','mohan.raj@gmail.com','9876543246','2025-02-11'),
('Preethi','preethi.k@gmail.com','9876543247','2025-02-12'),
('Arvind Kumar','arvind.kumar@gmail.com','9876543248','2025-02-13'),
('Shalini','shalini.s@gmail.com','9876543249','2025-02-14'),
('Vignesh','vignesh.r@gmail.com','9876543250','2025-02-15'),
('Janani','janani.m@gmail.com','9876543251','2025-02-16'),
('Sathish Kumar','sathish.kumar@gmail.com','9876543252','2025-02-17'),
('Bhavani','bhavani.r@gmail.com','9876543253','2025-02-18'),
('Kishore Kumar','kishore.kumar@gmail.com','9876543254','2025-02-19'),
('Ranjitha','ranjitha.s@gmail.com','9876543255','2025-02-20'),
('Praveen','praveen.k@gmail.com','9876543256','2025-02-21'),
('Hemalatha','hemalatha.m@gmail.com','9876543257','2025-02-22'),
('Arun Prasad','arun.prasad@gmail.com','9876543258','2025-02-23'),
('Nandhini','nandhini.r@gmail.com','9876543259','2025-02-24');
select * from customers

insert into customer_address(customer_id,address,city,state,pincode) values
(1,'12 Anna Nagar','Chennai','Tamil Nadu','600040'),
(2,'45 MG Road','Bangalore','Karnataka','560001'),
(3,'22 RS Puram','Coimbatore','Tamil Nadu','641002'),
(4,'10 KK Nagar','Madurai','Tamil Nadu','625020'),
(5,'78 Gandhi Road','Salem','Tamil Nadu','636001'),
(6,'15 Lake View','Hyderabad','Telangana','500001'),
(7,'32 Park Street','Kolkata','West Bengal','700001'),
(8,'54 Green Avenue','Mumbai','Maharashtra','400001'),
(9,'81 Nehru Street','Pune','Maharashtra','411001'),
(10,'20 Temple Road','Trichy','Tamil Nadu','620001'),
(11,'90 Market Road','Erode','Tamil Nadu','638001'),
(12,'11 School Street','Vellore','Tamil Nadu','632001'),
(13,'44 Main Road','Tirunelveli','Tamil Nadu','627001'),
(14,'27 Cross Street','Thoothukudi','Tamil Nadu','628001'),
(15,'61 Bus Stand Road','Karur','Tamil Nadu','639001'),
(16,'18 River View','Nagercoil','Tamil Nadu','629001'),
(17,'39 Garden Street','Dindigul','Tamil Nadu','624001'),
(18,'72 College Road','Namakkal','Tamil Nadu','637001'),
(19,'14 North Street','Cuddalore','Tamil Nadu','607001'),
(20,'88 South Road','Kanchipuram','Tamil Nadu','631501'),
(21,'25 East Avenue','Tanjore','Tamil Nadu','613001'),
(22,'67 West Street','Sivakasi','Tamil Nadu','626123'),
(23,'43 Temple View','Virudhunagar','Tamil Nadu','626001'),
(24,'55 Hill Road','Ooty','Tamil Nadu','643001'),
(25,'16 Railway Colony','Pollachi','Tamil Nadu','642001'),
(26,'31 Gandhi Nagar','Chennai','Tamil Nadu','600078'),
(27,'22 Lakshmi Nagar','Bangalore','Karnataka','560078'),
(28,'65 Raja Street','Coimbatore','Tamil Nadu','641012'),
(29,'40 New Colony','Madurai','Tamil Nadu','625014'),
(30,'77 VOC Road','Salem','Tamil Nadu','636007'),
(31,'18 Anna Street','Hyderabad','Telangana','500016'),
(32,'90 Park Avenue','Kolkata','West Bengal','700019'),
(33,'13 Rose Garden','Mumbai','Maharashtra','400050'),
(34,'42 Green Park','Pune','Maharashtra','411038'),
(35,'58 Lake Area','Trichy','Tamil Nadu','620018'),
(36,'24 Bharathi Street','Erode','Tamil Nadu','638003'),
(37,'36 Gandhi Colony','Vellore','Tamil Nadu','632009'),
(38,'71 Rajaji Road','Tirunelveli','Tamil Nadu','627006'),
(39,'15 Vinayagar Street','Thoothukudi','Tamil Nadu','628002'),
(40,'89 Main Bazaar','Karur','Tamil Nadu','639002'),
(41,'33 River Colony','Nagercoil','Tamil Nadu','629002'),
(42,'28 School Road','Dindigul','Tamil Nadu','624003'),
(43,'62 Market Street','Namakkal','Tamil Nadu','637002'),
(44,'10 Bus Stand Road','Cuddalore','Tamil Nadu','607002'),
(45,'83 Church Road','Kanchipuram','Tamil Nadu','631502'),
(46,'19 Beach Road','Tanjore','Tamil Nadu','613005'),
(47,'48 Station Road','Sivakasi','Tamil Nadu','626124'),
(48,'74 Lake View','Virudhunagar','Tamil Nadu','626002'),
(49,'26 Forest Road','Ooty','Tamil Nadu','643002'),
(50,'91 New Street','Pollachi','Tamil Nadu','642002');
select * from customer_address
delete from customer_address
order by customer_id
limit 50;

insert into  customer_login (username,password) values
('arunkumar','arun123'),('priyasharma','priya123'),
('karthikraj','karthik123'),('divyanair','divya123'),
('rahulverma','rahul123'),('snehareddy','sneha123'),
('vikramsingh','vikram123'),('anjaligupta','anjali123'),
('sureshkumar','suresh123'),('meenadevi','meena123'),
('ajaypatel','ajay123'),('poojasharma','pooja123'),
('rameshbabu','ramesh123'),('keerthanas','keerthi123'),
('manojkumar','manoj123'),('deepikarao','deepika123'),
('naveenkumar','naveen123'),('lakshmipriya','lakshmi123'),
('harishkumar','harish123'),('aishwaryar','aishu123'),
('balajim','balaji123'),('nithyak','nithya123'),
('sanjaykumar','sanjay123'),('kavyareddy','kavya123'),
('prakashs','prakash123'),('swathin','swathi123'),
('gokulraj','gokul123'),('rekhadevi','rekha123'),
('dineshkumar','dinesh123'),('varsham','varsha123'),
('senthilkumar','senthil123'),('monikas','monika123'),
('ashokkumar','ashok123'),('yaminir','yamini123'),
('saravananp','saravanan123'),('gayathriv','gayathri123'),
('mohanraj','mohan123'),('preethik','preethi123'),
('arvindkumar','arvind123'),('shalinis','shalini123'),
('vigneshr','vignesh123'),('jananim','janani123'),
('sathishkumar','sathish123'),('bhavanir','bhavani123'),
('kishorekumar','kishore123'),('ranjithas','ranjitha123'),
('praveenk','praveen123'),('hemalatham','hema123'),
('arunprasad','arunp123'),('nandhinir','nandhini123');

insert into customer_profile(customer_id,address_id,gender,dob) values
(1,51,'Male','2000-05-10'),(2,52,'Female','2001-08-15'),
(3,53,'Male','1999-12-20'),(4,54,'Female','2002-04-05'),(5,55,'Male','2000-09-25'),
(6,56,'Female','2001-03-18'),(7,57,'Male','1998-11-12'),(8,58,'Female','2000-07-21'),
(9,59,'Male','1999-06-14'),(10,60,'Female','2001-02-28'),(11,61,'Male','2000-08-09'),
(12,62,'Female','1999-05-11'),(13,63,'Male','1998-10-17'),(14,64,'Female','2002-01-08'),
(15,65,'Male','2000-04-22'),(16,66,'Female','2001-09-30'),(17,67,'Male','1999-03-15'),
(18,68,'Female','2000-12-01'),(19,69,'Male','1998-07-19'),(20,70,'Female','2001-06-23'),
(21,71,'Male','1999-01-10'),(22,72,'Female','2000-11-25'),(23,73,'Male','1998-05-06'),
(24,74,'Female','2002-02-14'),(25,75,'Male','1999-08-18'),(26,76,'Female','2001-07-07'),
(27,77,'Male','2000-10-20'),(28,78,'Female','1999-09-13'),(29,79,'Male','1998-04-28'),
(30,80,'Female','2002-03-09'),(31,81,'Male','2000-01-27'),(32,82,'Female','2001-12-12'),
(33,83,'Male','1999-07-05'),(34,84,'Female','2000-06-16'),(35,85,'Male','1998-09-29'),
(36,86,'Female','2002-05-08'),(37,87,'Male','2000-02-11'),(38,88,'Female','2001-10-24'),
(39,89,'Male','1999-11-03'),(40,90,'Female','2000-03-17'),(41,91,'Male','1998-12-26'),
(42,92,'Female','2002-06-04'),(43,93,'Male','2000-05-19'),(44,94,'Female','2001-01-31'),
(45,95,'Male','1999-02-22'),(46,96,'Female','2000-08-07'),(47,97,'Male','1998-06-15'),
(48,98,'Female','2002-07-20'),(49,99,'Male','2000-09-02'),(50,100,'Female','2001-04-13');
delete  from customer_profile 
select * from customer_profile

insert into categories(category_name) values
('Electronics'),('Mobiles'),('Laptops'),('Fashion'),
('Men Clothing'),('Women Clothing'),('Footwear'),
('Books'),('Home Appliances'),
('Furniture'),('Beauty Products'),
('Sports'),('Toys'),('Groceries'),('Watches');

insert into brands(brand_name) values
('Samsung'),('Apple'),('Sony'),('Dell'),
('HP'),('Lenovo'),('Asus'),('Nike'),
('Adidas'),('Puma'),('Reebok'),('Boat'),('JBL'),
('LG'),('Whirlpool'),('Philips'),('Titan'),
('Fastrack'),('Himalaya'),('Mamaearth');
select * from categories
select * from brands

insert into products(category_id,brand_id,product_name,price) values
(2,1,'Samsung Galaxy S24',75000),(2,2,'iPhone 15',80000),
(1,3,'Sony Headphones',3500),(1,4,'Dell Inspiron 15',55000),(3,5,'HP Pavilion',60000),
(1,6,'Lenovo IdeaPad',52000),(3,7,'Asus VivoBook',50000),(7,8,'Nike Running Shoes',4500),
(12,9,'Adidas Sports Shoes',4200),(7,10,'Puma Sneakers',3800),(12,11,'Reebok Training Shoes',4000),
(15,12,'Boat Rockerz 255',1500),(1,13,'JBL Flip Speaker',5500),(9,14,'LG Smart TV 43',35000),
(9,15,'Whirlpool Refrigerator',28000),(11,16,'Philips Trimmer',1800),(15,17,'Titan Analog Watch',3200),
(15,18,'Fastrack Smart Watch',4500),(11,19,'Himalaya Face Wash',250),(11,20,'Mamaearth Shampoo',399),
(9,1,'Samsung Smart TV 55',55000),(15,2,'Apple Watch SE',29999),(1,3,'Sony Soundbar',12000),
(3,4,'Dell Gaming Laptop',85000),(1,5,'HP DeskJet Printer',7500),(1,6,'Lenovo Tab M10',18000),
(1,7,'Asus Gaming Monitor',22000),(5,8,'Nike T-Shirt',1200),(5,9,'Adidas Hoodie',2500),
(6,10,'Puma Track Pant',1800),(4,11,'Reebok Gym Bag',1400),(1,12,'Boat Airdopes',2200),
(1,13,'JBL Earbuds',3200),(9,14,'LG Washing Machine',26000),(9,15,'Whirlpool Microwave',9000),
(11,16,'Philips Hair Dryer',1500),(15,17,'Titan Women Watch',2800),(4,18,'Fastrack Backpack',1800),
(11,19,'Himalaya Neem Soap',120),(11,20,'Mamaearth Face Cream',450),(2,1,'Samsung Tablet',25000),
(1,2,'iPhone Charger',1999),(1,3,'Sony Camera',45000),(1,4,'Dell Keyboard',1200),
(1,5,'HP Wireless Mouse',800),(4,6,'Lenovo Laptop Bag',1500),(1,7,'Asus Router',3500),
(4,8,'Nike Cap',700),(12,9,'Adidas Football',1200),(9,10,'Puma Water Bottle',600);
delete from products
select * from products

insert into product_images(product_id,image_url) values
(51,'samsung_s24.jpg'),(52,'iphone15.jpg'),(53,'sony_headphones.jpg'),(54,'dell_inspiron15.jpg'),
(55,'hp_pavilion.jpg'),(56,'lenovo_ideapad.jpg'),(57,'asus_vivobook.jpg'),(58,'nike_shoes.jpg'),(59,'adidas_shoes.jpg'),
(60,'puma_sneakers.jpg'),(61,'reebok_shoes.jpg'),(62,'boat_rockerz.jpg'),(63,'jbl_flip.jpg'),(64,'lg_tv.jpg'),
(65,'whirlpool_fridge.jpg'),(66,'philips_trimmer.jpg'),(67,'titan_watch.jpg'),(68,'fastrack_watch.jpg'),
(69,'himalaya_facewash.jpg'),(70,'mamaearth_shampoo.jpg'),(71,'samsung_tv55.jpg'),(72,'apple_watch.jpg'),
(73,'sony_soundbar.jpg'),(74,'dell_gaming_laptop.jpg'),(75,'hp_printer.jpg'),(76,'lenovo_tab.jpg'),
(77,'asus_monitor.jpg'),(78,'nike_tshirt.jpg'),(79,'adidas_hoodie.jpg'),(80,'puma_trackpant.jpg'),
(81,'reebok_bag.jpg'),(82,'boat_airdopes.jpg'),(83,'jbl_earbuds.jpg'),(84,'lg_washing_machine.jpg'),
(85,'whirlpool_microwave.jpg'),(86,'philips_hair_dryer.jpg'),(87,'titan_women_watch.jpg'),(88,'fastrack_backpack.jpg'),
(89,'himalaya_soap.jpg'),(90,'mamaearth_facecream.jpg'),(91,'samsung_tablet.jpg'),(92,'iphone_charger.jpg'),
(93,'sony_camera.jpg'),(94,'dell_keyboard.jpg'),(95,'hp_mouse.jpg'),(96,'lenovo_bag.jpg'),
(97,'asus_router.jpg'),(98,'nike_cap.jpg'),(99,'adidas_football.jpg'),(100,'puma_bottle.jpg');
select * from product_images
delete from product_images

insert into product_details(product_id,description,weight,color) values
(51,'Samsung Smartphone',0.20,'Black'),(52,'Apple Smartphone',0.18,'Blue'),(53,'Wireless Headphones',0.30,'Black'),(54,'Dell Laptop',1.80,'Silver'),
(55,'HP Laptop',1.90,'Gray'),(56,'Lenovo Laptop',1.75,'Blue'),(57,'Asus Laptop',1.70,'Black'),(58,'Running Shoes',0.75,'White'),
(59,'Sports Shoes',0.80,'Black'),(60,'Sneakers',0.85,'Red'),(61,'Training Shoes',0.78,'Blue'),(62,'Bluetooth Earphones',0.10,'Black'),
(63,'Portable Speaker',0.60,'Red'),(64,'Smart Television',8.50,'Black'),(65,'Refrigerator',45.00,'Silver'),(66,'Electric Trimmer',0.25,'Black'),
(67,'Analog Watch',0.15,'Brown'),(68,'Smart Watch',0.12,'Black'),(69,'Face Wash',0.20,'Green'),(70,'Shampoo',0.35,'White'),
(71,'LED Television',10.00,'Black'),(72,'Smart Watch',0.14,'Blue'),(73,'Sound Bar',2.50,'Black'),(74,'Gaming Laptop',2.20,'Black'),
(75,'Inkjet Printer',4.50,'White'),(76,'Android Tablet',0.50,'Gray'),(77,'Gaming Monitor',5.00,'Black'),(78,'Cotton T-Shirt',0.25,'White'),
(79,'Hoodie',0.60,'Black'),(80,'Track Pant',0.40,'Blue'),(81,'Gym Bag',0.70,'Black'),(82,'Wireless Earbuds',0.08,'White'),
(83,'Bluetooth Earbuds',0.09,'Black'),(84,'Washing Machine',30.00,'Silver'),(85,'Microwave Oven',12.00,'Black'),(86,'Hair Dryer',0.50,'Pink'),
(87,'Women Watch',0.12,'Gold'),(88,'Backpack',0.90,'Gray'),(89,'Neem Soap',0.10,'Green'),(90,'Face Cream',0.15,'White'),(91,'Android Tablet',0.55,'Silver'),
(92,'Mobile Charger',0.08,'White'),(93,'Digital Camera',0.70,'Black'),(94,'Computer Keyboard',0.65,'Black'),(95,'Wireless Mouse',0.12,'Black'),
(96,'Laptop Bag',0.85,'Blue'),(97,'WiFi Router',0.40,'White'),(98,'Sports Cap',0.10,'Black'),(99,'Football',0.45,'White'),(100,'Water Bottle',0.30,'Blue');
select * from  product_details
-- delete from  product_details

insert into product_ratings(product_id,customer_id,rating,review) values
(51,1,5,'Excellent product'),(52,2,4,'Very good quality'),
(53,3,5,'Worth the price'),(54,4,3,'Average performance'),(55,5,4,'Good value for money'),
(56,6,5,'Highly recommended'),(57,7,4,'Nice design'),(58,8,3,'Can be improved'),
(59,9,5,'Outstanding quality'),(60,10,4,'Satisfied with purchase'),(61,11,5,'Amazing product'),
(62,12,4,'Works as expected'),(63,13,3,'Average experience'),(64,14,5,'Excellent build quality'),
(65,15,4,'Good product'),(66,16,5,'Best in this range'),(67,17,4,'Very useful'),
(68,18,3,'Okay for the price'),(69,19,5,'Fantastic purchase'),(70,20,4,'Happy with product'),
(71,21,5,'Superb quality'),(72,22,4,'Good packaging'),(73,23,5,'Loved it'),
(74,24,3,'Not bad'),(75,25,4,'Nice performance'),(76,26,5,'Great value'),
(77,27,4,'Good features'),(78,28,5,'Excellent choice'),(79,29,3,'Average quality'),
(80,30,4,'Pretty good'),(81,31,5,'Highly satisfied'),(82,32,4,'Reliable product'),
(83,33,5,'Perfect purchase'),(84,34,3,'Needs improvement'),(85,35,4,'Good experience'),
(86,36,5,'Excellent service'),(87,37,4,'Nice product'),(88,38,5,'Very impressive'),
(89,39,3,'Decent quality'),(90,40,4,'Worth buying'),(91,41,5,'Top quality'),
(92,42,4,'Met expectations'),(93,43,5,'Five stars'),(94,44,3,'Fair product'),
(95,45,4,'Good overall'),(96,46,5,'Outstanding'),(97,47,4,'Recommended'),
(98,48,5,'Excellent performance'),(99,49,4,'Good quality'),(100,50,5,'Very happy with purchase');
select * from product_ratings
delete from product_ratings

insert into cart(customer_id,created_date) values
(1,'2025-01-01'),(2,'2025-01-02'),
(3,'2025-01-03'),(4,'2025-01-04'),(5,'2025-01-05'),
(6,'2025-01-06'),(7,'2025-01-07'),(8,'2025-01-08'),
(9,'2025-01-09'),(10,'2025-01-10'),(11,'2025-01-11'),
(12,'2025-01-12'),(13,'2025-01-13'),(14,'2025-01-14'),
(15,'2025-01-15'),(16,'2025-01-16'),(17,'2025-01-17'),
(18,'2025-01-18'),(19,'2025-01-19'),(20,'2025-01-20'),
(21,'2025-01-21'),(22,'2025-01-22'),(23,'2025-01-23'),
(24,'2025-01-24'),(25,'2025-01-25'),(26,'2025-01-26'),
(27,'2025-01-27'),(28,'2025-01-28'),(29,'2025-01-29'),
(30,'2025-01-30'),(31,'2025-02-01'),(32,'2025-02-02'),
(33,'2025-02-03'),(34,'2025-02-04'),(35,'2025-02-05'),
(36,'2025-02-06'),(37,'2025-02-07'),(38,'2025-02-08'),
(39,'2025-02-09'),(40,'2025-02-10'),(41,'2025-02-11'),
(42,'2025-02-12'),(43,'2025-02-13'),(44,'2025-02-14'),
(45,'2025-02-15'),(46,'2025-02-16'),(47,'2025-02-17'),
(48,'2025-02-18'),(49,'2025-02-19'),(50,'2025-02-20');
delete from cart

select * from cart

insert into orders(customer_id,order_date,total_amount) values
('2025-01-05',75000),('2025-01-06',80000),
('2025-01-07',3500),('2025-01-08',55000),('2025-01-09',60000),
('2025-01-10',52000),('2025-01-11',50000),('2025-01-12',4500),
('2025-01-13',4200),('2025-01-14',3800),('2025-01-15',4000),
('2025-01-16',1500),('2025-01-17',5500),('2025-01-18',35000),
('2025-01-19',28000),('2025-01-20',1800),('2025-01-21',3200),
('2025-01-22',4500),('2025-01-23',250),('2025-01-24',399),
('2025-01-25',55000),('2025-01-26',29999),('2025-01-27',12000),
('2025-01-28',85000),('2025-01-29',7500),('2025-01-30',18000),
('2025-02-01',22000),('2025-02-02',1200),('2025-02-03',2500),
('2025-02-04',1800),('2025-02-05',1400),('2025-02-06',2200),
('2025-02-07',3200),('2025-02-08',26000),('2025-02-09',9000),
('2025-02-10',1500),('2025-02-11',2800),('2025-02-12',1800),
('2025-02-13',120),('2025-02-14',450),('2025-02-15',25000),
('2025-02-16',1999),('2025-02-17',45000),('2025-02-18',1200),
('2025-02-19',800),('2025-02-20',1500),('2025-02-21',3500),
('2025-02-22',700),('2025-02-23',1200),('2025-02-24',600);
select * from orders

update orders set customer_id = 1 where order_id between 1 and 5;
update orders set customer_id = 2 where order_id between 6 and 10;
update orders set customer_id = 3 where order_id between 11 and 15;
update orders set customer_id = 4 where order_id between 16 and 20;
update orders set customer_id = 5 where order_id between 21 and 25;
update orders set customer_id = 6 where order_id between 26 and 30;
update orders set customer_id = 7 where order_id between 31 and 35;
update orders set customer_id = 8 where order_id between 36 and 40;
update orders set customer_id = 9 where order_id between 41 and 45;
update orders set customer_id = 10 where order_id between 46 and 50;
update orders set customer_id = 11 where order_id between 50 and 60;
update orders set customer_id = 12 where order_id between 65 and 75;
update orders set customer_id = 13 where order_id between 60 and 65;
update orders set customer_id = 15 where order_id between 75 and 85;
update orders set customer_id = 22 where order_id between 85 and 95;
update orders set customer_id = 46 where order_id between 95 and 100;
select * from orders

insert into order_items(quantity,price) values
(1,75000),(1,80000),
(2,3500),(1,55000),(1,60000),
(2,52000),(1,50000),(3,4500),
(1,4200),(2,3800),(1,4000),
(2,1500),(1,5500),(1,35000),
(1,28000),(2,1800),(1,3200),
(1,4500),(3,250),(2,399),
(1,55000),(1,29999),(2,12000),
(1,85000),(1,7500),(2,18000),
(1,22000),(3,1200),(2,2500),
(1,1800),(2,1400),(1,2200),
(2,3200),(1,26000),(1,9000),
(2,1500),(1,2800),(3,1800),
(2,120),(1,450),(1,25000),
(2,1999),(1,45000),(3,1200),
(2,800),(1,1500),(2,3500),
(1,700),(2,1200),(1,600);

insert into order_status(status,updated_date) values
('Pending','2025-01-01'),('Confirmed','2025-01-02'),
('Packed','2025-01-03'),('Shipped','2025-01-04'),('Delivered','2025-01-05'),
('Pending','2025-01-06'),('Confirmed','2025-01-07'),('Packed','2025-01-08'),
('Shipped','2025-01-09'),('Delivered','2025-01-10'),('Cancelled','2025-01-11'),
('Pending','2025-01-12'),('Confirmed','2025-01-13'),('Packed','2025-01-14'),
('Delivered','2025-01-15'),('Pending','2025-01-16'),('Confirmed','2025-01-17'),
('Shipped','2025-01-18'),('Delivered','2025-01-19'),('Returned','2025-01-20'),
('Pending','2025-01-21'),('Confirmed','2025-01-22'),('Packed','2025-01-23'),
('Shipped','2025-01-24'),('Delivered','2025-01-25'),('Pending','2025-01-26'),
('Cancelled','2025-01-27'),('Confirmed','2025-01-28'),('Packed','2025-01-29'),
('Delivered','2025-01-30'),('Pending','2025-02-01'),('Confirmed','2025-02-02'),
('Packed','2025-02-03'),('Shipped','2025-02-04'),('Delivered','2025-02-05'),
('Returned','2025-02-06'),('Pending','2025-02-07'),('Confirmed','2025-02-08'),
('Packed','2025-02-09'),('Shipped','2025-02-10'),('Delivered','2025-02-11'),
('Pending','2025-02-12'),('Confirmed','2025-02-13'),('Cancelled','2025-02-14'),
('Packed','2025-02-15'),('Shipped','2025-02-16'),('Delivered','2025-02-17'),
('Returned','2025-02-18'),('Refunded','2025-02-19'),('Delivered','2025-02-20');

insert into order_returns(reason,return_date) values
('Damaged Product','2025-01-05'),('Wrong Product Delivered','2025-01-06'),
('Size Issue','2025-01-07'),('Quality Not Satisfactory','2025-01-08'),
('Product Not Required','2025-01-09'),('Duplicate Order','2025-01-10'),
('Late Delivery','2025-01-11'),('Missing Accessories','2025-01-12'),
('Defective Product','2025-01-13'),('Changed Mind','2025-01-14'),
('Damaged Product','2025-01-15'),('Wrong Product Delivered','2025-01-16'),
('Size Issue','2025-01-17'),('Quality Not Satisfactory','2025-01-18'),
('Product Not Required','2025-01-19'),('Duplicate Order','2025-01-20'),
('Late Delivery','2025-01-21'),('Missing Accessories','2025-01-22'),
('Defective Product','2025-01-23'),('Changed Mind','2025-01-24'),
('Damaged Product','2025-01-25'),('Wrong Product Delivered','2025-01-26'),
('Size Issue','2025-01-27'),('Quality Not Satisfactory','2025-01-28'),
('Product Not Required','2025-01-29'),('Duplicate Order','2025-01-30'),
('Late Delivery','2025-02-01'),('Missing Accessories','2025-02-02'),
('Defective Product','2025-02-03'),('Changed Mind','2025-02-04'),
('Damaged Product','2025-02-05'),('Wrong Product Delivered','2025-02-06'),
('Size Issue','2025-02-07'),('Quality Not Satisfactory','2025-02-08'),
('Product Not Required','2025-02-09'),('Duplicate Order','2025-02-10'),
('Late Delivery','2025-02-11'),('Missing Accessories','2025-02-12'),
('Defective Product','2025-02-13'),('Changed Mind','2025-02-14'),
('Damaged Product','2025-02-15'),('Wrong Product Delivered','2025-02-16'),
('Size Issue','2025-02-17'),('Quality Not Satisfactory','2025-02-18'),
('Product Not Required','2025-02-19'),('Duplicate Order','2025-02-20'),
('Late Delivery','2025-02-21'),('Missing Accessories','2025-02-22'),
('Defective Product','2025-02-23'),('Changed Mind','2025-02-24');

insert into payments(amount,payment_date) values
(75000,'2025-01-05'),(80000,'2025-01-06'),
(3500,'2025-01-07'),(55000,'2025-01-08'),(60000,'2025-01-09'),
(52000,'2025-01-10'),(50000,'2025-01-11'),(4500,'2025-01-12'),
(4200,'2025-01-13'),(3800,'2025-01-14'),(4000,'2025-01-15'),
(1500,'2025-01-16'),(5500,'2025-01-17'),(35000,'2025-01-18'),
(28000,'2025-01-19'),(1800,'2025-01-20'),(3200,'2025-01-21'),
(4500,'2025-01-22'),(250,'2025-01-23'),(399,'2025-01-24'),
(55000,'2025-01-25'),(29999,'2025-01-26'),(12000,'2025-01-27'),
(85000,'2025-01-28'),(7500,'2025-01-29'),(18000,'2025-01-30'),
(22000,'2025-02-01'),(1200,'2025-02-02'),(2500,'2025-02-03'),
(1800,'2025-02-04'),(1400,'2025-02-05'),(2200,'2025-02-06'),
(3200,'2025-02-07'),(26000,'2025-02-08'),(9000,'2025-02-09'),
(1500,'2025-02-10'),(2800,'2025-02-11'),(1800,'2025-02-12'),
(120,'2025-02-13'),(450,'2025-02-14'),(25000,'2025-02-15'),
(1999,'2025-02-16'),(45000,'2025-02-17'),(1200,'2025-02-18'),
(800,'2025-02-19'),(1500,'2025-02-20'),(3500,'2025-02-21'),
(700,'2025-02-22'),(1200,'2025-02-23'),(600,'2025-02-24');

insert into payment_methods(method_name) values
('UPI'),('Google Pay'),
('PhonePe'),('Paytm'),('Credit Card'),
('Debit Card'),('Net Banking'),('Cash on Delivery'),
('Amazon Pay'),('PayPal'),('UPI'),
('Google Pay'),('PhonePe'),('Paytm'),
('Credit Card'),('Debit Card'),('Net Banking'),
('Cash on Delivery'),('Amazon Pay'),('PayPal'),
('UPI'),('Google Pay'),('PhonePe'),
('Paytm'),('Credit Card'),('Debit Card'),
('Net Banking'),('Cash on Delivery'),('Amazon Pay'),
('PayPal'),('UPI'),('Google Pay'),
('PhonePe'),('Paytm'),('Credit Card'),
('Debit Card'),('Net Banking'),('Cash on Delivery'),
('Amazon Pay'),('PayPal'),('UPI'),
('Google Pay'),('PhonePe'),('Paytm'),
('Credit Card'),('Debit Card'),('Net Banking'),
('Cash on Delivery'),('Amazon Pay'),('PayPal');

insert into coupons(coupon_code,discount_percentage,expiry_date) values
('SAVE10',10.00,'2026-12-31'),
('SAVE15',15.00,'2026-12-31'),
('SAVE20',20.00,'2026-12-31'),
('SAVE25',25.00,'2026-12-31'),
('SAVE30',30.00,'2026-12-31'),
('WELCOME5',5.00,'2026-11-30'),
('WELCOME10',10.00,'2026-11-30'),
('WELCOME15',15.00,'2026-11-30'),
('NEWUSER10',10.00,'2026-10-31'),
('NEWUSER20',20.00,'2026-10-31'),
('FIRSTBUY10',10.00,'2026-09-30'),
('FIRSTBUY15',15.00,'2026-09-30'),
('FIRSTBUY20',20.00,'2026-09-30'),
('SHOP5',5.00,'2026-08-31'),
('SHOP10',10.00,'2026-08-31'),
('SHOP15',15.00,'2026-08-31'),
('SHOP20',20.00,'2026-08-31'),
('MEGA10',10.00,'2026-07-31'),
('MEGA15',15.00,'2026-07-31'),
('MEGA20',20.00,'2026-07-31'),
('DEAL5',5.00,'2026-06-30'),
('DEAL10',10.00,'2026-06-30'),
('DEAL15',15.00,'2026-06-30'),
('DEAL20',20.00,'2026-06-30'),
('FESTIVE10',10.00,'2026-12-25'),
('FESTIVE15',15.00,'2026-12-25'),
('FESTIVE20',20.00,'2026-12-25'),
('SUMMER5',5.00,'2026-05-31'),
('SUMMER10',10.00,'2026-05-31'),
('SUMMER15',15.00,'2026-05-31'),
('WINTER5',5.00,'2026-01-31'),
('WINTER10',10.00,'2026-01-31'),
('WINTER15',15.00,'2026-01-31'),
('SPRING10',10.00,'2026-03-31'),
('SPRING15',15.00,'2026-03-31'),
('AUTUMN10',10.00,'2026-09-30'),
('AUTUMN15',15.00,'2026-09-30'),
('FLASH5',5.00,'2026-04-30'),
('FLASH10',10.00,'2026-04-30'),
('FLASH15',15.00,'2026-04-30'),
('SUPER10',10.00,'2026-12-15'),
('SUPER15',15.00,'2026-12-15'),
('SUPER20',20.00,'2026-12-15'),
('BONUS5',5.00,'2026-08-15'),
('BONUS10',10.00,'2026-08-15'),
('BONUS15',15.00,'2026-08-15'),
('EXTRA10',10.00,'2026-07-15'),
('EXTRA15',15.00,'2026-07-15'),
('EXTRA20',20.00,'2026-07-15'),
('BIGSALE25',25.00,'2026-11-25');
select * from customers
select * from orders



-- 1)Find customers who never placed an order.
select c.customer_id,
       c.customer_name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;

-- 2)Find customers who placed the highest number of orders
select c.customer_id,
       c.customer_name,
       count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name
order by total_orders desc
limit 1;

-- 3)Find the most expensive product
select *
from products
where price = (
    select max(price)
    from products
);

-- 4)Find Top 5 Customers by Total Spending 
select c.customer_id,
       c.customer_name,
       sum(o.total_amount) as total_spent
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name
order by total_spent desc
limit 5; 

-- 5)Find Products Never Ordered
select p.product_id,
       p.product_name
from products p
left join order_items oi
on p.product_id = oi.product_id
where oi.product_id is null;

-- 6) Find Customers Who Purchased More Than Average
select customer_id,
       sum(total_amount) as total_spent
from orders
group by customer_id
having sum(total_amount) >
(
    select avg(customer_total)
    from
    (
        select sum(total_amount) as customer_total
        from orders
        group by customer_id
    ) t
);

-- 7) Monthly Revenue Trend 
select month(payment_date) as month_no,
       sum(amount) as revenue
from payments
group by month(payment_date)
order by month_no;

-- 8)Find Highest Rated Product
select p.product_name,
       avg(pr.rating) as avg_rating
from products p
join product_ratings pr
on p.product_id = pr.product_id
group by p.product_id,p.product_name
order by avg_rating desc
limit 1;

-- 9 )Find Repeat Customers
select customer_id,
       count(order_id) as total_orders
from orders
group by customer_id
having count(order_id) > 1;

-- 10)Customer Lifetime Value
select c.customer_id,
       c.customer_name,
       sum(o.total_amount) as lifetime_value
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name
order by lifetime_value desc;

-- 11. Find Second Highest Spending Customer
select customer_id,
       total_spent
from
(
    select customer_id,
           sum(total_amount) as total_spent,
           dense_rank() over(order by sum(total_amount) desc) as rnk
    from orders
    group by customer_id
) t
where rnk = 2;

-- 12. Find Products Above Category Average Price
select p.product_name,
       p.price
from products p
where p.price >
(
    select avg(price)
    from products
    where category_id = p.category_id
);

-- 13.Running Total Revenue
select payment_date,
       amount,
       sum(amount) over(order by payment_date) as running_revenue
from payments;

-- 14) Rank Customers by Spending
select customer_id,
       sum(total_amount) as total_spent,
       rank() over(order by sum(total_amount) desc) as spending_rank
from orders
group by customer_id;

-- 15)Detect Inactive Customers
select c.customer_id,
       c.customer_name
from customers c
left join orders o
on c.customer_id = o.customer_id
where o.order_id is null;

-- 20)Find Customers Whose Spending Is Above the Overall Average
select customer_id,
       sum(total_amount) as total_spent
from orders
group by customer_id
having sum(total_amount) >
(
    select avg(total_amount)
    from orders
);

-- 21) find average product rating by brand
select b.brand_name,
       round(avg(pr.rating),2) as avg_rating
from brands b
join products p
on b.brand_id = p.brand_id
join product_ratings pr
on p.product_id = pr.product_id
group by b.brand_id, b.brand_name
order by avg_rating desc;

-- 22)find customers who spent more than the highest single order amount
select customer_id,
       sum(total_amount) as total_spent
from orders
group by customer_id
having sum(total_amount) >
(
    select max(total_amount)
    from orders
);
-- 23)find product with lowest rating
select p.product_name,
       avg(pr.rating) as avg_rating
from products p
join product_ratings pr
on p.product_id = pr.product_id
group by p.product_id, p.product_name
order by avg_rating
limit 1;

-- 24)find monthly order count
select month(order_date) as month_no,
       count(order_id) as total_orders
from orders
group by month(order_date)
order by month_no;

-- 25)rank products based on price
select product_id,
       product_name,
       price,
       dense_rank() over(order by price desc) as price_rank
from products;

-- 26)find percentage contribution of each customer to total revenue
select customer_id,
       sum(total_amount) as customer_revenue,
       round(
       (sum(total_amount) * 100.0) /
       (select sum(total_amount) from orders),
       2
       ) as revenue_percentage
from orders
group by customer_id;

-- 27)find the category with the highest number of products
select c.category_name,
       count(p.product_id) as total_products
from categories c
join products p
on c.category_id = p.category_id
group by c.category_id, c.category_name
order by total_products desc
limit 1;

-- 28)find brands having more than 2 products
select b.brand_name,
       count(p.product_id) as total_products
from brands b
join products p
on b.brand_id = p.brand_id
group by b.brand_id, b.brand_name
having count(p.product_id) > 2;

-- 29)find the cheapest product in each category
select p.product_name,
       p.category_id,
       p.price
from products p
where p.price =
(
    select min(price)
    from products
    where category_id = p.category_id
);

-- 30)find the top 5 most expensive products
select product_id,
       product_name,
       price
from products
order by price desc
limit 5;
