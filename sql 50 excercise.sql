create DATABASE CompanyDB;
use companyDB;
create table companydb.Employees (
EmpID int primary KEY, name varchar(50) , age int , salary decimal );
create table companydb.departments ( deptID int primary key , DeptName varchar(50) );
alter table companydb.employees add joiningdate date;
alter table companydb.employees modify salary decimal(10,2);
alter table companydb.employees rename column name to Fullname;
alter table companydb.employees drop  age;
CREATE TABLE Projects (ProjectID INT PRIMARY KEY,ProjectName VARCHAR(75),DeptID INT);

-- insert query 

insert into companydb.employees ( EmpID , Fullname, salary , joiningdate)
values(1,'alice' , 50000, '2021-05-10' );
 -- SELECT * from companydb.employees;
 insert into companydb.employees ( EmpID , Fullname, salary , joiningdate)
 values(2, 'Akshar', 95000, '2026-03-15'),(3, 'rohan', 55000, '2026-11-20'),(4, 'mohan', 40000, '2026-01-12');
 
 insert into companydb.departments ( DeptID , Deptname)
 values ( 101 , 'HR');
 -- select * FROM COMPANYDB.departments;
 insert into companydb.departments ( DeptID , Deptname)
 values (102,'finance') , (103 , 'IT');
 INSERT INTO COMPANYDB.PROJECTS (ProjectID, ProjectName, DeptID)
 VALUES (1,'Project1', 101),(2,'project2',102);
 INSERT INTO COMPANYDB.Employees (EmpID, FullName)
VALUES (5, 'Rohit');
INSERT INTO COMPANYDB.Employees (EmpID, FullName, Salary, JoiningDate)
VALUES (6, 'Virat', 35000, CURDATE());
INSERT INTO companydb.employees (EmpID, FullName, Salary, JoiningDate)
VALUES (7, 'Vraj', 0, '2025-01-01');
INSERT INTO companydb.employees (EmpID, FullName, Salary, JoiningDate)
VALUES
(8, 'mihir', 30000, '2025-07-15'),
(9, 'sejal', 45000, '2021-09-10'),
(10, 'Harshil', 60000, '2025-05-25');

select * from employees;
INSERT INTO companydb.Departments (DeptID, DeptName)
VALUES (101, 'Marketing');

-- update query 
SET SQL_SAFE_UPDATES = 0;

UPDATE companydb.Employees
SET Salary = 60000 WHERE FullName = 'Alice';

update companydb.employees 
set salary = salary * 1.10;

UPDATE companydb.employees     
SET JoiningDate = '2023-08-01' WHERE EmpID = 2;

UPDATE companydb.employees
SET Salary = 30000 WHERE Salary IS NULL;
--  q-25 update all employee in department IT TO have a 20% salary hike.

update companydb.employees 
set salary = salary * 1.20  where deptname = IT; -- Problem 

update companydb.employees 
set fullname = upper(fullname);

select * from companydb.employees;
update companydb.employees
set salary  =  75000 where joiningdate < '2022-01-01';

update companydb.employees
set salary = null  where salary < 20000;

update companydb.employees
set salary = 55555 where  empid in (6,7);

update companydb.projects 
set  projectname = 'projectalpha' where projectname = 'project1';

-- delete records 

delete from companydb.employees where empid = 3;
delete from companydb.employees where salary < 25000;
delete	from companydb.employees where salary is  null ;

-- q-34 delete all employees in the HR Department  problem

delete from companydb.projects where ProjectID = 1;
delete	from companydb.employees where  joiningdate > '2022-12-31';
-- q37 doubt  delete duplicate employees if any( same name)	from companydb.employees 
DELETE FROM companydb.employees;
delete from companydb.departments;
drop table companydb.employees;

-- where conditions & select 
select * from companydb.employees where salary > 40000; 
select * from companydb.employees where joiningdate > '2022-01-01';
select * from companydb.employees where salary is null ;
select * from companydb.departments where deptname in ('finance' ,'IT');
select * from companydb.employees where salary between 30000 and 60000;
select * from companydb.employees where fullname  like  'a%';
select * from companydb.employees  where fullname  like '%n';
select * from companydb.employees where fullname like '%ar%';
select * from companydb.employees where salary != 50000;
select * from companydb.employees order by salary desc;

select * from companydb.employees;








 
 


