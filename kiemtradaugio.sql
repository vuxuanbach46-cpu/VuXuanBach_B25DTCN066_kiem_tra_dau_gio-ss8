use demoss2 ;


create table Department (
	dept_id int PRIMARY KEY AUTO_INCREMENT, 
    dept_name varchar(100) not null ,
    location varchar(100)
);

create table Employee (
	emp_id int primary key auto_increment ,
    emp_name varchar(100) not null ,
    gender int default 1 ,
    birth_date date ,
    salary DECIMAL(10,2),
    dept_id int ,
    foreign key (dept_id) references Department(dept_id)
);

create table Project (
	project_id int primary key auto_increment ,
    project_name varchar(150) not null ,
    emp_id int ,
    foreign key (emp_id) references Employee(emp_id) ,
    start_date datetime default current_timestamp ,
    end_date date 
);

alter table Employee
add email varchar(100) unique ;

alter table Project
modify project_name varchar(200);

alter table Project
modify end_date date check(end_date > start_date);

insert into Department(dept_name , location) 
values ('IT' , 'Ha Noi') ,
('HR' , 'HCM'),
('Marketing' , 'Da Nang') ;

insert into Employee(emp_name , gender , birth_date , salary , dept_id , email) 
values ('Nguyen Van A' , 1 , '1990-01-15' , 1500 , 1 , 'a@gmail.com') ,
('Tran Thi B' , 0 , '1995-05-20' , 1200 , 1 , 'b@gmail.com') ,
('Le Minh C' , 1 , '1988-10-10' , 2000 , 2 , 'c@gmail.com') ,
('Pham Thi D' , 0 , '1992-12-05' , 1800 , 3 , 'd@gmail.com') ;

insert into Project(project_name,emp_id , start_date , end_date)
values ('Website Redesign' , 1 , '2024-01-01' , '2024-06-01') ,
('Recruitment System' , 3 , '2024-02-01' , '2024-08-01'),
('Marketing Campaign' , 4 , '2024-03-01' , null);

--  Tăng salary thêm 200 cho tất cả nhân viên thuộc phòng ban 'IT' (dept_id = 1).
select e.emp_name , d.dept_name 
from Employee e
join Department d
on e.dept_id = d.dept_id 
where d.dept_name = 'IT';

update Employee
set salary = salary + 200 
where dept_id = 1 ;

SET SQL_SAFE_UPDATES = 0;

-- Cập nhật end_date thành '2024-12-31' cho các dự án đang có giá trị NULL.
update Project
set end_date = '2024-12-31'
where end_date is null ;

-- Xóa các dự án có ngày bắt đầu (start_date) trước ngày '2024-02-01'
delete from Project
where start_date < '2024-02-01' ;

-- CASE & AS: Hiển thị emp_name, email và cột gender_name (Nếu gender = 1 là 'Nam', 0 là 'Nữ').
select emp_name , email , 
case 
	when gender = 1 then 'Nam'
    when gender = 0 then 'Nữ'
end as gender_name 
from Employee ;

-- Hàm hệ thống: Lấy danh sách nhân viên: emp_name viết hoa toàn bộ và một cột tính tuổi hiện tại

-- INNER JOIN: Hiển thị emp_name, salary và dept_name của từng nhân viên.
select Employee.emp_name , Employee.salary , Department.dept_name
from Department
inner join Employee 
on Department.dept_id = Employee.dept_id ;

-- ORDER BY & LIMIT: Lấy thông tin 2 nhân viên có mức lương cao nhất, sắp xếp giảm dần 
select * 
from Employee
order by salary desc 
limit 2;

-- GROUP BY & HAVING: Thống kê số lượng nhân viên theo từng phòng ban, 
-- chỉ hiển thị phòng ban có từ 2 nhân viên trở lên.
	
select d.dept_name , COUNT(e.emp_id) AS total_emp
from Department d
join Employee e 
on d.dept_id = e.dept_id 
GROUP BY d.dept_id, d.dept_name  
HAVING COUNT(e.emp_id) >= 2;

-- Scalar Subquery: Tìm những nhân viên có mức lương cao hơn mức lương trung bình của toàn công ty.
select * 
from Employee em
where em.salary > (
	select avg(e.salary) 
	from Employee e
);

-- IN Operator Subquery: Liệt kê thông tin các nhân viên đang tham gia ít nhất một dự án.
select * 
from Employee e
join Project p
on e.emp_id = p.emp_id ;




