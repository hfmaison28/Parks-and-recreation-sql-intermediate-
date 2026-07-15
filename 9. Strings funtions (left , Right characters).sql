-- string funtions 

select first_name
from employee_demographics;

select first_name,
left(first_name, 4)
from employee_demographics;
-- first 4 characters of the first_name 

select first_name,
left(first_name, 4),
right(first_name,4)
from employee_demographics;