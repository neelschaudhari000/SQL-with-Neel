
-- Chapter 1

-- Load following query to create dataset:
create table Employees (
  employee_id int,
  first_name varchar(50),
  last_name varchar(50),
  job_title varchar(50),
  manager_id int null,
  hire_date date,
  salary decimal(10,2),
  bonus decimal(10,2) null,
  department_id int
);

insert into Employees values
(201, 'Michael', 'Anderson', 'HR Manager', null, '2018-04-12', 86000, 5000, 10),
(202, 'Emma', 'Johnson', 'HR Executive', 201, '2020-02-10', 49000, null, 10),
(203, 'Lucas', 'Schmidt', 'Data Analyst', 208, '2019-09-30', 62000, 3500, 20),
(204, 'Sofia', 'Garcia', 'Senior Analyst', 208, '2017-06-18', 79000, 5500, 20),
(205, 'Oliver', 'Martinez', 'Junior Analyst', 203, '2022-03-05', 43000, null, 20),
(206, 'Isabella', 'Rossi', 'Sales Executive', 210, '2021-05-22', 53000, 9000, 30),
(207, 'James', 'Wilson', 'Sales Manager', null, '2016-01-27', 97000, 11000, 30),
(208, 'Daniel', 'Müller', 'Analytics Manager', null, '2015-07-14', 112000, 16000, 20),
(209, 'Chloe', 'Dubois', 'Finance Executive', 211, '2019-11-10', 58000, null, 40),
(210, 'William', 'Brown', 'Sales Lead', 207, '2018-10-01', 74000, 10000, 30),
(211, 'Sophie', 'Baker', 'Finance Manager', null, '2014-05-09', 123000, 21000, 40),
(212, 'Noah', 'Kim', 'HR Coordinator', 201, '2023-07-12', 41000, null, 10),
(213, 'Ava', 'Lopez', 'Data Engineer', 208, '2020-08-17', 92000, 6500, 20),
(214, 'Ethan', 'Davis', 'Sales Associate', 210, '2022-09-09', 46000, 4500, 30),
(215, 'Mia', 'Novak', 'Accountant', 211, '2021-02-21', 56000, null, 40);


-- Retrieve data

select *
from Employees

-- subset data


select *
from Employees
where department_id = 20;

select *
from Employees
where department_id =10
	OR bonus is not null
	OR (department_id = 20 AND salary <=20000);

-- CASE expression
select employee_id,department_id, salary
from Employees;


select salary as sal, hire_date as hd
from Employees;

select concat(first_name, ' WORKS AS A ' , job_title, '.') as msg
from Employees
where department_id = 20;

select first_name, salary,
	case when salary<= 60000 then 'UNDERPAID'
		 when salary>= 80000 then 'OVERPAID'
		 else 'OK'
	end as status
from Employees;

-- Deal with null values
/*To determine if a value is null, you must use IS NULL:*/
select *
from Employees
where bonus is null;



	/*Use the COALESCE function to replace real values ​​with null ones:*/

select case 
	when bonus is not null then bonus
	else 0
	end as bonus
from Employees;

select coalesce(bonus,0) as bonus
from Employees;
