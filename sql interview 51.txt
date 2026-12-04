1) Find duplicate salaries in the employees table.

SELECT salary,
       COUNT(*) AS num_of_emp
FROM employees
GROUP BY salary
HAVING COUNT(*) > 1;

2) Find the second-highest salary using a CTE (Common Table Expression).

WITH rushi AS (
    SELECT emp_name, salary,
           DENSE_RANK() OVER(ORDER BY salary DESC) AS rnk
    FROM employees
)
SELECT emp_name, salary
FROM rushi
WHERE rnk = 2;

3) Find the number of employees hired in each year.

select year(joining_date) as join_year , count(*) as number_of_emp
from employees
group by join_year;

4) Find the previous employee's salary based on employee ID.

SELECT
    emp_name,
    salary,
    LAG(salary) OVER(
        ORDER BY emp_id
    ) AS previous_salary
FROM employees;

5) Find departments whose average salary is greater than ₹30,000.

	SELECT 
    d.department_name, AVG(e.salary) AS avg_salary
FROM
    employees e
        JOIN
    departments d ON e.department_id = d.department_id
GROUP BY department_name
HAVING AVG(salary) > 30000;
