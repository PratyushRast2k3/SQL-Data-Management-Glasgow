create database tesco_db;
use tesco_db;

create table customers(cust_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(100) not null unique,
phone varchar(20),
address varchar(100) not null,
city varchar(50) not null,
postcode varchar(15) not null,
created_at datetime not null default current_timestamp)engine=InnoDB;

create table stores(
store_id int auto_increment primary key,
store_name varchar(100) not null,
region varchar(50) not null,
address varchar(100) not null,
postcode varchar(15) not null, 
opening_date date
) engine=InnoDB;

create table products( 
prod_id int auto_increment primary key,
prod_name varchar(100) not null,
category varchar(50) not null,
brand varchar(50) not null,
unit_price decimal(10,2) not null,
is_active int(1) not null default 1,

constraint check_unit_price_positive
check (unit_price >0)
)engine = InnoDB;

create table orders (
order_id int auto_increment primary key,
cust_id int not null,
store_id int not null,
order_date datetime not null,
total_amount decimal(10,2) not null,
status varchar(20) not null default 'Completed',

constraint check_total_amount_positive
check (total_amount >= 0),

constraint fk_cust_orders foreign key(cust_id) references customers(cust_id)
on update cascade on delete restrict,

constraint fk_store_orders foreign key(store_id) references stores(store_id)
on update cascade on delete restrict
)engine= InnoDB;



create table inventory(
inventory_id int auto_increment primary key,
store_id int not null,
prod_id int not null,
quantity_on_hand int not null,
reorder_level int not null,
last_updated datetime not null default current_timestamp,

constraint check_qoh_positive
check (quantity_on_hand >= 0),

constraint check_rl_positive
check(reorder_level >=0),

constraint fk_inventory_store
foreign key (store_id)
references stores(store_id)
on update cascade
on delete cascade,

constraint fk_inventory_product
foreign key(prod_id)
references products(prod_id)
on update cascade
on delete restrict,

constraint uq_inventory_store_product
unique(store_id,prod_id)

)engine= InnoDB;


create table order_items (
order_item_id  int auto_increment primary key,
order_id int not null,
prod_id int not null,
quantity int not null,
unit_price decimal(10,2) not null,
line_total decimal(10,2) not null,

constraint check_quantity_positive
check (quantity > 0),

constraint check_unit_price_nonnegative
check (unit_price >= 0),

constraint check_line_total_nonnegative
check (line_total >= 0),

constraint fk_orderitems_order
foreign key (order_id)
references orders(order_id)
on update cascade
on delete cascade,

constraint fk_orderitems_product
foreign key (prod_id)
references products(prod_id)
on update cascade
on delete restrict
) engine=InnoDB;


create index idx_store_order_date
on orders(store_id, order_date);
create index idx_order_orderitems
on order_items (order_id);
create index idx_category_products
on products(category);
create index idx_inventory_store_prod
on inventory(store_id,prod_id);
create index idx_email_cust
on customers (email);


INSERT INTO customers(first_name, last_name, email, phone, address, city, postcode) VALUES
('Alice','Johnson','alice.johnson1@example.com','07111111111','12 High Street','Glasgow','G1 1AA'),
('Michael','Smith','michael.smith2@example.com','07111111112','45 Queen Road','London','SW1A 1AB'),
('Priya','Patel','priya.patel3@example.com','07111111113','89 River Lane','Manchester','M1 2BC'),
('David','Brown','david.brown4@example.com','07111111114','7 Hilltop Close','Birmingham','B1 3CD'),
('Sarah','Williams','sarah.williams5@example.com','07111111115','23 Church Avenue','Leeds','LS1 4DE'),
('Emma','Taylor','emma.taylor6@example.com','07111111116','56 Park Crescent','Edinburgh','EH1 5EF'),
('James','Wilson','james.wilson7@example.com','07111111117','3 Station Road','Glasgow','G2 4BB'),
('Olivia','Clark','olivia.clark8@example.com','07111111118','99 Riverside Gardens','London','E1 6XY'),
('Liam','Walker','liam.walker9@example.com','07111111119','14 Green Street','Liverpool','L1 2AB'),
('Ava','Hall','ava.hall10@example.com','07111111120','22 Market Lane','Sheffield','S1 3GH'),
('Noah','Young','noah.young11@example.com','07111111121','33 Oak Avenue','Cardiff','CF1 2WW'),
('Mia','King','mia.king12@example.com','07111111122','77 Rose Street','Glasgow','G3 5NN'),
('Ethan','Wright','ethan.wright13@example.com','07111111123','11 Maple Road','London','N1 7RR'),
('Isabella','Lopez','isabella.lopez14@example.com','07111111124','92 Pine Crescent','Bristol','BS1 4AA'),
('Lucas','Hill','lucas.hill15@example.com','07111111125','55 Riverbank','Manchester','M2 3WD'),
('Sophia','Scott','sophia.scott16@example.com','07111111126','88 Park Drive','Leeds','LS2 5QQ'),
('Mason','Green','mason.green17@example.com','07111111127','5 Queens Walk','Edinburgh','EH2 4BL'),
('Charlotte','Adams','charlotte.adams18@example.com','07111111128','29 Castle Road','Glasgow','G4 7RJ'),
('Logan','Baker','logan.baker19@example.com','07111111129','66 Victoria Street','London','WC2N 5DU'),
('Amelia','Nelson','amelia.nelson20@example.com','07111111130','44 Elm Grove','Liverpool','L2 0RE'),
('Jacob','Carter','jacob.carter21@example.com','07111111131','7 Fern Close','Sheffield','S2 8DF'),
('Harper','Mitchell','harper.mitchell22@example.com','07111111132','101 Cherry Lane','Cardiff','CF2 8WW'),
('Benjamin','Perez','benjamin.perez23@example.com','07111111133','34 Meadow Road','Birmingham','B2 4HJ'),
('Evelyn','Roberts','evelyn.roberts24@example.com','07111111134','14 Westwood Way','Leeds','LS3 9DJ'),
('Elijah','Turner','elijah.turner25@example.com','07111111135','88 Shore Road','London','SW3 4LP'),
('Abigail','Phillips','abigail.phillips26@example.com','07111111136','16 Mill Street','Manchester','M3 5JM'),
('Henry','Campbell','henry.campbell27@example.com','07111111137','78 Lakeside','Bristol','BS2 4QT'),
('Ella','Parker','ella.parker28@example.com','07111111138','23 East Street','Edinburgh','EH3 8UP'),
('William','Evans','william.evans29@example.com','07111111139','12 Birch Avenue','Liverpool','L3 1MN'),
('Avery','Stewart','avery.stewart30@example.com','07111111140','49 Oak Road','Glasgow','G5 0LL'),
('Jack','Morris','jack.morris31@example.com','07111111141','33 Clyde Street','Glasgow','G8 0NA'),
('Scarlett','Rogers','scarlett.rogers32@example.com','07111111142','21 River Walk','London','EC1A 1BB'),
('Daniel','Reed','daniel.reed33@example.com','07111111143','50 Beacon Street','London','N4 8PX'),
('Grace','Cook','grace.cook34@example.com','07111111144','62 St Paul Road','Manchester','M4 7HJ'),
('Matthew','Morgan','matthew.morgan35@example.com','07111111145','27 Roseberry Ave','Sheffield','S6 5RT'),
('Chloe','Bell','chloe.bell36@example.com','07111111146','80 Harrow Road','Cardiff','CF3 9DD'),
('Joseph','Murphy','joseph.murphy37@example.com','07111111147','91 Fairfield Road','Bristol','BS3 5LS'),
('Aria','Bailey','aria.bailey38@example.com','07111111148','8 Crosshill Lane','Glasgow','G7 3FL'),
('Samuel','Rivera','samuel.rivera39@example.com','07111111149','34 London Road','London','NW2 1WW'),
('Lily','Cooper','lily.cooper40@example.com','07111111150','2 Abbey Road','Leeds','LS5 6RF'),
('Owen','Richardson','owen.richardson41@example.com','07111111151','6 Rosewood Close','Birmingham','B4 7SP'),
('Nora','Cox','nora.cox42@example.com','07111111152','13 West Lane','Sheffield','S7 9QQ'),
('Wyatt','Howard','wyatt.howard43@example.com','07111111153','47 Berry Street','Edinburgh','EH4 3HJ'),
('Zoe','Ward','zoe.ward44@example.com','07111111154','100 Main Street','Manchester','M5 1AB'),
('Jayden','Torres','jayden.torres45@example.com','07111111155','33 Oak Circle','London','N5 9JW'),
('Hannah','Peterson','hannah.peterson46@example.com','07111111156','6 Garden Row','Bristol','BS4 1RT'),
('Gabriel','Gray','gabriel.gray47@example.com','07111111157','11 Cross Street','Liverpool','L4 8JJ'),
('Luna','Ramirez','luna.ramirez48@example.com','07111111158','55 Cathedral Way','Cardiff','CF4 2TY'),
('Anthony','James','anthony.james49@example.com','07111111159','89 Crown Road','Edinburgh','EH5 4TL'),
('Victoria','Watson','victoria.watson50@example.com','07111111160','7 Willow Drive','Glasgow','G9 5WX'),
('Dylan','Brooks','dylan.brooks51@example.com','07111111161','42 Marine Parade','London','SE1 9AB'),
('Layla','Kelly','layla.kelly52@example.com','07111111162','91 Parkside Road','Manchester','M6 1TT'),
('Andrew','Sanders','andrew.sanders53@example.com','07111111163','27 Clyde Crescent','Glasgow','G11 3FA'),
('Riley','Price','riley.price54@example.com','07111111164','82 Meadow Lane','Sheffield','S8 2PL'),
('Nathan','Bennett','nathan.bennett55@example.com','07111111165','47 Avon Road','Birmingham','B5 2BP'),
('Zoey','Wood','zoey.wood56@example.com','07111111166','10 Hawthorn Street','Edinburgh','EH6 0YT'),
('Christian','Barnes','christian.barnes57@example.com','07111111167','70 Orchard Close','Liverpool','L5 3RR'),
('Penelope','Ross','penelope.ross58@example.com','07111111168','36 Royal Avenue','Leeds','LS7 8SQ'),
('Jonathan','Henderson','jonathan.henderson59@example.com','07111111169','99 King Street','London','WC1A 5FF'),
('Hazel','Cole','hazel.cole60@example.com','07111111170','18 Clyde Road','Glasgow','G12 4LT');



INSERT INTO stores (store_name, region, address, postcode, opening_date) VALUES
('Tesco Extra Glasgow Central', 'Scotland', '101 Sauchiehall Street', 'G2 3AB', '2014-05-12'),
('Tesco Superstore London West', 'London', '200 Baker Street', 'NW1 6XE', '2012-07-10'),
('Tesco Express Manchester Market', 'North West', '15 Market Street', 'M1 1PW', '2018-11-01'),
('Tesco Superstore Birmingham North', 'West Midlands', '250 Broad Street', 'B1 1XY', '2016-09-20'),
('Tesco Express Leeds City', 'Yorkshire', '78 Albion Street', 'LS1 6AD', '2019-03-14'),
('Tesco Extra Edinburgh East', 'Scotland', '44 Princes Street', 'EH1 1BQ', '2015-02-22'),
('Tesco Superstore Cardiff Bay', 'Wales', '32 Bay Street', 'CF10 5AL', '2013-08-17'),
('Tesco Express Liverpool Central', 'North West', '9 Lime Street', 'L1 1JD', '2020-01-20'),
('Tesco Extra Bristol South', 'South West', '61 Temple Way', 'BS1 6HG', '2014-12-05'),
('Tesco Express Sheffield Town', 'Yorkshire', '17 Fargate', 'S1 2HD', '2017-06-10'),
('Tesco Superstore Nottingham West', 'East Midlands', '22 Derby Road', 'NG1 5AA', '2015-11-15'),
('Tesco Extra London East', 'London', '80 Stratford Road', 'E15 4QS', '2013-04-03'),
('Tesco Express Glasgow South', 'Scotland', '33 Govanhill Street', 'G42 1AB', '2021-02-22'),
('Tesco Superstore Manchester East', 'North West', '122 Ashton Old Road', 'M11 1BG', '2015-05-11'),
('Tesco Extra Birmingham Central', 'West Midlands', '8 Corporation Street', 'B3 3FS', '2012-09-01'),
('Tesco Express Leeds West', 'Yorkshire', '55 Kirkstall Road', 'LS4 2QA', '2019-04-10'),
('Tesco Superstore Edinburgh West', 'Scotland', '19 Haymarket Terrace', 'EH12 5JZ', '2016-10-22'),
('Tesco Express Cardiff North', 'Wales', '28 Whitchurch Road', 'CF14 3LN', '2020-05-15'),
('Tesco Superstore Liverpool South', 'North West', '66 Smithdown Road', 'L15 5AH', '2017-03-07'),
('Tesco Extra Bristol North', 'South West', '11 Muller Road', 'BS7 0AB', '2014-07-17'),
('Tesco Express Sheffield South', 'Yorkshire', '40 London Road', 'S2 4ND', '2018-08-21'),
('Tesco Superstore Nottingham East', 'East Midlands', '27 Mansfield Road', 'NG1 3FN', '2015-12-19'),
('Tesco Extra London Central', 'London', '88 Oxford Street', 'W1D 1BS', '2012-11-12'),
('Tesco Express Glasgow East', 'Scotland', '9 Duke Street', 'G31 1QA', '2021-06-14'),
('Tesco Superstore Manchester South', 'North West', '45 Stockport Road', 'M12 6AL', '2016-04-08'),
('Tesco Extra Birmingham East', 'West Midlands', '14 Coventry Road', 'B10 0SA', '2013-01-25'),
('Tesco Express Leeds East', 'Yorkshire', '7 York Road', 'LS9 8AA', '2020-07-19'),
('Tesco Superstore Edinburgh Central', 'Scotland', '77 Lothian Road', 'EH3 9BJ', '2014-10-27'),
('Tesco Express Cardiff South', 'Wales', '5 Newport Road', 'CF24 0BA', '2019-10-05'),
('Tesco Superstore Liverpool North', 'North West', '70 County Road', 'L4 5PW', '2015-09-11'),
('Tesco Extra Bristol West', 'South West', '12 Gloucester Road', 'BS7 8AE', '2016-01-30'),
('Tesco Express Sheffield East', 'Yorkshire', '19 Attercliffe Road', 'S4 7WW', '2017-11-03'),
('Tesco Superstore Nottingham North', 'East Midlands', '29 Hucknall Road', 'NG5 1PB', '2018-09-29'),
('Tesco Extra London North', 'London', '122 Archway Road', 'N19 3TX', '2014-02-11'),
('Tesco Express Glasgow North', 'Scotland', '60 Great Western Road', 'G4 9EJ', '2021-01-05'),
('Tesco Superstore Manchester West', 'North West', '120 Eccles Road', 'M30 0BP', '2017-07-14'),
('Tesco Extra Birmingham South', 'West Midlands', '32 Pershore Road', 'B29 7LS', '2013-06-16'),
('Tesco Express Leeds South', 'Yorkshire', '44 Dewsbury Road', 'LS11 5LQ', '2020-03-21'),
('Tesco Superstore Edinburgh South', 'Scotland', '25 Morningside Road', 'EH10 4BQ', '2016-08-23'),
('Tesco Express Cardiff West', 'Wales', '6 Penarth Road', 'CF11 6AA', '2021-02-01'),
('Tesco Superstore Liverpool East', 'North West', '88 Edge Lane', 'L7 4DL', '2018-12-17'),
('Tesco Extra Bristol East', 'South West', '31 Fishponds Road', 'BS5 6RJ', '2014-09-09'),
('Tesco Express Sheffield West', 'Yorkshire', '72 Brook Hill', 'S3 7HG', '2019-05-01'),
('Tesco Superstore Nottingham South', 'East Midlands', '10 Clifton Lane', 'NG11 8NA', '2017-10-13'),
('Tesco Extra London South', 'London', '205 Clapham Road', 'SW9 9BE', '2013-03-18'),
('Tesco Express Glasgow West', 'Scotland', '14 Dumbarton Road', 'G11 6PL', '2020-09-28'),
('Tesco Superstore Manchester Central', 'North West', '97 Oxford Road', 'M1 7ED', '2016-11-24'),
('Tesco Extra Birmingham West', 'West Midlands', '5 Dudley Road', 'B18 4HJ', '2014-04-30'),
('Tesco Express Leeds Central', 'Yorkshire', '10 Briggate', 'LS1 6HF', '2021-04-15'),
('Tesco Superstore Edinburgh North', 'Scotland', '48 Ferry Road', 'EH4 2TF', '2015-01-19'),
('Tesco Express Cardiff Central', 'Wales', '27 Queen Street', 'CF10 2AZ', '2019-12-20'),
('Tesco Superstore Liverpool West', 'North West', '60 West Derby Road', 'L6 5HJ', '2018-04-11'),
('Tesco Extra Bristol Central', 'South West', '39 Baldwin Street', 'BS1 1RU', '2014-06-22'),
('Tesco Express Sheffield Central', 'Yorkshire', '21 Division Street', 'S1 4GE', '2017-01-10'),
('Tesco Superstore Nottingham Central', 'East Midlands', '13 Angel Row', 'NG1 6HL', '2016-02-27'),
('Tesco Extra London East Central', 'London', '99 Whitechapel Road', 'E1 1DT', '2013-08-04'),
('Tesco Express Glasgow Central', 'Scotland', '8 Buchanan Street', 'G1 3LB', '2020-10-18'),
('Tesco Superstore Manchester North', 'North West', '52 Cheetham Hill Road', 'M8 8BB', '2017-08-19'),
('Tesco Extra Birmingham North Central', 'West Midlands', '66 Soho Road', 'B21 9DP', '2014-03-21');

INSERT INTO products (prod_name, category, brand, unit_price, is_active) VALUES
('Semi-Skimmed Milk 2L', 'Dairy', 'Tesco', 1.20, 1),
('Wholemeal Bread 800g', 'Bakery', 'Tesco', 1.00, 1),
('Free Range Eggs 12pk', 'Dairy', 'Tesco Finest', 2.50, 1),
('Bananas 1kg', 'Produce', 'Tesco', 0.90, 1),
('Chicken Breast 500g', 'Meat', 'Tesco', 3.75, 1),
('Orange Juice 1L', 'Drinks', 'Tesco', 1.50, 1),
('Strawberry Yogurt 4pk', 'Dairy', 'Tesco', 2.00, 1),
('Cheddar Cheese 400g', 'Dairy', 'Tesco', 3.00, 1),
('Frozen Pizza Margherita', 'Frozen', 'Tesco', 2.80, 1),
('Salted Crisps 150g', 'Snacks', 'Tesco', 1.20, 1),
('Beef Mince 500g', 'Meat', 'Tesco', 4.20, 1),
('Green Apples 1kg', 'Produce', 'Tesco', 1.40, 1),
('Tomatoes 1kg', 'Produce', 'Tesco', 1.30, 1),
('Pasta Fusilli 1kg', 'Pantry', 'Tesco', 1.10, 1),
('Basmati Rice 5kg', 'Pantry', 'Tesco', 6.50, 1),
('Olive Oil 1L', 'Pantry', 'Tesco Finest', 4.00, 1),
('Tuna Chunks 4pk', 'Canned', 'Tesco', 3.20, 1),
('Sweet Corn 2pk', 'Canned', 'Tesco', 1.10, 1),
('Baked Beans 415g', 'Canned', 'Tesco', 0.55, 1),
('Whole Chicken 1.2kg', 'Meat', 'Tesco', 4.80, 1),
('Ham Slices 300g', 'Deli', 'Tesco', 2.40, 1),
('Salmon Fillets 300g', 'Seafood', 'Tesco Finest', 5.20, 1),
('Fish Fingers 20pk', 'Frozen', 'Tesco', 2.10, 1),
('Vanilla Ice Cream 1L', 'Frozen', 'Tesco', 2.50, 1),
('Margarine 500g', 'Dairy', 'Tesco', 1.20, 1),
('Brown Bread 800g', 'Bakery', 'Tesco', 1.10, 1),
('Croissants 6pk', 'Bakery', 'Tesco', 1.80, 1),
('Chocolate Cookies 200g', 'Snacks', 'Tesco', 1.50, 1),
('Salted Peanuts 300g', 'Snacks', 'Tesco', 1.10, 1),
('Tortilla Wraps 8pk', 'Bakery', 'Tesco', 1.50, 1),
('Shampoo 400ml', 'Beauty', 'Tesco', 2.30, 1),
('Conditioner 400ml', 'Beauty', 'Tesco', 2.30, 1),
('Toilet Roll 9pk', 'Household', 'Tesco', 3.20, 1),
('Kitchen Towels 4pk', 'Household', 'Tesco', 2.80, 1),
('Laundry Detergent 2L', 'Household', 'Tesco', 5.60, 1),
('Toothpaste 100ml', 'Health', 'Tesco', 1.10, 1),
('Hand Wash 500ml', 'Health', 'Tesco', 1.20, 1),
('Shower Gel 500ml', 'Beauty', 'Tesco', 1.50, 1),
('Baby Wipes 72pk', 'Baby', 'Tesco', 0.95, 1),
('Baby Diapers Size 3', 'Baby', 'Tesco', 4.50, 1),
('Mineral Water 1.5L', 'Drinks', 'Tesco', 0.60, 1),
('Cola Drink 2L', 'Drinks', 'Tesco', 1.00, 1),
('Energy Drink 500ml', 'Drinks', 'Tesco', 1.20, 1),
('Coffee Powder 200g', 'Pantry', 'Tesco Finest', 3.80, 1),
('Tea Bags 80pk', 'Pantry', 'Tesco', 2.30, 1),
('Sugar 1kg', 'Pantry', 'Tesco', 1.00, 1),
('Salt 1kg', 'Pantry', 'Tesco', 0.70, 1),
('Pepper Powder 100g', 'Pantry', 'Tesco', 1.40, 1),
('Ketchup 500g', 'Pantry', 'Tesco', 1.10, 1),
('Mayonnaise 500g', 'Pantry', 'Tesco', 1.60, 1),
('Frozen Peas 1kg', 'Frozen', 'Tesco', 1.20, 1),
('Frozen Chips 1.5kg', 'Frozen', 'Tesco', 2.00, 1),
('Cereal Cornflakes 500g', 'Breakfast', 'Tesco', 1.30, 1),
('Oats 1kg', 'Breakfast', 'Tesco', 1.10, 1),
('Honey 340g', 'Pantry', 'Tesco Finest', 3.00, 1),
('Jam Strawberry 300g', 'Pantry', 'Tesco', 1.30, 1),
('Chewing Gum 10pk', 'Snacks', 'Tesco', 0.90, 1),
('Dark Chocolate 100g', 'Snacks', 'Tesco Finest', 1.80, 1),
('Sparkling Water 1.5L', 'Drinks', 'Tesco', 0.55, 1),
('Granola Bars 6pk', 'Snacks', 'Tesco', 1.50, 1),
('Porridge sachets 10pk', 'Breakfast', 'Tesco', 2.00, 1),
('Gluten-Free Bread 400g', 'Bakery', 'Tesco', 2.40, 1),
('Raspberry Yogurt 4pk', 'Dairy', 'Tesco', 2.00, 1),
('BBQ Sauce 500g', 'Pantry', 'Tesco', 1.70, 1),
('Frozen Mixed Vegetables 1kg', 'Frozen', 'Tesco', 1.40, 1);


INSERT INTO inventory (store_id, prod_id, quantity_on_hand, reorder_level) VALUES

(1, 1, 120, 30),
(1, 2, 80, 20),
(1, 3, 60, 15),
(1, 4, 150, 40),
(1, 5, 70, 20),
(1, 6, 90, 25),
(1, 7, 65, 20),
(1, 8, 55, 15),
(1, 9, 75, 25),
(1,10, 110, 30),
(1,11, 45, 15),
(1,12, 95, 25),
(1,13, 85, 20),
(1,14, 130, 35),
(1,15, 60, 20),
(2, 1, 100, 25),
(2, 2, 70, 20),
(2, 3, 55, 15),
(2, 4, 140, 35),
(2, 5, 65, 20),
(2, 6, 85, 25),
(2, 7, 60, 20),
(2, 8, 50, 15),
(2, 9, 70, 25),
(2,10, 105, 30),
(2,11, 40, 15),
(2,12, 90, 25),
(2,13, 80, 20),
(2,14, 125, 35),
(2,15, 58, 20),
(3, 1, 95, 25),
(3, 2, 68, 20),
(3, 3, 52, 15),
(3, 4, 135, 35),
(3, 5, 62, 20),
(3, 6, 82, 25),
(3, 7, 58, 20),
(3, 8, 48, 15),
(3, 9, 68, 25),
(3,10, 100, 30),
(3,11, 38, 15),
(3,12, 88, 25),
(3,13, 78, 20),
(3,14, 120, 35),
(3,15, 55, 20),
(4, 1, 110, 30),
(4, 2, 75, 20),
(4, 3, 58, 15),
(4, 4, 145, 40),
(4, 5, 68, 20),
(4, 6, 88, 25),
(4, 7, 62, 20),
(4, 8, 52, 15),
(4, 9, 72, 25),
(4,10, 108, 30),
(4,11, 42, 15),
(4,12, 92, 25),
(4,13, 82, 20),
(4,14, 128, 35),
(4,15, 59, 20);

INSERT INTO orders (cust_id, store_id, order_date, total_amount, status) VALUES
(1, 1, '2025-01-05 10:12:00', 12.40, 'Completed'),
(2, 2, '2025-01-05 11:45:00', 18.90, 'Completed'),
(3, 3, '2025-01-05 09:20:00', 25.30, 'Completed'),
(4, 4, '2025-01-06 14:22:00', 9.80, 'Completed'),
(5, 1, '2025-01-06 16:40:00', 32.10, 'Completed'),
(6, 2, '2025-01-07 12:05:00', 14.60, 'Completed'),
(7, 3, '2025-01-07 18:15:00', 21.75, 'Completed'),
(8, 4, '2025-01-08 08:55:00', 7.40, 'Completed'),
(9, 1, '2025-01-08 19:10:00', 16.30, 'Completed'),
(10,2, '2025-01-09 09:33:00', 22.50, 'Completed'),
(11,3, '2025-01-09 15:42:00', 11.70, 'Completed'),
(12,4, '2025-01-10 11:21:00', 17.80, 'Completed'),
(13,1, '2025-01-10 17:05:00', 26.40, 'Completed'),
(14,2, '2025-01-11 13:30:00', 19.60, 'Completed'),
(15,3, '2025-01-11 18:12:00', 29.20, 'Completed'),
(16,4, '2025-01-12 10:25:00', 8.90, 'Completed'),
(17,1, '2025-01-12 14:18:00', 34.50, 'Completed'),
(18,2, '2025-01-13 09:58:00', 12.80, 'Completed'),
(19,3, '2025-01-13 17:27:00', 16.40, 'Completed'),
(20,4, '2025-01-14 11:45:00', 23.90, 'Completed'),
(21,1, '2025-01-14 19:02:00', 28.10, 'Completed'),
(22,2, '2025-01-15 08:42:00', 15.70, 'Completed'),
(23,3, '2025-01-15 16:22:00', 20.20, 'Completed'),
(24,4, '2025-01-16 12:33:00', 7.90, 'Completed'),
(25,1, '2025-01-16 18:20:00', 31.40, 'Completed'),
(26,2, '2025-01-17 10:13:00', 13.60, 'Completed'),
(27,3, '2025-01-17 15:55:00', 17.10, 'Completed'),
(28,4, '2025-01-18 09:30:00', 28.40, 'Completed'),
(29,1, '2025-01-18 20:15:00', 10.20, 'Completed'),
(30,2, '2025-01-19 11:05:00', 22.90, 'Completed'),
(31,3, '2025-01-19 14:50:00', 18.70, 'Completed'),
(32,4, '2025-01-20 08:35:00', 12.20, 'Completed'),
(33,1, '2025-01-20 13:27:00', 19.50, 'Completed'),
(34,2, '2025-01-21 17:40:00', 16.80, 'Completed'),
(35,3, '2025-01-21 09:12:00', 30.40, 'Completed'),
(36,4, '2025-01-22 11:18:00', 9.60, 'Completed'),
(37,1, '2025-01-22 18:45:00', 24.60, 'Completed'),
(38,2, '2025-01-23 10:00:00', 21.90, 'Completed'),
(39,3, '2025-01-23 16:05:00', 14.10, 'Completed'),
(40,4, '2025-01-24 12:22:00', 33.50, 'Completed'),
(41,1, '2025-01-24 19:10:00', 11.30, 'Completed'),
(42,2, '2025-01-25 08:55:00', 26.70, 'Completed'),
(43,3, '2025-01-25 15:10:00', 17.80, 'Completed'),
(44,4, '2025-01-26 09:45:00', 13.60, 'Completed'),
(45,1, '2025-01-26 18:33:00', 27.90, 'Completed'),
(46,2, '2025-01-27 11:40:00', 29.10, 'Completed'),
(47,3, '2025-01-27 17:52:00', 10.90, 'Completed'),
(48,4, '2025-01-28 13:18:00', 22.40, 'Completed'),
(49,1, '2025-01-28 19:50:00', 15.20, 'Completed'),
(50,2, '2025-01-29 09:30:00', 30.80, 'Completed'),
(51,3, '2025-01-29 16:12:00', 19.60, 'Completed'),
(52,4, '2025-01-30 12:10:00', 14.20, 'Completed'),
(53,1, '2025-01-30 20:17:00', 21.30, 'Completed'),
(54,2, '2025-01-31 10:50:00', 32.60, 'Completed'),
(55,3, '2025-01-31 15:40:00', 16.80, 'Completed'),
(56,4, '2025-02-01 11:22:00', 9.40, 'Completed'),
(57,1, '2025-02-01 17:55:00', 33.80, 'Completed'),
(58,2, '2025-02-02 09:44:00', 12.90, 'Completed'),
(59,3, '2025-02-02 14:28:00', 20.40, 'Completed'),
(60,4, '2025-02-03 10:18:00', 18.10, 'Completed');

INSERT INTO order_items (order_id, prod_id, quantity, unit_price, line_total) VALUES
(1, 1, 2, 1.20, 2.40),
(1, 4, 3, 0.90, 2.70),
(1, 2, 2, 1.00, 2.00),
(2, 3, 2, 2.50, 5.00),
(2, 14, 1, 1.10, 1.10),
(2, 28, 2, 1.50, 3.00),
(3, 5, 2, 3.75, 7.50),
(3, 12, 3, 1.40, 4.20),
(3, 39, 1, 0.60, 0.60),
(3, 21, 2, 2.40, 4.80),
(4, 10, 2, 1.20, 2.40),
(4, 18, 3, 0.55, 1.65),
(4, 41, 1, 1.00, 1.00),
(5, 6, 3, 1.50, 4.50),
(5, 9, 2, 2.80, 5.60),
(5, 15, 2, 6.50, 13.00),
(6, 2, 2, 1.00, 2.00),
(6, 7, 2, 2.00, 4.00),
(6, 34, 1, 3.20, 3.20),
(7, 1, 3, 1.20, 3.60),
(7, 29, 2, 1.10, 2.20),
(7, 52, 1, 1.30, 1.30),
(8, 2, 2, 1.00, 2.00),
(8, 24, 2, 2.50, 5.00),
(9, 4, 4, 0.90, 3.60),
(9, 5, 2, 3.75, 7.50),
(9, 55, 1, 1.50, 1.50),
(10, 3, 3, 2.50, 7.50),
(10, 13, 3, 1.30, 3.90),
(10, 43, 3, 3.80, 11.40),
(11, 2, 2, 1.00, 2.00),
(11, 59, 1, 1.30, 1.30),
(11, 17, 3, 3.20, 9.60),
(12, 9, 2, 2.80, 5.60),
(12, 56, 1, 0.90, 0.90),
(12, 47, 1, 1.10, 1.10),
(12, 39, 1, 0.60, 0.60),
(13, 5, 3, 3.75, 11.25),
(13, 7, 3, 2.00, 6.00),
(13, 49, 2, 1.10, 2.20),
(13, 25, 2, 1.20, 2.40),
(14, 12, 2, 1.40, 2.80),
(14, 31, 1, 2.30, 2.30),
(14, 45, 2, 1.10, 2.20),
(14, 29, 1, 1.10, 1.10),
(15, 15, 3, 6.50, 19.50),
(15, 2, 3, 1.00, 3.00),
(15, 20, 2, 2.40, 4.80),
(16, 18, 3, 0.55, 1.65),
(16, 1, 2, 1.20, 2.40),
(16, 42, 1, 1.20, 1.20),
(17, 5, 4, 3.75, 15.00),
(17, 10, 4, 1.20, 4.80),
(17, 53, 2, 2.00, 4.00),
(17, 41, 2, 1.00, 2.00),
(18, 1, 2, 1.20, 2.40),
(18, 23, 2, 2.10, 4.20),
(18, 37, 1, 1.50, 1.50),
(18, 40, 1, 0.60, 0.60),
(19, 3, 1, 2.50, 2.50),
(19, 36, 2, 1.20, 2.40),
(19, 8, 2, 3.00, 6.00),
(20, 15, 3, 6.50, 19.50),
(20, 7, 1, 2.00, 2.00),
(20, 6, 1, 1.50, 1.50),
(21, 10, 3, 1.20, 3.60),
(21, 19, 4, 0.55, 2.20),
(21, 54, 2, 1.50, 3.00),
(22, 2, 3, 1.00, 3.00),
(22, 32, 1, 2.30, 2.30),
(22, 41, 1, 1.00, 1.00),
(22, 48, 1, 1.30, 1.30),
(23, 4, 3, 0.90, 2.70),
(23, 57, 2, 2.00, 4.00),
(23, 16, 2, 4.00, 8.00),
(24, 18, 2, 0.55, 1.10),
(24, 30, 2, 1.50, 3.00),
(24, 1, 2, 1.20, 2.40),
(25, 5, 4, 3.75, 15.00),
(25, 7, 3, 2.00, 6.00),
(25, 44, 2, 1.10, 2.20),
(25, 49, 2, 1.10, 2.20),
(26, 3, 2, 2.50, 5.00),
(26, 56, 2, 0.90, 1.80),
(26, 12, 1, 1.40, 1.40),
(27, 4, 3, 0.90, 2.70),
(27, 20, 2, 2.40, 4.80),
(27, 59, 2, 1.10, 2.20),
(28, 9, 3, 2.80, 8.40),
(28, 11, 2, 4.20, 8.40),
(28, 1, 2, 1.20, 2.40),
(29, 2, 2, 1.00, 2.00),
(29, 19, 2, 0.55, 1.10),
(29, 7, 1, 2.00, 2.00),
(30, 5, 3, 3.75, 11.25),
(30, 41, 3, 1.00, 3.00),
(30, 10, 3, 1.20, 3.60),
(31, 4, 3, 0.90, 2.70),
(31, 45, 2, 1.10, 2.20),
(31, 2, 2, 1.00, 2.00),
(32, 24, 1, 2.50, 2.50),
(32, 39, 2, 0.60, 1.20),
(32, 12, 2, 1.40, 2.80),
(33, 6, 3, 1.50, 4.50),
(33, 28, 3, 1.50, 4.50),
(33, 53, 1, 2.00, 2.00),
(34, 17, 2, 3.20, 6.40),
(34, 4, 2, 0.90, 1.80),
(34, 10, 1, 1.20, 1.20),
(35, 15, 4, 6.50, 26.00),
(35, 13, 2, 1.30, 2.60),
(35, 5, 1, 3.75, 3.75),
(36, 2, 2, 1.00, 2.00),
(36, 18, 1, 0.55, 0.55),
(36, 1, 1, 1.20, 1.20),
(37, 5, 3, 3.75, 11.25),
(37, 12, 3, 1.40, 4.20),
(37, 55, 2, 1.50, 3.00),
(38, 13, 3, 1.30, 3.90),
(38, 9, 2, 2.80, 5.60),
(38, 50, 1, 1.40, 1.40),
(39, 4, 3, 0.90, 2.70),
(39, 41, 2, 1.00, 2.00),
(39, 37, 2, 1.50, 3.00),
(40, 15, 4, 6.50, 26.00),
(40, 44, 2, 1.10, 2.20),
(40, 6, 1, 1.50, 1.50),
(41, 1, 2, 1.20, 2.40),
(41, 7, 1, 2.00, 2.00),
(41, 20, 1, 2.40, 2.40),
(42, 10, 3, 1.20, 3.60),
(42, 17, 2, 3.20, 6.40),
(42, 52, 3, 1.30, 3.90),
(43, 3, 2, 2.50, 5.00),
(43, 14, 3, 1.10, 3.30),
(43, 23, 2, 2.10, 4.20),
(44, 2, 3, 1.00, 3.00),
(44, 5, 2, 3.75, 7.50),
(44, 55, 1, 1.50, 1.50),
(45, 15, 3, 6.50, 19.50),
(45, 56, 2, 0.90, 1.80),
(45, 7, 2, 2.00, 4.00),
(46, 13, 3, 1.30, 3.90),
(46, 5, 2, 3.75, 7.50),
(46, 52, 3, 1.30, 3.90),
(47, 1, 2, 1.20, 2.40),
(47, 11, 1, 4.20, 4.20),
(47, 30, 2, 1.50, 3.00),
(48, 41, 2, 1.00, 2.00),
(48, 49, 2, 1.10, 2.20),
(48, 23, 1, 2.10, 2.10),
(49, 4, 4, 0.90, 3.60),
(49, 29, 3, 1.10, 3.30),
(49, 12, 2, 1.40, 2.80),
(50, 7, 3, 2.00, 6.00),
(50, 52, 2, 1.30, 2.60),
(50, 14, 1, 1.10, 1.10),
(51, 11, 2, 4.20, 8.40),
(51, 4, 3, 0.90, 2.70),
(51, 6, 3, 1.50, 4.50),
(52, 23, 2, 2.10, 4.20),
(52, 31, 1, 2.30, 2.30),
(52, 14, 2, 1.10, 2.20),
(53, 6, 3, 1.50, 4.50),
(53, 51, 2, 1.10, 2.20),
(53, 9, 2, 2.80, 5.60),
(54, 15, 3, 6.50, 19.50),
(54, 1, 3, 1.20, 3.60),
(54, 7, 2, 2.00, 4.00),
(55, 4, 3, 0.90, 2.70),
(55, 13, 3, 1.30, 3.90),
(55, 45, 2, 1.10, 2.20),
(56, 2, 2, 1.00, 2.00),
(56, 18, 3, 0.55, 1.65),
(56, 1, 2, 1.20, 2.40),
(57, 5, 4, 3.75, 15.00),
(57, 7, 2, 2.00, 4.00),
(57, 40, 2, 0.60, 1.20),
(58, 3, 2, 2.50, 5.00),
(58, 56, 3, 0.90, 2.70),
(58, 45, 1, 1.10, 1.10),
(59, 9, 3, 2.80, 8.40),
(59, 12, 2, 1.40, 2.80),
(59, 28, 2, 1.50, 3.00),
(60, 11, 3, 4.20, 12.60),
(60, 5, 1, 3.75, 3.75),
(60, 55, 2, 1.50, 3.00);

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM stores;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM inventory;
SELECT COUNT(*) FROM orders; 
SELECT COUNT(*) FROM order_items;

SELECT * FROM orders LIMIT 5;
SELECT * FROM order_items LIMIT 5;

SELECT o.order_id,c.first_name,s.store_name,o.order_date,o.total_amount
FROM orders o
JOIN customers c ON o.cust_id = c.cust_id
JOIN stores s    ON o.store_id = s.store_id LIMIT 10;

SELECT s.store_id,s.store_name,s.region,SUM(o.total_amount) AS total_store_revenue
FROM orders o
JOIN stores s ON o.store_id = s.store_id GROUP BY s.store_id, s.store_name, s.region 
ORDER BY total_store_revenue DESC;

SELECT c.cust_id,CONCAT(c.first_name, ' ', c.last_name) AS customer_name,SUM(o.total_amount) AS 
total_spent FROM customers c JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id 
ORDER BY total_spent DESC LIMIT 5;

SELECT p.prod_id,p.prod_name,SUM(oi.line_total) AS product_revenue FROM products p
JOIN order_items oi ON p.prod_id = oi.prod_id GROUP BY p.prod_id, p.prod_name 
HAVING SUM(oi.line_total) > 50 ORDER BY product_revenue DESC;

SELECT cust_id,customer_name,total_spent,RANK() OVER (ORDER BY total_spent DESC) AS spend_rank
FROM (SELECT c.cust_id,CONCAT(c.first_name, ' ', c.last_name) AS customer_name,SUM(o.total_amount) AS total_spent
FROM customers c JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id) t ORDER BY spend_rank LIMIT 10;

SELECT c.cust_id,CONCAT(c.first_name, ' ', c.last_name) AS customer_name,COUNT(o.order_id) AS number_of_orders,
SUM(o.total_amount) AS total_spent,
CASE WHEN SUM(o.total_amount) >= 80 THEN 'High value' WHEN SUM(o.total_amount) BETWEEN 40 AND 79.99 THEN 'Medium value'
ELSE 'Low value' END AS customer_segment FROM customers c LEFT JOIN orders o ON c.cust_id = o.cust_id
GROUP BY c.cust_id ORDER BY total_spent DESC;

SELECT c.cust_id,CONCAT(c.first_name, ' ', c.last_name) AS customer_name,SUM(o.total_amount) AS total_spent
FROM customers c JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id
HAVING SUM(o.total_amount) > (SELECT AVG(customer_total) FROM (SELECT SUM(total_amount) AS customer_total
FROM orders GROUP BY cust_id) x) ORDER BY total_spent DESC;

SELECT s.store_name,p.prod_name,i.quantity_on_hand,i.reorder_level,
CASE WHEN i.quantity_on_hand <= i.reorder_level THEN 'REORDER NEEDED' ELSE 'Stock OK' END AS stock_status
FROM inventory i JOIN stores s ON i.store_id = s.store_id JOIN products p ON i.prod_id = p.prod_id
WHERE i.quantity_on_hand <= i.reorder_level ORDER BY s.store_name, p.prod_name;

SELECT o.store_id,s.store_name,DATE(o.order_date) AS order_day,SUM(o.total_amount) AS daily_sales,
SUM(SUM(o.total_amount)) OVER (PARTITION BY o.store_id ORDER BY DATE(o.order_date)) 
AS running_store_total FROM orders o JOIN stores s ON o.store_id = s.store_id 
GROUP BY o.store_id, s.store_name, DATE(o.order_date) ORDER BY o.store_id, order_day LIMIT 5;


EXPLAIN SELECT s.store_id,s.store_name,s.region,SUM(o.total_amount) AS total_store_revenue
FROM orders o JOIN stores s ON o.store_id = s.store_id GROUP BY s.store_id, s.store_name, s.region
ORDER BY total_store_revenue DESC;

EXPLAIN SELECT cust_id,customer_name,total_spent,RANK() OVER (ORDER BY total_spent DESC) AS spend_rank
FROM (SELECT c.cust_id,CONCAT(c.first_name, ' ', c.last_name) AS customer_name,SUM(o.total_amount) AS 
total_spent FROM customers c JOIN orders o ON c.cust_id = o.cust_id GROUP BY c.cust_id) t 
ORDER BY spend_rank LIMIT 10;


CREATE USER 'report_analyst'@'localhost' IDENTIFIED BY 'TescoEMP25#';

GRANT SELECT ON tesco_db.customers TO 'report_analyst'@'localhost';
GRANT SELECT ON tesco_db.orders TO 'report_analyst'@'localhost';
GRANT SELECT ON tesco_db.order_items TO 'report_analyst'@'localhost';
GRANT SELECT ON tesco_db.stores TO 'report_analyst'@'localhost';
GRANT SELECT ON tesco_db.products TO 'report_analyst'@'localhost';

CREATE USER 'inventory_clerk'@'localhost' IDENTIFIED BY 'InvPass123!';

GRANT SELECT, UPDATE ON tesco_db.inventory TO 'inventory_clerk'@'localhost';
GRANT SELECT ON tesco_db.products TO 'inventory_clerk'@'localhost';
GRANT SELECT ON tesco_db.stores TO 'inventory_clerk'@'localhost';

CREATE TABLE test_log (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    test_name VARCHAR(100) NOT NULL,
    test_description VARCHAR(255),
    expected_result VARCHAR(255),
    actual_result VARCHAR(255),
    test_date DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO test_log (test_name, test_description, expected_result, actual_result) VALUES
('FK orders->customers',
 'Insert order with non-existing cust_id should fail',
 'Error due to FK constraint',
 'Error generated as expected'),
('Check total_amount constraint',
 'Insert order with negative total_amount',
 'Insert rejected (CHECK fails)',
 'Insert rejected as expected'),
('Inventory uniqueness',
 'Insert duplicate (store_id, prod_id) row in inventory',
 'Insert rejected (unique constraint)',
 'Insert rejected as expected');
 
 SELECT * FROM test_log;
 
 describe customers;
 describe inventory;
 describe order_items;
 describe orders;
 describe products;
 describe stores;
