-- string funtions

select first_name
from employee_demographics;

select first_name,
replace(first_name, 'a', 'z')
from employee_demographics;

select first_name,
replace(first_name, 'A', 'E')
from employee_demographics;

select locate('x','Alexander');

select first_name,
locate('An',first_name)
from employee_demographics;

