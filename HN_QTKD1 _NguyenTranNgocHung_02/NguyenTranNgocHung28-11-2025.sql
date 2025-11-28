-- Phần I: THIẾT KẾ VÀ KHỞI TẠO CSDL
-- Câu 1. Tạo CSDL và các bảng.
-- 1.Tạo một CSDL mới tên là CompanyDB và sử dụng nó.
create database Company_DB;
use Company_DB;
-- 2.Tạo 3 bảng dưới đây với đầy đủ các cột, kiểu dữ liệu và ràng buộc.
create table Employees(
	employee_id INT auto_increment primary key,
	employee_name VARCHAR(100) not null, 
	email VARCHAR(100) unique not null,
	salary DECIMAL(10, 2) check (salary > 0), 
	department VARCHAR(50)
);
create table Projects(
	project_id INT auto_increment primary key, 
	project_name VARCHAR(100) not null,
	budget DECIMAL(15, 2),
	start_date DATE
);
create table Assignments(
	assignment_id INT auto_increment primary key , 
	employee_id INT, 
	foreign key (employee_id) references Employees(employee_id),
	project_id INT, 
	foreign key (project_id) references Projects(project_id),
	hours_worked INT default (0), 
	assignment_date DATE
);
-- Câu 2: Thêm dữ liệu.
-- Viết các lệnh để thêm dữ liệu mẫu vào 3 bảng.
insert into Employees(employee_name, email, salary, department)
values
('Nguyen Van An', 'an.nguyen@company.com', 15000000, 'Ky Thuat'),
('Tran Thi Binh', 'binh.tran@company.com', 12000000, 'Ke Toan'),
('Le Van Cuong', 'cuong.le@company.com', 18000000, 'Ky Thuat'),
('Pham Thi Dung', 'dung.pham@company.com', 10000000, 'Nhan Su'),
('Hoang Van Em', 'em.hoang@company.com', 20000000, 'Quan Ly'),
('Do Thi Hoa', 'hoa.do@company.com', 11000000, 'Ke Toan'),
('Vu Van Giang', 'giang.vu@company.com', 14000000, 'Ky Thuat'),
('Bui Thi Hang', 'hang.bui@company.com', 9000000, 'Nhan Su'),
('Ngo Van Hung', 'hung.ngo@company.com', 16000000, 'Marketing'),
('Trinh Thi Khoi', 'khoi.trinh@company.com', 13000000, 'Marketing');

insert into Projects(project_name, budget, start_date)
values
('Xay dung Website', 50000000, '2024-01-01'),
('Phat trien App Mobile', 80000000, '2024-02-01'),
('Kiem toan tai chinh', 20000000, '2024-03-01'),
('Tuyen dung nhan su', 5000000, '2024-04-01'),
('Chien luoc kinh doanh', 30000000, '2024-05-01'),
('Bao tri he thong', 15000000, '2024-06-01'),
('Bao cao thue', 10000000, '2024-07-01'),
('Dao tao noi bo', 5000000, '2024-08-01'),
('Quang cao Facebook', 25000000, '2024-09-01'),
('Nghien cuu thi truong', 15000000, '2024-10-01');

insert into Assignments(employee_id, project_id, hours_worked, assignment_date)
values
(1, 1, 120, '2024-01-05'),
(2, 3, 50, '2024-03-05'),
(3, 2, 150, '2024-02-05'),
(4, 4, 20, '2024-04-05'),
(5, 5, 80, '2024-05-05'),
(6, 7, 40, '2024-07-05'),
(7, 6, 60, '2024-06-05'),
(8, 8, 10, '2024-08-05'),
(9, 9, 100, '2024-09-05'),
(10, 10, 90, '2024-10-05');
-- PHẦN 2: THAO TÁC DỮ LIỆU (DML).
-- Câu 3: Cập nhật dữ liệu. 
set sql_safe_updates = 0;

-- 1.Cập nhật mức lương (salary) của nhân viên có tên "Nguyen Van An" thành 17000000.
update Employees
set salary = 17000000
where employee_name like 'Nguyen Van An' ;

-- 2.Cập nhật ngân sách (budget) của dự án "Xay dung Website" gấp đôi giá trị hiện tại.
update Projects
set budget = budget * 2
where project_name like ' Xay dung Website' ;

-- Câu 4: Cập nhật dữ liệu.
-- 1.Xóa các bản ghi phân công trong bảng Assignments nếu số giờ làm việc (hours_worked) nhỏ hơn hoặc bằng 10.
delete from Assignments
where hours_worked <= 10;  

-- 2.Xóa dự án có tên "Dao tao noi bo" khỏi bảng Projects.
delete from Projects 
where project_name like 'Dao tao noi bo'; 

-- PHẦN 3: TRUY VẤN DỮ LIỆU.
-- Câu 5: Truy vấn cơ bản.
-- 1.Lấy ra danh sách nhân viên thuộc phòng ban (department) là "Ke Toan".
select *
from Employees
where department like 'Ke Toan';

-- 2.Lấy ra danh sách các dự án có ngân sách (budget) lớn hơn 20,000,000.
select *
from Projects
where budget > 20000000 ;

-- 3.Tìm kiếm các nhân viên có email chứa chữ "company.com".
select *
from Employees
where email like '%company.com';

-- 4.Lấy ra danh sách nhân viên sắp xếp theo lương (salary) giảm dần.
select * 
from Employees
order by salary desc;

-- 5.Lấy ra thông tin của 3 dự án mới nhất.
select * 
from Projects
order by start_date desc
limit 3;

-- Câu 6: Truy vấn nhiều bảng. 
-- 1.Lấy ra danh sách gồm: Tên nhân viên (employee_name), Phòng ban, Tên dự án (project_name) và Số giờ làm việc.
select e.employee_name , e.department, p.project_name, a.hours_worked
from Employees e
join Assignments a on e.employee_id = a.employee_id
join Projects p on p.project_id = a.project_id;

-- 2.Lấy ra tên dự án và tên nhân viên của những dự án có ngân sách trên 30,000,000.
select p.project_name, e.employee_name
from Employees e
join Projects p on e.employee_id = p.project_id
where budget > 30000000;

-- 3.Hiển thị tên nhân viên và số giờ làm việc của những người đã làm việc trên 100 giờ.
select e.employee_name, a.hours_worked
from Employees e
join Assignments a on e.employee_id = a.employee_id
where hours_worked > 100;

-- 4.Hiển thị danh sách các dự án thuộc về nhân viên có chức vụ trong phòng "Ky Thuat".
select *
from Projects p
join Employees e on p.project_id = e.employee_id
where department like 'Ky Thuat' ;

-- Câu 7: Truy vấn gom nhóm.
-- 1.Thống kê số lượng nhân viên trong từng phòng ban (department).
select department,  count(*)
from Employees
group by department;

-- 2.Tính tổng mức lương (salary) mà công ty phải trả cho mỗi phòng ban.


-- 3.Tìm những phòng ban (department) có số lượng nhân viên lớn hơn hoặc bằng 3
select department,  count(*)
from Employees
group by department
having count(*) >=3;

-- Câu 8: Truy vấn lồng.
-- 1.Tìm thông tin những nhân viên (employee_name, salary) có mức lương cao nhất công ty.
select employee_name, salary
from Employees
where salary = (select max(salary) from Employees);
-- 2.Lấy ra danh sách các dự án chưa có nhân viên nào tham gia.

