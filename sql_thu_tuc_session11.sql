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

-- Gọi thủ tục có thêm tham số out
call proc_users_gender(@total_male,@total_female);
select @total_male as 'Tổng số nam',@total_female as 'Tổng số nữ';

-- ---------------------- Phần thực hành --------------
create table doi_bong(
	ma_doi_bong char(15) not null primary key,
	ten_doi_bong varchar(100) not null unique
);

create table tt_thi_dau(
		ma_tran_dau int not null,
    	ngay_thi_dau date,
    	ma_doi_bong char(15) not null,
    	so_ban_thang int check(so_ban_thang>=0),
		so_ban_thua int check(so_ban_thua>=0),
    	diem int check(diem>=0 and diem<=3),
	primary key(ma_tran_dau,ma_doi_bong)
);

insert into doi_bong(ma_doi_bong,ten_doi_bong) values
('MU','Manchester United'),
('ARS','Arsenal'),
('LIV','Liverpool');

insert into tt_thi_dau(ma_tran_dau,ngay_thi_dau,ma_doi_bong,so_ban_thang,so_ban_thua) values
(1,'2025-10-22','MU',3,1),
(1,'2025-10-22','ARS',1,3),
(2,'2025-10-30','MU',2,2),
(2,'2025-10-30','LIV',2,2),
(3,'2025-11-10','ARS',0,2),
(3,'2025-11-10','LIV',2,0);

-- 1.	Thủ tục thêm 1 đội bóng mới
delimiter //
create procedure proc_insert_foot_ball(
	ma_doi_bong_in char(15),
	ten_doi_bong_in varchar(100)
)
begin
	insert into doi_bong(ma_doi_bong,ten_doi_bong) values
    (ma_doi_bong_in,ten_doi_bong_in);
end //
delimiter ;

-- gọi thủ tục thêm dữ liệu đội bóng
call proc_insert_foot_ball('crp','Cryptal Palace');

-- 2.	Thủ tục cập nhật thông tin 1 đội bóng
delimiter //
create procedure proc_update_foot_ball(
	ma_doi_bong_in char(15),
	ten_doi_bong_in varchar(100)
)
begin
	update doi_bong set ten_doi_bong = ten_doi_bong_in where 
    ma_doi_bong = ma_doi_bong_in;
end //
delimiter ;

-- 3.	Thủ tục xoá thông tin đội bóng
delimiter //
create procedure proc_delete_foot_ball(
	ma_doi_bong_in char(15)
)
begin
	delete from doi_bong where ma_doi_bong = ma_doi_bong_in;
end //
delimiter ;

-- 4.	Thủ tục lấy dữ liệu đội bóng, có phân trang
delimiter //
create procedure proc_get_foot_ball_page(
	page int,
	item_per_page int    
)
begin
	declare offset_value int default (page-1)*item_per_page;
	select * from doi_bong limit item_per_page offset offset_value;
end //
delimiter ;

-- call thử phân trang
call proc_get_foot_ball_page(1,3);

-- 5.	Thủ tục thêm mới thông tin thi đấu
delimiter //
create procedure proc_insert_maching_info(
	ma_tran_dau_in int,
	ngay_thi_dau_in date,
	ma_doi_bong_in char(15),
	so_ban_thang_in int,
	so_ban_thua_in int
)
begin
	insert into tt_thi_dau(ma_tran_dau,ngay_thi_dau,ma_doi_bong,so_ban_thang,so_ban_thua) values
	(ma_tran_dau_in,ngay_thi_dau_in,ma_doi_bong_in,so_ban_thang_in,so_ban_thua_in);
end //
delimiter ;

-- 6.	Thủ tục cập nhật dữ liệu điểm 
-- (thắng – 3 điểm, hoà – 1 điểm, thua – 0 điểm)
delimiter //
create procedure proc_update_maching_mark()
begin
	update tt_thi_dau set diem = (
		case when so_ban_thang>so_ban_thua then 3
        when so_ban_thang = so_ban_thua then 1
        when so_ban_thang < so_ban_thua then 0 end
    );
end //
delimiter ;

-- 7.	Thủ tục lấy dữ liệu thông tin thi đấu theo mã trận đấu
delimiter //
create procedure proc_get_maching_info_by_id(
	ma_tran_dau_in int
)
begin
	select * from tt_thi_dau where ma_tran_dau = ma_tran_dau_in;
end //
delimiter ;

-- 8.	Thủ tục thống kê số trận đấu, số trận thắng, 
-- số trận thua, số trận hoà, hệ số bàn thắng, điểm

-- Chạy thủ tục cập nhật điểm trước
call proc_update_maching_mark()


delimiter //
create procedure proc_summarize_maching()
begin
	select db.ma_doi_bong,db.ten_doi_bong,
    (select count(ma_doi_bong) from tt_thi_dau where ma_doi_bong=db.ma_doi_bong) as 'Số trận đấu',
    (select count(ma_doi_bong) from tt_thi_dau where ma_doi_bong=db.ma_doi_bong
    and diem=3) as 'Số trận thắng',
    (select count(ma_doi_bong) from tt_thi_dau where ma_doi_bong=db.ma_doi_bong
    and diem=0) as 'Số trận thua',
    (select count(ma_doi_bong) from tt_thi_dau where ma_doi_bong=db.ma_doi_bong
    and diem=1) as 'Số trận hoà',
    (select sum(so_ban_thang)-sum(so_ban_thua) from tt_thi_dau where ma_doi_bong=db.ma_doi_bong)
    as 'Hệ số bàn thắng',
    (select sum(diem) from tt_thi_dau where ma_doi_bong=db.ma_doi_bong) as 'Tổng điểm'
    from doi_bong db;
end //
delimiter ;







