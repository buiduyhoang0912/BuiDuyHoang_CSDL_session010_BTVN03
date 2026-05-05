drop database a;
create database a;
use a;
-- Bảng Khoa
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);
create table Patients (
	Patient_ID int primary key auto_increment,
    Patient_name varchar(100)
);

-- Bảng Hóa đơn (Kết nối bệnh nhân và khoa)
CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    foreign key (Patient_ID) references Patients(Patient_ID),
    Dept_ID INT,
    foreign key (Dept_ID) references Departments(Dept_ID),
    Amount DECIMAL(10, 2)
);

-- Chèn dữ liệu mẫu
INSERT INTO Patients (Patient_ID, Patient_name) VALUES (1, 'Bệnh nhân A'), (2, 'Bệnh nhân B'), (3, 'Bệnh nhân C');
INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2, 1000.00);

create or replace view Department_Revenue_View as
select d.Dept_Name , count(i.Patient_ID) , sum(i.Amount)
from Invoices i
join Patients p on i.Patient_ID = p.Patient_ID
join Departments d on d.Dept_ID = i.Dept_ID
group by Dept_Name ;

select * 
from Department_Revenue_View;

update Department_Revenue_View 
set `sum(i.Amount)` = 200 
where Dept_Name = 'Nội';

/* hệ thống từ chối 
0	143	08:23:48	UPDATE Department_Revenue_View 
 SET `sum(i.Amount)` = 200 
 WHERE Dept_Name = 'Nội'	Error Code: 1288. The target table Department_Revenue_View of the UPDATE is not updatable	0.000 sec
 */
