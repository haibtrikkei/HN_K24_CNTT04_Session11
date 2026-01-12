use social_network_pro;

select * from users;

-- Thủ tục thêm dữ liệu bảng users
delimiter //
create procedure proc_insert_users(
	username_in varchar(50), 
	full_name_in varchar(100), 
	gender_in enum('Nam','Nữ'),
	email_in varchar(100), 
	password_in varchar(100), 
	birthdate_in date, 
	hometown_in varchar(100), 
	created_at_in datetime
)
begin
	insert into users(username,full_name,gender,email,password,birthdate,hometown,created_at) values
    (username_in,full_name_in,gender_in,email_in,password_in,birthdate_in,hometown_in,created_at_in);
end //
delimiter ;

-- Chạy thủ tục
call proc_insert_users('cuongbg','Nguyễn Mạnh Cường','Nam','cuong@gmail.com','12345','2002-11-21','Bắc Giang','2026-01-12');

-- Thủ tục lấy hết dữ liệu từ bảng users
delimiter //
create procedure proc_get_all_users()
begin
	select * from users;
end //
delimiter ;

-- Gọi
call proc_get_all_users();

-- Thủ tục lấy dữ liệu từ bảng user có phân trang theo page và item_per_page
delimiter //
create procedure proc_get_users_page(
	page int,
    item_per_page int
)
begin
	declare offset_value int;
    set offset_value = (page-1)*item_per_page;
	select * from users limit item_per_Page offset offset_value;
end //
delimiter ;

-- Gọi thử
call proc_get_users_page(1,5);

call proc_get_users_page(2,8);

call proc_get_users_page(5,3);

-- Tham số out
-- Viết thủ tục lấy dữ liệu từ bảng users, hiển thị thêm có bao nhiêu nam
-- bao nhiêu nữ, sử dụng tham số out
delimiter //
create procedure proc_users_gender(
	out total_male int,
    out total_female int
)
begin
	select * from users;
    set total_male = (select count(*) from users where gender='Nam');
    set total_female = (select count(*) from users where gender='Nữ');
end //
delimiter ;








