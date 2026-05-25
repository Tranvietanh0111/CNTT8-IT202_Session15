-- 1. tạo cơ sở dữ liệu nếu chưa tồn tại
create database rikkeifood_db;
use rikkeifood_db;


-- 2. xóa bảng cũ 
drop table orders;
drop table foods;
drop table restaurants;
drop table users;


-- thực thể 1: users (người dùng)
create table users (
  user_id int auto_increment primary key,
  full_name varchar(100) not null,
  email varchar(100) not null unique,
  phone varchar(15) not null,
  wallet_balance decimal(10, 2) default 0.00 check (wallet_balance >= 0),
  created_at timestamp default current_timestamp
);


-- thực thể 2: restaurants (cửa hàng / nhà hàng)
create table restaurants (
	restaurant_id int auto_increment primary key,
	restaurant_name varchar(150) not null,
	address varchar(255) not null,
	rating decimal(2, 1) default 5.0 check (rating >= 0.0 and rating <= 5.0),
	is_active tinyint(1) default 1
);


-- thực thể 3: foods (món ăn)
create table foods (
  food_id int auto_increment primary key,
  restaurant_id int not null references restaurants(restaurant_id) on delete cascade,
  food_name varchar(150) not null,
  price decimal(10, 2) not null check (price > 0),
  stock_quantity int default 99 check (stock_quantity >= 0),
  is_available tinyint(1) default 1
);


-- thực thể 4: orders (đơn hàng)
create table orders (
	order_id int auto_increment primary key,
	user_id int not null references users(user_id),
	restaurant_id int not null references restaurants(restaurant_id) on delete restrict,
	total_amount decimal(10, 2) not null check (total_amount >= 0),
	order_status enum('pending', 'preparing', 'shipping', 'completed', 'cancelled') default 'pending',
	order_date timestamp default current_timestamp
);

insert into users (full_name, email, phone, wallet_balance) values
('nguyen van a', 'vana@gmail.com', '0912345678', 500000.00),
('tran thi b', 'thib@gmail.com', '0923456789', 120000.00),
('le van c', 'vanc@gmail.com', '0934567890', 0.00),
('pham minh d', 'minhd@gmail.com', '0945678901', 250000.00),
('hoang thi e', 'thie@gmail.com', '0956789012', 1050000.00),
('vu hoang f', 'hoangf@gmail.com', '0967890123', 50000.00),
('do thi g', 'thig@gmail.com', '0978901234', 320000.00),
('bui van h', 'vanh@gmail.com', '0989012345', 75000.00),
('dang thi i', 'thii@gmail.com', '0990123456', 0.00),
('ngo van k', 'vank@gmail.com', '0901234567', 1500000.00);


-- chèn dữ liệu cho bảng restaurants (10 nhà hàng)
insert into restaurants (restaurant_name, address, rating, is_active) values
 ('bun cha obama', '24 le van huu, hai ba trung, ha noi', 4.8, 1),
 ('phở thìn bờ hồ', '61 dinh tien hoang, hoan kiem, ha noi', 4.5, 1),
 ('com tam cali', '123 nguyen hue, quan 1, tp hcm', 4.2, 1),
 ('pizza hut cầu giấy', '222 xuan thuy, cau giay, ha noi', 4.0, 1),
 ('gà rán kfc kim mã', '102 kim ma, ba dinh, ha noi', 4.1, 1),
 ('bánh mì huỳnh hoa', '26 le thi rieng, quan 1, tp hcm', 4.9, 1),
 ('trà sữa dingtea', '88 tran dai nghia, hai ba trung, ha noi', 3.9, 1),
 ('sushi kei', 'tầng 3 aeon mall long bien, ha noi', 4.4, 1),
 ('lẩu phan', '7 đào duy anh, dong da, ha noi', 4.3, 1),
 ('cơm niêu sài gòn', '59 ho xuan huong, quan 3, tp hcm', 4.6, 1);


-- chèn dữ liệu cho bảng foods (10 món ăn phân bổ ở các nhà hàng)
insert into foods (restaurant_id, food_name, price, stock_quantity, is_available) values
 (1, 'bún chả đặc biệt', 60000.00, 50, 1),
 (1, 'nem cua bể', 20000.00, 100, 1),
 (2, 'phở bò tái lăn', 55000.00, 30, 1),
 (3, 'cơm tấm sườn bì chả', 65000.00, 40, 1),
 (4, 'pizza hải sản cỡ vừa', 189000.00, 15, 1),
 (5, 'combo gà rán 2 miếng', 89000.00, 60, 1),
 (6, 'bánh mì thập cẩm', 58000.00, 120, 1),
 (7, 'trà sữa trân châu ô long', 45000.00, 200, 1),
 (9, 'buffet lẩu bò 199k', 199000.00, 80, 1),
 (10, 'cơm niêu đập', 75000.00, 25, 1);


-- chèn dữ liệu cho bảng orders (10 đơn hàng giả lập các tình huống)
insert into orders (user_id, restaurant_id, total_amount, order_status) 
values
(1, 1, 140000.00, 'completed'), -- user 1 mua ở nhà hàng 1 (2 bún chả + 1 nem)
(1, 4, 189000.00, 'shipping'),  -- user 1 mua tiếp đơn thứ hai ở nhà hàng 4
(2, 2, 55000.00, 'completed'),  -- user 2 mua phở
(4, 3, 65000.00, 'preparing'),  -- user 4 đơn đang chuẩn bị
(5, 6, 116000.00, 'completed'), -- user 5 mua 2 bánh mì huỳnh hoa
(5, 9, 398000.00, 'completed'), -- user 5 đi ăn lẩu với bạn
(7, 7, 45000.00, 'pending'),    -- user 7 đang chờ duyệt trà sữa
(8, 5, 89000.00, 'cancelled'),  -- user 8 hủy đơn gà rán
(10, 10, 150000.00, 'completed'),-- user 10 mua 2 phần cơm niêu
(10, 1, 60000.00, 'pending');   -- user 10 đặt thêm bún chả


-- phần 3: bài tập truy vấn cơ bản
-- mục a: truy vấn dữ liệu cơ bản (select, where, order by) 
-- bài 1: xem toàn bộ thực đơn món ăn đang mở bán
select *
from foods
where is_available = 1;

-- bài 2: lọc các nhà hàng có chất lượng dịch vụ cao nhất
select *
from restaurants
where rating >= 4.5;

-- bài 3: kiểm tra danh sách khách hàng có số dư ví điện tử lớn
select *
from users
where wallet_balance > 200000;

-- mục b: truy vấn thống kê và đếm dữ liệu (count, limit)  
-- bài 4: kiểm tra các đơn hàng mới phát sinh đang chờ duyệt 
select *
from orders
where order_status = 'pending'
order by order_status desc 
limit 5;

-- bài 5: thống kê số lượng đối tác nhà hàng đang hoạt động
select count(restaurant_id) as 'total_restaurant'
from restaurants
where is_active = 1;


-- phần 4: bài tập truy vấn nâng cao & logic nghiệp vụ
-- mục a: truy vấn nâng cao (join, group by, subquery)
-- bài 1: thống kê doanh thu theo từng nhà hàng
select r.restaurant_id,r.restaurant_name, sum(o.total_amount)
from restaurants r join orders o on r.restaurant_id = o.restaurant_id
where order_status = 'completed'
group by r.restaurant_id,r.restaurant_name;

-- bài 2: tìm khách hàng "vip" chi tiêu nhiều nhất
select u.user_id,u.full_name , sum(o.total_amount) as total_spent
from users u join orders o on u.user_id = o.user_id
group by u.user_id,u.full_name 
order by sum(o.total_amount) desc
limit 3;

-- bài 3: tìm các món ăn có giá cao hơn mức giá trung bình (ứng dụng subquery độc lập)
select food_id, food_name, price
from foods
where price > (
    select avg(price)
    from foods
);

-- bài 4: tìm kiếm nhà hàng "ế" chưa có đơn hàng nào
select r.restaurant_id,
       r.restaurant_name,
       r.address
from restaurants r
left join orders o
on r.restaurant_id = o.restaurant_id
where o.order_id is null;


-- mục b: thủ tục lưu trữ (stored procedure)
-- bài 5: procedure lấy danh sách món ăn của một nhà hàng
delimiter //
create procedure sp_get_foods_by_restaurant(
    in p_restaurant_id int
)
begin
    select food_id,
           food_name,
           price,
           stock_quantity,
           is_available
    from foods
    where restaurant_id = p_restaurant_id;
end //
delimiter ;
call sp_get_foods_by_restaurant(1);

-- bài 6: procedure kiểm tra và nạp tiền vào ví điện tử
delimiter //
create procedure sp_topup_wallet(
    in p_user_id int,
    inout p_amount decimal(10,2)
)
begin
    declare current_balance decimal(10,2);
    select wallet_balance
    into current_balance
    from users
    where user_id = p_user_id;
    update users
    set wallet_balance = wallet_balance + p_amount
    where user_id = p_user_id;
    set p_amount = current_balance + p_amount;
end //
delimiter ;

set @money = 100000;
call sp_topup_wallet(1, @money);
select @money as new_balance;


-- mục c: kích hoạt
-- bài 7: tự động khóa món ăn khi số lượng tồn kho bằng 0
delimiter //
create trigger trg_auto_disable_food
before update
on foods
for each row
begin
    if new.stock_quantity = 0 then
        set new.is_available = 0;
    end if;
end //
delimiter ;

update foods
set stock_quantity = 0
where food_id = 1;

-- bài 8: ngăn chặn tạo đơn hàng khi ví người dùng không đủ tiền
delimiter //
create trigger trg_check_wallet_before_order
before insert
on orders
for each row
begin
    declare user_balance decimal(10,2);
    select wallet_balance
    into user_balance
    from users
    where user_id = new.user_id;
    if user_balance < new.total_amount then
        signal sqlstate '45000'
        set message_text = 'so du vi khong du de thanh toan';
    end if;
end //
delimiter ;

insert into orders (
    user_id,
    restaurant_id,
    total_amount,
    order_status
)
values (3, 1, 100000, 'pending');


-- mục d: giao dịch và toàn vẹn dữ liệu 
-- bài 9: quy trình xử lý thanh toán đơn hàng tự động 
delimiter //
create procedure sp_complete_order(
    in p_order_id int
)
begin
    declare v_user_id int;
    declare v_amount decimal(10,2);
    declare v_balance decimal(10,2);
    start transaction;
    select user_id, total_amount
    into v_user_id, v_amount
    from orders
    where order_id = p_order_id;
    select wallet_balance
    into v_balance
    from users
    where user_id = v_user_id;
    if v_balance < v_amount then
        rollback;
        signal sqlstate '45000'
        set message_text = 'khong du tien trong vi';
    else
        update users
        set wallet_balance = wallet_balance - v_amount
        where user_id = v_user_id;
        update orders
        set order_status = 'completed'
        where order_id = p_order_id;
        commit;
    end if;
end //
delimiter ;

call sp_complete_order(10);

-- bài 10: xử lý hủy đơn và hoàn tiền khi xảy ra sự cố
delimiter //
create procedure sp_cancel_order(
    in p_order_id int
)
begin
    declare v_user_id int;
    declare v_amount decimal(10,2);
    declare exit handler for sqlexception
    begin
        rollback;
    end;
    start transaction;
    select user_id, total_amount
    into v_user_id, v_amount
    from orders
    where order_id = p_order_id;
    update users
    set wallet_balance = wallet_balance + v_amount
    where user_id = v_user_id;
    signal sqlstate '45000'
    set message_text = 'gia lap loi giao dich';
    update orders
    set order_status = 'cancelled'
    where order_id = p_order_id;
    commit;
end //
delimiter ;

call sp_cancel_order(2);

-- bài 11: procedure tích hợp transaction hoàn chỉnh
delimiter //
create procedure sp_place_order(
    in p_user_id int,
    in p_food_id int,
    in p_quantity int
)
begin
    declare v_restaurant_id int;
    declare v_price decimal(10,2);
    declare v_stock int;
    declare v_total decimal(10,2);
    declare exit handler for sqlexception
    begin
        rollback;
    end;
    start transaction;
    select restaurant_id,price,stock_quantity
    into v_restaurant_id,v_price,v_stock
    from foods
    where food_id = p_food_id;
    if v_stock < p_quantity then
        signal sqlstate '45000'
        set message_text = 'mon an khong du so luong';
    end if;
    set v_total = v_price * p_quantity;
    update foods
    set stock_quantity = stock_quantity - p_quantity
    where food_id = p_food_id;
    insert into orders(
        user_id,
        restaurant_id,
        total_amount,
        order_status
    )
    values(p_user_id,v_restaurant_id,v_total,'pending');
    commit;
end //
delimiter ;

call sp_place_order(1, 1, 2);
call sp_place_order(1, 1, 1000);