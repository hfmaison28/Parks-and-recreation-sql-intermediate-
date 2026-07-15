-- string functions 

select length('skyfall');

select first_name
from employee_demographics;

select first_name, 
length(first_name)
from employee_demographics;

select first_name, 
length(first_name)
from employee_demographics
order by 2;

select first_name, 
length(first_name)
from employee_demographics
order by 2 desc;