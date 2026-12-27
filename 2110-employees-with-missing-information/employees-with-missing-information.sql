# Write your MySQL query statement below
Select
    e.employee_id
from (
    Select 
        e.employee_id,
        e.name,
        s.salary
    from Employees e left join Salaries s
    on e.employee_id = s.employee_id
    union
    Select 
        s.employee_id,
        e.name,
        s.salary
    from Employees e right join Salaries s
    on e.employee_id = s.employee_id
) e
where e.name is null or e.salary is null
order by e.employee_id
