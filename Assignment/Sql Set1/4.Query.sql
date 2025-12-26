select * from employees;
select * from departments;
select * from sales;


-- Question 1: Retrieve Employee Details
-- Retrieve all employees whose salary is greater than 60000.
select name, salary from employees where salary > 60000;

-- Question 2: Find Total Sales Per Customer
-- Calculate the total sales amount for each customer from the sales table.
select sum(amount) as sales_amount from sales; 

-- Question 3: Employee Salary in Finance Department
-- Retrieve the names and salaries of all employees working in the 'Finance' department.
select name, salary from employees
where department_id=102;

-- Question 4: Total Sales on a Specific Date
-- Find the total sales amount made on '2023-03-17'.
select sum(amount) as sales_amount from sales where sale_date='2023-03-17';

-- Question 5: High-Value Orders
-- Get the names of customers who have placed an order of more than 600.
select customer_name, order_amount from orders where order_amount > 600;
