-- Unions (how to combine rows together rather than columns)

select *
from employee_demographics;

select *
from employee_demographics
union
select *
from employee_salary
;
-- joinning rows together ( u can see salary is under gender and ID under birth_date)

select age, gender 
from employee_demographics
union
select first_name, last_name
from employee_salary
;
-- this is bad data you should not be combinning gender and last name together 

select first_name, last_name 
from employee_demographics
union
select first_name, last_name
from employee_salary
;
-- this is what you call Union distinct where sql removes names that repeat itself or duplicates

select first_name, last_name 
from employee_demographics
union distinct
select first_name, last_name
from employee_salary
;
-- union distinct same as union 

select first_name, last_name 
from employee_demographics
union all
select first_name, last_name
from employee_salary
;
-- includes all duplicates 

select first_name, last_name 
from employee_demographics
where age > 50;

select first_name,
 last_name,
 'old' as Label
from employee_demographics
where age > 50;
-- we want to find which employees are old

select first_name,
 last_name,
 'old' as Label
from employee_demographics
where age > 50
union
select first_name,
 last_name,
 'highly paid employee' as Label
from employee_salary
where salary > 70000
;
-- we have a union of both old employees and highly paid employees we might want to ask to retire or fire them

select first_name,
 last_name,
 'old Man' as Label
from employee_demographics
where age > 40 and gender = 'Male'
union
select first_name,
 last_name,
 'old Lady' as Label
from employee_demographics
where age > 40 and gender = 'Female'
union
select first_name,
 last_name,
 'highly paid employee' as Label
from employee_salary
where salary > 70000
;
-- through union we can see that both chris and leslie are older and highly paid employees 

select first_name,
 last_name,
 'old Man' as Label
from employee_demographics
where age > 40 and gender = 'Male'
union
select first_name,
 last_name,
 'old Lady' as Label
from employee_demographics
where age > 40 and gender = 'Female'
union
select first_name,
 last_name,
 'highly paid employee' as Label
from employee_salary
where salary > 70000
order by first_name, last_name
;