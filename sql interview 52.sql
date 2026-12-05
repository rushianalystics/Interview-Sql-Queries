1) Find employees whose salary is greater than the average salary of their own department.

select e.emp_name , e.salary , d.department_name
from employees e
join departments d
on e.department_id = d.department_id
where e.salary > (select avg(e2.salary) from employees e2
                 where e2.department_id = e.department_id);
                 
2) Find departments that have no employees.

select d.department_name 
from employees e
right join departments d
on e.department_id = d.department_id
where emp_id is null;

3) Find the highest-paid employee in each department.

select emp_name , department_name , salary
from (
select e.emp_name , d.department_name , e.salary,
Row_number()over(partition by d.department_name order by e.salary desc) as rnk
from employees e
join departments d
on e.department_id = d.department_id
) A
where rnk = 1;

4) Find the employees who joined in the year 2024.

select e.emp_name , d.department_name , year(e.joining_date) as join_year
from employees e
join departments d
on e.department_id = d.department_id
where year(e.joining_date) = '2024';

5) Find the total salary paid by each department.

select sum(e.salary) as total_salary , d.department_name
from employees e
join departments d
on e.department_id = d.department_id
group by d.department_name;
