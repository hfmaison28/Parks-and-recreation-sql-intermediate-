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
 On emp1.employee_id = emp2.employee_id
;