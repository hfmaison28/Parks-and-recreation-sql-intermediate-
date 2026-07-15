-- String Funtions

select first_name,
substring(first_name,3,2)
from employee_demographics;

select first_name,
substring(first_name,3,2),
birth_date,
substring(birth_date,6,2) as birth_month
from employee_demographics;

select first_name,
substring(first_name,3,2),
birth_date,
substring(birth_date,6,2) as birth_month,
left(birth_date,4) as birth_year
from employee_demographics;

select first_name,
substring(first_name,3,2),
birth_date,
substring(birth_date,6,2) as birth_month,
left(birth_date,4) as birth_year,
right(birth_date,2) as birth_day
from employee_demographics;