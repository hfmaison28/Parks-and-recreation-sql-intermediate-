-- Outer Joins

Select * 
from employee_demographics
;

Select *
from employee_salary
;

 Select *
from employee_demographics as dem
left join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   # left join joins  employee dem to employee salary 
   
   Select *
from employee_demographics as dem
Right join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   # Right joins have 