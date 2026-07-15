-- Windows funtions 

select *
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;

select gender, avg(salary)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id
group by gender;

-- lets look at window function 

select gender, avg(salary) over()
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;

select gender, avg(salary) over(partition by gender)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;

select dem.first_name, dem.last_name, gender, avg(salary) over(partition by gender)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- with the window funtion the avg salary never changes 

select dem.first_name, dem.last_name, gender, avg(salary)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id
group by dem.first_name, dem.last_name, gender;
-- different from the window funtion 

select dem.first_name, dem.last_name, gender, 
sum(salary) over(partition by gender)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- all the men and women have same sum of salary 

select dem.first_name, dem.last_name, gender,salary, 
sum(salary) over(partition by gender order by dem.employee_id) as Rolling_total
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- you see how the total is of added to see the final sum for each gender at the last person


