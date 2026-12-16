1) Find employees whose salary is greater than the average salary of all employees.

select emp_name , salary
from employees
where salary > (select avg(salary) from employees);

2) Find departments having more than 1 employee. Display department name and employee count.

select d.department_name , count(e.emp_id) as nummber_of_emp
from employees e
join departments d
on e.department_id = d.department_id
group by d.department_name
having count(e.emp_id) > 1;

3) Find the top 2 highest-paid employees in each department.

select emp_name , salary , department_name
from (select e.emp_name , e.salary, d.department_name,
dense_rank()over(partition by d.department_name order by e.salary desc) as rnk
from employees e
join departments d
on e.department_id = d.department_id
) A
where rnk <= 2; 

4) Write an SQL query to classify employees based on salary:
- Salary greater than or equal to 40,000 → 'High Salary'
- Salary between 30,000 and 39,999 → 'Medium Salary'
- Salary below 30,000 → 'Low Salary'
Display employee name, salary and salary category.

select emp_name , salary,
case 
when salary >= 40000 then 'high_salary'
when salary >= 30000 then 'medium_salary'
else 'low_salary'
end as salary_category
from employees;
