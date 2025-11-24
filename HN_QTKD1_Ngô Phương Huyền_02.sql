-- Câu 1: Tạo CSDL và các bảng
create database ProjectManagement;
use ProjectManagement;

create table Employees(
	EmployeeId varchar(10) primary key,
    FullName varchar(100) not null,
    HireDate DATE,
    Salary DECIMAL(10, 2) default(5000),
	Department enum ('IT', 'KeToan', 'NhanSu')
);

create table Project(
	ProjectId varchar(10) primary key,
    ProjectName varchar(100) not null,
    Budget DECIMAL(15, 2)
);

create table Assignment(
	EmployeeId varchar(10),
    foreign key(EmployeeId) references Employees(EmployeeId),
    ProjectId varchar(10),
    foreign key (ProjectId) references Project(ProjectId),
    WorkedHours int not null
);

-- Câu 2: Thêm dữ liệu vào bảng
insert into Employees
values ('NV01', 'Nguyen Tuan Anh', '2022-01-10', 1500.00, 'IT'),
('NV02', 'Tran Thi Mai', '2021-05-20', 1200.00, 'KeToan'),
('NV03', 'Le Van Hung', '2023-03-15', 1400.00, 'IT'),
('NV04', 'Pham Minh Tuan', '2020-11-02', 1600.00, 'NhanSu'),
('NV05', 'Hoang Thi Lan', '2022-08-01', 1300.00, 'IT');

insert into Project
values ('DA01', 'Website Ban Hang', 50000.00),
('DA02', 'Phan Mem Noi Bo', 30000.00),
('DA03', 'Tuyen Dung Tai Nang', 10000.00);

insert into Assignment
values ('NV01', 'DA01', 100),
('NV01', 'DA02', 50),
('NV02', 'DA02', 80),
('NV03', 'DA01', 120),
('NV03', 'DA03', 30),
('NV04', 'DA03', 60),
('NV05', 'DA01', 90);

-- Câu 3: Cập nhật dữ liệu
update Project
set Budget = '55000'
where ProjectId like 'DA01';

update Assignment
set WorkedHours = 60
where EmployeeId like 'NV01' and ProjectId like 'DA02';

delete from Assignment
where EmployeeId like 'NV03' and ProjectId like 'DA03';

-- Câu 4: Truy vấn cơ bản
select EmployeeId, FullName, Salary
from employees
where Department like 'it';

select ProjectId, ProjectName
from Project
where Budget >= 40000;

select EmployeeId, WorkedHours
from Assignment
where ProjectId like 'DA01';

select *
from Employees
where  FullName like '%tuan%';

select EmployeeId, FullName, Department, Salary
from employees
order by salary desc;

select *
from employees
order by salary asc
limit 3;

-- Câu 5: Truy vấn nâng cao
select Department, sum(salary) as TotalSalary
from employees
group by Department;

select ProjectId, avg(WorkedHours) as AverageWorkedHours
from Assignment
group by ProjectId;

select a.ProjectId, p.ProjectName, e.employeeid, count(e.employeeid)
from employees e join project p on e.employeeid = p.employeeid join Assignment a on p.projectid = a.projectid
where e.employeeid >= 2;













