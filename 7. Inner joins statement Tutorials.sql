-- Joins

Select * 
from employee_demographics;

select *
from employee_salary;

Select * 
from employee_demographics
Inner Join employee_salary
   ON employee_id = employee_id
   ;
   # error it won't work because i need to specify where the employee ID is 
   
   Select * 
from employee_demographics
Inner Join employee_salary
   ON employee_demographics.employee_id = employee_salary.employee_id
   ;
   
    Select * 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   # using alisaing the right way to reduce so much words 
   
   Select employee_id, age, occupation 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   # error wont work because it doesn't know where to select from 
   
    Select dem.employee_id, age, occupation 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   
    Select sal.employee_id, age, occupation 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   
   