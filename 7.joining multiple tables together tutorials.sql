-- joining multiple tables together 

 Select dem.employee_id, age, occupation 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   
    Select * 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   ;
   
   select *
   from parks_departments;
   -- this is what we call a reference table 
   
   Select * 
from employee_demographics as dem
Inner Join employee_salary as sal
   ON dem.employee_id = sal.employee_id
   join parks_departments as pd
   on sal.dept_id = pd.department_id
   ;
   
   -- joining multiple tables together that have common cause btwn them 