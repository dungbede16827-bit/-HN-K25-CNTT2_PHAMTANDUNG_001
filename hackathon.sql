create database GameShow;
use GameShow;

-- bảng trò chơi
create table Games (
game_id varchar(5) primary key not null,
game_name varchar(100) not null,
genre varchar(50) not null,
developer varchar(100) not null

);

-- bảng trận đấu  
create table Matches (
match_id varchar(5) UNIQUE not null primary key ,
game_id varchar(5) not null ,
arena_name varchar(50) not null,
start_time datetime not null ,
entry_fee decimal(10,2) not null,
foreign key (game_id) references Games(game_id)
);

-- bảng người chơi
create table Players  (
player_id varchar(5) UNIQUE not null primary key ,
nickname varchar(100) not null,
email varchar(100) not null,
rank_level varchar(50) not null
);

-- Bảng đăng ký thi đấu 
create table Registrations  (
reg_id int primary key not null auto_increment,
match_id varchar(5) not null  ,
player_id varchar(5) not null  ,
team_name varchar(50) not null ,
status varchar(20) not null,

foreign key (match_id) references Matches(match_id) on delete cascade,
foreign key (player_id) references Players(player_id) on delete cascade

);

insert into Games(game_id,game_name,genre,developer) 
value ('G01','League of Legends','MOBA','Riot'),
		('G02','Valorant','FPS','Riot'),
        ('G03','DOTA 2','MOBA','Valve'),
        ('G04','CS2','FPS','Valve');
        
insert into Matches(match_id,game_id,arena_name,start_time,entry_fee) 
value ('S01','G01','Stadium A','2025-11-10 18:00:00',500000.00),
		('S02','G02','Studio B','2025-11-10 20:00:00',300000.00),
        ('S03','G03','Stadium A','2025-11-11 09:00:00',200000.00),
        ('S04','G04','Online Server','2025-11-12 14:00:00',150000.00);
        
insert into Players(player_id,nickname,email,rank_level)
value ('P01','Faker','faker@t1.com','Challenger'),
		('P02','TenZ','tenz@sentinels.com','Radiant'),
        ('P03','S1mple','simple@navi.com','Global Elite');
        
insert into Registrations(match_id,player_id,team_name,status)
value ('S01','P01','T1','Confirmed'),
		('S02','P02','Sentinels','Confirmed'),
        ('S01','P03','NAVI','Canceled'),
        ('S04','P01','T1','Confirmed'),
        ('S03','P02','MixTeam','Pending');

-- 3.tăng lệ phí lên 15%	
update Matches
set entry_fee = entry_fee * 1.15 ;
-- 4. cập nhật rank cho faker
update Players
set rank_level =  'Legendary'
where nickname = 'Faker';
-- 5. xóa tất cả các đơn đăng ký có canceled
delete from Registrations
where status = 'Canceled';
-- 6. thêm răng buộc cho cột entry_fee trong bảng matches
alter table Matches
add constraint chk_entry_fee 
Check (entry_fee >= 0);
-- 7. thiết lập giá trị mặc định cho cột status trong bảng  Registrations  là Pending nếu kh nhập trạng thái
alter table Registrations 
modify status varchar(50) default 'Pending';
-- 8.thêm cột quốc tịch vào players 
alter table Players 
add  nationality varchar(50);
-- 9. liệt kê các trò chơi thuộc thể loại MOBA 
select * 
from Games
where genre ='MOBA';
-- 10. lấy thông tin nickname, email những người có tên chứu ký tự 'e'
select nickname,email 
from Players
where nickname like '%e%';
-- 11 hiển thị danh sách sắp xếp theo thời gian giảm dần
select match_id,arena_name, start_time
from Matches
order by start_time desc;
-- 12. lấy ra 3 trận đấu có lệ phí thấp nhất
select * 
from Matches
order by entry_fee asc
limit 3;
-- 13. bỏ qua 2 game đầu tiên và lấy 2 game tiếp theo
select game_name,genre 
from Games
limit 2 offset 1;
-- 14. giảm 20 % lệ phí cho tất cả các trân diễn ra tại 'Online Server'.
update Matches
set entry_fee = entry_fee * 0.8
where arena_name =  'Online Server';
-- 15. chuyển đổi nick name thành in hoa 
update  Players 
set nickname = upper(nickname);
-- 16. xóa tất cả các trận đấu có phí bằng 0 
delete
from Matches
where entry_fee = 0;
-- 17. hiển thị danh sách các đơn đăng kí confirmer
select r.reg_id, p.nickname, game_name , team_name 
from Registrations r
join Players p on r.player_id = p.player_id
join Matches m on r.match_id = m.match_id
join Games g on m.game_id = g.game_id
where  status = 'Confirmed';
-- 18. liệt kê tất cả trò chơi thời gian thi đấu tương ứng hiển thị game chưa có trận đấu xắp xếp lịch
select g.game_name , m.start_time
from Games g
left join Matches m on g.game_id = m.game_id;
-- 19. tổng số đơn đăng kí theo từng trạng thái status 
select status , count(*) as tong_don_dang_ky
from Registrations
group by status;
-- 20. thông kê số lượng trận đấu mà mỗi người đăng ký hiển thị 2 trận trở lên
select p.player_id,p.nickname , count(r.match_id) as so_tran_dk
from Registrations r
join Players p on r.player_id = p.player_id
group by p.player_id , p.nickname
having count(r.match_id) >= 2;
 -- 21. thông tin các trận đâu có lệ phí thấp hơn lệ phí trung bình
 select * 
 from Matches
 where entry_fee < (select avg(entry_fee) from Matches );
 -- 22. hiện thị tên và rank của những người chơi đăng ký tham gia liên minh
 select p.nickname , p.rank_level 
 from Players p
 join Registrations r on r.player_id = p.player_id
 join Matches m on r.match_id = m.match_id
 join Games g on m.game_id = g.game_id
 where game_name = 'League of Legends';
-- 23. liệt kê các trận đấu diễn ra vào tháng 11 2025
select * 
from Matches
where month(start_time) = 11
and year(start_time) = 2025;
    

       



