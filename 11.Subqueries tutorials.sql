-- Subqueries 

select *
from employee_demographics
where employee_id in
			  ( select employee_id
                 from employee_salary 
                 where dept_id = 1 )
                 ;
	
select *
from employee_salary;

select first_name,
last_name, 
salary 
from employee_salary;

-- find average salary 

select first_name,
last_name,
salary,
avg(salary) 
from employee_salary
group by first_name, last_name, salary;
-- that is the wrong avg salary, it did not calculate the average salary 

-- let try again to find the avg salary

select first_name,
last_name,
salary,
 ( select
         avg(salary) 
         from employee_salary )
	from employee_salary;
    
   select *
   from employee_demographics;
   
   select gender, 
   avg(age),
   max(age),
   min(age),
   count(age)
   from employee_demographics
   group by gender;

select gender, avg(`max(age)`)
from 
 (select gender, 
   avg(age),
   max(age),
   min(age),
   count(age)
   from employee_demographics
   group by gender) as  agg_table
   group by gender;
   
   select avg(`max(age)`)
from 
 (select gender, 
   avg(age),
   max(age),
   min(age),
   count(age)
   from employee_demographics
   group by gender) as  agg_table
   group by gender;
   
   select avg(max_age)
from 
 (select gender, 
   avg(age) as avg_age,
   max(age) as max_age,
   min(age) as min_age,
   count(age)
   from employee_demographics
   group by gender) as  agg_table
   ;