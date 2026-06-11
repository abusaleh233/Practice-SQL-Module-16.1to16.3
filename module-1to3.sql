-------------- 1st table
CREATE TABLE departments(
	department_id SERIAL PRIMARY KEY,
	department_name VARCHAR(50)
);


---------------value insert
INSERT INTO departments (department_name)
VALUES 
	('HR'),
	('Marketing'),
	('Finance'),
	('IT'),
	('Sales'),
	('Engineering'),
	('Customer Support'),
	('Administration'),
	('Research'),
	('Quality Assurance');

select * from departments
  
-----------------------------------2nd table
  
CREATE TABLE employees(
	employee_id SERIAL PRIMARY KEY,
	employee_name VARCHAR(50),
	department_id INT REFERENCES departments (department_id),
	salary DECIMAL(10,2),
	hire_date DATE
);

---value insert

INSERT INTO employees (employee_name, department_id, salary, hire_date)
VALUES
	('John Doe', 1, 60000.00, '2022-01-10'),
	('Jane Smith', 2, 65000.00, '2022-03-15'),
	('Michael Jordan', 3, 72000.50, '2021-11-20'),
	('Emily Davis', 4, 58000.00, '2023-01-05'),
	('David Warner', 5, 80000.00, '2020-05-12'),
	('Sarah Jenkins', 6, 62500.00, '2022-08-22'),
	('Alex Rodriguez', 7, 55000.00, '2023-06-18'),
	('Lisa Anderson', 8, 90000.00, '2019-04-01'),
	('James Wilson', 9, 48000.00, '2023-09-10'),
	('Robert Downey', 10, 85000.00, '2021-02-28'),
	('Chris Evans', 1, 75000.00, '2022-04-14'),
	('Scarlett Johansson', 2, 95000.00, '2020-09-01'),
	('Tom Hardy', 3, 68000.00, '2023-02-11'),
	('Emma Watson', 4, 61000.50, '2022-11-05'),
	('Bruce Wayne', 5, 120000.00, '2018-01-01'),
	('Clark Kent', 6, 45000.00, '2024-03-20'),
	('Diana Prince', 7, 88000.00, '2021-07-15'),
	('Peter Parker', 8, 35000.00, '2025-01-10'),
	('Tony Stark', 9, 150000.00, '2015-05-25'),
	('Natasha Romanoff', 10, 82000.00, '2021-12-19'),
	('Harry Potter', 1, 59000.00, '2023-05-14'),
	('Ronald Weasley', 2, 52000.00, '2023-06-01'),
	('Hermione Granger', 3, 78000.00, '2022-09-01'),
	('Luke Skywalker', 4, 71000.00, '2021-04-04'),
	('Princess Leia', 5, 86000.00, '2020-10-10'),
	('John Wick', 6, 99000.00, '2019-06-24'),
	('Thomas Shelby', 7, 93000.50, '2020-02-15'),
	('White', 8, 64000.00, '2022-07-07'),
	('Jesse Pinkman', 9, 47000.00, '2023-10-12'),
	('Barney Stinson', 10, 110000.00, '2017-11-11');

SELECT * FROM employees

  
--- 1/INNER JOIN Retriee employee and department information
  
SELECT * FROM employees
INNER JOIN departments ON employees.department_id = departments.department_id;


SELECT * FROM employees as e
INNER JOIN departments as d ON e.department_id = d.department_id;


SELECT * FROM employees
INNER JOIN departments using(department_id)

---------------------
--2/show department name with average salary

SELECT department_name,avg(salary) FROM employees
INNER JOIN departments ON employees.department_id = departments.department_id
GROUP By department_name;

SELECT department_name,round(avg(salary)) FROM employees
INNER JOIN departments using(department_id)
GROUP By department_name;

----3/count employees in each department

SELECT department_name,count(*) FROM employees
INNER JOIN departments on employees.department_id = departments.department_id
GROUP BY department_name


--4/find the department name with the highest average salary

SELECT department_name,round(avg(salary)) as height_salary FROM employees
INNER JOIN departments ON employees.department_id = departments.department_id
GROUP BY department_name
ORDER BY height_salary DESC LIMIT 1


--5/count employees hired each year

SELECT extract(year from hire_date)as hired_year,count(*) FROM employees
GROUP BY hired_year


















