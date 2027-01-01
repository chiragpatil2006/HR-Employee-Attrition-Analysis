create database hr_cl;
use hr_cl;

select * from employees;

select count(*) from employees;

select count(*)
from employees
where attrition = 'yes';

SELECT ROUND(
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END)
    * 100.0 / COUNT(*), 2
) AS attrition_rate
FROM employees;

select department, count(*) as te
from employees
group by department order by te desc;

select department, round(
avg(monthly_salary),2
) as avg_salary
from employees
group by department
order by avg_salary desc;

SELECT department,
       COUNT(*) AS total_employees,
       COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS employees_left,
       ROUND(
           COUNT(CASE WHEN attrition = 'Yes' THEN 1 END)
           * 100.0 / COUNT(*), 2
       ) AS attrition_rate
FROM employees
GROUP BY department
ORDER BY attrition_rate DESC;


select overtime,
	count(*) as total_emp,
    count(case when attrition = 'Yes' then 1 end) as emp_left,
    round(
		count(case when attrition = 'yes' then 1 end)
        *100.0/ count(*),2
    ) as left_per
from employees
group by overtime
order by left_per desc;


select employee_id, department, monthly_salary
from employees
order by monthly_salary desc
limit 5;

select employee_id, department, monthly_salary
from employees
where monthly_salary >(select avg(monthly_salary) from employees)
order by monthly_salary desc;


select job_satisfaction,
	count(*) as total_emp,
    count(case when attrition = 'Yes' then 1 end) as emp_left,
    round(
		count(case when attrition = 'yes' then 1 end)
        *100.0/ count(*),2
    ) as j_rating
    
from employees
group by job_satisfaction
order by job_satisfaction asc;

select employee_id, department, monthly_salary,
DENSE_RANK() OVER (
    PARTITION BY department
    ORDER BY monthly_salary DESC
) as salary_rank
from employees;

