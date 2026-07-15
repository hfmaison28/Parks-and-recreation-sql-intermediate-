-- Windows funtions

select dem.first_name, dem.last_name, gender,salary, 
row_number() over()
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- row number won't repeat itself 

select dem.employee_id, dem.first_name, dem.last_name, gender,salary, 
row_number() over()
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- lets add employee id to see the difference 

select dem.employee_id, dem.first_name, dem.last_name, gender,salary, 
row_number() over(partition by gender)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- when you partition by gender the row number restarts at each gender 

select dem.employee_id, dem.first_name, dem.last_name, gender,salary, 
row_number() over(partition by gender order by salary desc)
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- we order by salary on each gender 