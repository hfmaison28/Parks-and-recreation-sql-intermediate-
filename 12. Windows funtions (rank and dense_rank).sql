-- Windows funtions

select dem.employee_id, dem.first_name, dem.last_name, gender,salary, 
row_number() over(partition by gender order by salary desc) as row_num,
rank() over(partition by gender order by salary desc) as rank_num
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- you will see diference between rank and row 

select dem.employee_id, dem.first_name, dem.last_name, gender,salary, 
row_number() over(partition by gender order by salary desc) as row_num,
rank() over(partition by gender order by salary desc) as rank_num,
dense_rank() over(partition by gender order by salary desc) as dense_rank_num
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id = sal.employee_id;
-- you see the difference between rank and dense rank 