1) Find employees who joined in the year 2024.

select e.emp_name , d.department_name , year(e.joining_date) as joining_year
from employees e
join departments d
on e.department_id = d.department_id
where year(e.joining_date) = 2024;

2) Find pairs of employees who have the same salary.

select e1.emp_name as first_emp_name,
e2.emp_name as second_emp_name,
e1.salary
from employees e1
join employees e2
on e1.salary = e2.salary
where e1.emp_id < e2.emp_id;

3) Find departments whose total salary is greater than ₹50,000.

select d.department_name , sum(e.salary) as total_salary
from employees e
join departments d
on e.department_id = d.department_id
group by d.department_name
having sum(e.salary) > 50000;

4) Divide employees into 2 salary groups (High Salary and Low Salary) based on their salary ranking.

SELECT
    emp_name,
    salary,
    CASE
        WHEN salary_group = 1 THEN 'High Salary'
        WHEN salary_group = 2 THEN 'Low Salary'
    END AS salary_category
FROM (
    SELECT
        emp_name,
        salary,
        NTILE(2) OVER (ORDER BY salary DESC) AS salary_group
    FROM employees
) A;

5) Find all departments and their employee counts, including departments that have zero employees. 

select d.department_name , count(e.emp_id) as total_number_of_emp
from employees e
right join departments d
on e.department_id = d.department_id
group by d.department_name;

6) Find employees whose salary is greater than the overall average salary of the company.

with rushi as (
select emp_name , salary
from employees
where salary > (select avg(salary) from employees)
)
select emp_name , salary 
from rushi;
