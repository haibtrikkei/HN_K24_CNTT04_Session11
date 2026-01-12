-- 2) Tạo một view với tên view_user_activity_status hiển thị các cột:  user_id , username, gender, created_at, status
create view view_user_activity_status
as
select user_id,username,gender,created_at, case 
when exists (select user_id from posts where user_id=users.user_id)
or exists(select distinct user_id from comments where user_id = users.user_id) then 'avtive'
when not exists (select distinct user_id from posts where user_id=users.user_id)
or not exists(select distinct  user_id from comments where user_id = users.user_id) then 'Inactive' end as status
from users;

-- chạy thử
select * from view_user_activity_status;

-- 3) 4)Truy vấn view view_user_activity_status để thống kê số lượng người dùng theo 
-- từng trạng thái (Active, Inactive). Thông tin bao gồm: Tên trạng thái (status) 
-- và Số lượng người dùng (user_count), sắp xếp theo số lượng người dùng giảm dần.
select status,count(user_id) as user_count from view_user_activity_status
group by status
order by count(user_id) desc;
