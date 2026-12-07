1) Find the employee(s) who earn the second-highest salary in the company.

select emp_name , salary 
from employees
where salary = (select max(salary) from employees
              where salary < (select max(salary) from employees));
              
2) Classify employees based on their salary:
-- Salary greater than or equal to 40,000 → 'High Salary'
-- Salary below 40,000 → 'Low Salary'

select emp_name , salary,
case 
when salary >= 40000 Then "high-Salary"
when salary < 40000 Then "Low_Salary"
end as salary_category
from employees;

3) Find departments where the average salary is greater than ₹30,000.

select d.department_name , avg(e.salary) as avg_salary
from employees e
join departments d
on e.department_id = d.department_id
group by d.department_name
having avg_salary > 30000;

4) Find each employee's salary and the previous employee's salary, ordered by employee ID.

select emp_name , salary,
lag(salary)over(order by emp_id) as previous_salary
from employees;

5) Find the top 2 highest-paid employees in each department. If salaries are tied, include both employees.

WITH ranked_employees AS (
    SELECT
        e.emp_name,
        e.salary,
        d.department_name,
        DENSE_RANK() OVER (
            PARTITION BY d.department_name
            ORDER BY e.salary DESC
        ) AS rnk
    FROM employees e
    JOIN departments d
        ON e.department_id = d.department_id
)
SELECT emp_name, department_name, salary
FROM ranked_employees
WHERE rnk <= 2;
