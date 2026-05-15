-- Cập nhật status của các đội bóng có giá trị đội hình dưới 900,000,000 thành 'Relegated'.
-- Cập nhật ticket_sold thành 0 cho các trận đấu diễn ra trong tháng 11/2025 mà số vé đang để trống (NULL). 
-- PHẦN 3: Truy vấn dữ liệu (55 điểm)
-- Cơ bản (25 điểm):
-- Liệt kê các cầu thủ có mức lương tuần từ 200,000 đến 400,000 Euro.
-- Lấy full_name, position của cầu thủ có họ 'b' .
-- Hiển thị team_name, stadium, sắp xếp theo market_value giảm dần.
-- Lấy ra 3 cầu thủ trẻ nhất (dựa trên birth_year).
-- Hiển thị danh sách các trận đấu diễn ra trong tháng 11/2025.
-- Tìm đội bóng có tên bắt đầu bằng 'Man' hoặc kết thúc bằng 'City'.
-- Lấy thông tin cầu thủ có số bàn thắng trong một trận đấu từ 1 đến 3 bàn.
-- Sắp xếp danh sách đội bóng theo tên sân vận động (stadium) từ A-Z..
-- Nâng cao (30 điểm):
-- Hiển thị match_id, full_name (cầu thủ), goals, match_date của các cầu thủ thuộc quốc tịch 'Na Uy'.
-- Thống kê mỗi quốc tịch (nationality) hiện có bao nhiêu cầu thủ trong giải đấu.
-- Liệt kê tên đội bóng và tổng số trận đấu mà họ đã tham gia với tư cách là đội chủ nhà (hiển thị cả đội chưa đá trận chủ nhà nào).
-- Tìm các cầu thủ chưa từng ghi bàn hoặc kiến tạo trong bất kỳ trận đấu nào.
-- Tính tổng số tiền lương tuần mà mỗi đội bóng phải chi trả (dựa trên danh sách cầu thủ hiện có).
-- Hiển thị tên các cầu thủ đã từng ghi bàn trong từ 2 trận đấu khác nhau trở lên.
-- Tìm cầu thủ có mức lương tuần cao nhất giải đấu.
-- Liệt kê thông tin các trận đấu có sự tham gia của đội 'Manchester City' và có số vé bán ra trên 50,000.  



create database BaiTapTuLuyen;
use BaiTapTuLuyen;

create table teams (
    team_id varchar(5) primary key,
    team_name varchar(100) not null unique,
    stadium varchar(100) not null,
    coach varchar(100) not null,
    market_value decimal(15,2) not null,
    status varchar(20) not null
);

create table players (
    player_id varchar(5) primary key,
    full_name varchar(100) not null,
    position varchar(50) not null,
    nationality varchar(50) not null,
    team_id varchar(5) not null,
    salary decimal(15,2) not null,
    foreign key (team_id) references teams(team_id)
);

create table matches (
    match_id int primary key auto_increment,
    team_id varchar(5) not null,
    opponent_name varchar(100) not null,
    match_date datetime not null,
    ticket_sold int,
    foreign key (team_id) references teams(team_id)
);

create table statistics (
    stat_id int primary key auto_increment,
    match_id int not null,
    player_id varchar(5) not null,
    goals int default 0,
    assists int default 0,
    foreign key (match_id) references matches(match_id),
    foreign key (player_id) references players(player_id)
);

-- Thêm ràng buộc
alter table teams
add check (market_value > 0);

-- Thiet lap default
alter table teams
modify status varchar(20) not null default 'Active';

-- Then cot
alter table players
add birth_year int;

-- insert Du lieu

insert into teams (team_id, team_name, stadium, coach, market_value, status)
values
('t01', 'manchester city', 'etihad', 'pep guardiola', 1200000000.00, 'active'),
('t02', 'arsenal', 'emirates', 'mikel arteta', 1100000000.00, 'active'),
('t03', 'liverpool', 'anfield', 'arne slot', 900000000.00, 'active'),
('t04', 'manchester united', 'old trafford', 'erik ten hag', 850000000.00, 'suspended'),
('t05', 'chelsea', 'stamford bridge', 'enzo maresca', 950000000.00, 'active');

insert into players (player_id, full_name, position, nationality, team_id, salary, birth_year)
values
('p01', 'erling haaland', 'tiền đạo', 'na uy', 't01', 400000.00, 2000),
('p02', 'bukayo saka', 'tiền vệ', 'anh', 't02', 300000.00, 2001),
('p03', 'mohamed salah', 'tiền đạo', 'ai cập', 't03', 350000.00, 1992),
('p04', 'bruno fernandes', 'tiền vệ', 'bồ đào nha', 't04', 250000.00, 1994),
('p05', 'cole palmer', 'tiền đạo', 'anh', 't05', 150000.00, 2002);

insert into matches (match_id, team_id, opponent_name, match_date, ticket_sold)
values
(1, 't01', 'arsenal', '2025-11-10 20:00:00', 55000),
(2, 't03', 'manchester united', '2025-11-12 18:30:00', 60000),
(3, 't05', 'manchester city', '2025-11-15 22:00:00', 40000),
(4, 't02', 'liverpool', '2025-12-01 21:00:00', 60000);

insert into statistics (stat_id, match_id, player_id, goals, assists)
values
(1, 1, 'p01', 2, 0),
(2, 1, 'p02', 1, 1),
(3, 2, 'p03', 1, 0),
(4, 3, 'p01', 1, 0),
(5, 3, 'p05', 0, 1);

-- Cap nhap
update teams
set coach = 'Ruud van Nistelrooy'
where team_id = 't04';

-- Tang luong 
set sql_safe_updates = 0;
update players
set salary = salary * 1.1
where nationality = 'anh';

-- Xoa 
delete from statistics
where goals = 0 and assists = 0;

update teams
set status = 'relegated'
where market_value < 900000000;

update matches
set ticket_sold = 0
where ticket_sold is null
  and month(match_date) = 11
  and year(match_date) = 2025;
  
  select *
from players
where salary between 200000 and 400000;

select full_name, position
from players
where full_name like '%b%';

select team_name, stadium
from teams
order by market_value desc;

select *
from players
order by birth_year desc
limit 3;

select *
from matches
where month(match_date) = 11
  and year(match_date) = 2025;
  
  select *
from teams
where team_name like 'man%'
   or team_name like '%city';	
   
   select *
from statistics
where goals between 1 and 3;

select *
from teams
order by stadium asc;

select m.match_id, p.full_name, s.goals, m.match_date
from statistics s
join players p on s.player_id = p.player_id
join matches m on s.match_id = m.match_id
where p.nationality = 'na uy';

select nationality, count(*) as total_players
from players
group by nationality;

select t.team_name, count(m.match_id) as home_matches
from teams t
left join matches m on t.team_id = m.team_id
group by t.team_name;

select p.*
from players p
left join statistics s on p.player_id = s.player_id
where s.player_id is null;


select team_id, sum(salary) as total_salary
from players
group by team_id;

select p.full_name
from players p
join statistics s on p.player_id = s.player_id
where s.goals > 0
group by p.full_name
having count(distinct s.match_id) >= 2;


select *
from players
order by salary desc
limit 1;

select m.*
from matches m
join teams t on m.team_id = t.team_id
where t.team_name = 'manchester city'
  and m.ticket_sold > 50000;

 
