-- tạo database 
CREATE DATABASE hackathon_db;
USE hackathon_db;
-- tạo bảng 
-- bảng department 
CREATE TABLE departments ( 
dept_id VARCHAR(5) PRIMARY KEY ,
dept_name VARCHAR(100) UNIQUE,
location VARCHAR(100),
manager_name VARCHAR(50)
);
-- bảng employee
CREATE TABLE employees ( 
emp_id VARCHAR(5) PRIMARY KEY,
emp_name VARCHAR(50),
dob DATE,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15) UNIQUE,
dept_id VARCHAR(5),
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
-- bảng project
CREATE TABLE projects ( 
project_id VARCHAR(5) PRIMARY KEY,
project_name VARCHAR(20) UNIQUE,
start_date DATE,
end_date DATE,
budget DECIMAL(10,2)
);
-- bảng assignment
CREATE TABLE assignments ( 
 assignment_id INT PRIMARY KEY AUTO_INCREMENT,
 emp_id VARCHAR(5),
 project_id VARCHAR(5),
 role VARCHAR(20),
 hours_worked INT,
 FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
 FOREIGN KEY (project_id) REFERENCES projects(project_id)
 );
 -- thêm dữ liệu cho bảng 
 INSERT INTO departments VALUES 
 ('DO1','IT','Floor5','Nguyen Van An'),
 ('DO2','HR','Floor2','Tran Thi Binh'),
 ('DO3','Sales','Floor1','Le Van Cuong'),
 ('DO4','Marketing','Floor3','Pham Thi Duong'),
 ('DO5','Finance','Floor4','Hoang Van Tu');
INSERT INTO employees VALUES 
('E001','Nguyen Van Tuan','1990-01-01','tuan@mail.com','0901234567','D01'),
('E002','Tran Thi Lan','1995-05-05','lan@mail.com','0902345678','D02'),
('E003','Le Minh Khoi','1992-10-10','khoi@mail.com','0903456789','D01'),
('E004','Phan Hoang Nam','1998-12-12','nam@mail.com','0904567890','D03'),
('E005','Vu Minh Ha','1996-07-07','ha@mail.com','0905678901','D01');
INSERT INTO projects VALUES 
('P001','Website Redesign','2025-01-01','2025-06-01','50000.00'),
('P002','Mobile App Dev','2025-02-01','2025-06-01','80000.00'),
('P003','HR System','2025-03-01','2025-09-01','30000.00'),
('P004','Marketing Campaign','2025-04-01','2025-05-01','10000.00'),
('P005','Mobile App Dev','2025-05-01','2025-12-31','100000.00');
INSERT INTO assignments VALUES
('1','E001','P001','Developer','150'),
('2','E003','P001','Tester','100'),
('3','E001','P002','Tech Lead','200'),
('4','E005','P005','Data Scienlish','100'),
('5','E004','P001','Content Creator','50');
-- Truy vấn dữ liệu 
-- Cập nhật thông tin phòng ban 
UPDATE departments 
SET dept_id = 'Floor10'
WHERE dept_id = 'D01';
-- thay đổi ngân sách 
UPDATE projects 
SET budget = budget * 0.1 AND end_date < 1
WHERE project_id = 'P005'
-- xoá tất cả bản ghi 
DELETE FROM assignments 
WHERE hours_worked = 0 OR role = 'Intern';




