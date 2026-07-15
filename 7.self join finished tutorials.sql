-- Self Join

select *
from employee_salary
;

select *
from employee_salary as emp1
Join employee_salary as emp2
 On emp1.employee_id = emp2.employee_id
;

select *
from employee_salary as emp1
Join employee_salary as emp2
 On emp1.employee_id + 1 = emp2.employee_id
;
-- secret santa program assign employees to another employee

select  emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_emp,
emp2.first_name as first_name_emp,
emp2.last_name as last_name_emp
from employee_salary as emp1
Join employee_salary as emp2
 On emp1.employee_id + 1 = emp2.employee_id
;