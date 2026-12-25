# Write your MySQL query statement below
select
    employee_id,
    case WHEN employee_id % 2 = 1 AND name NOT REGEXP '^M' THEN salary else 0 end as bonus
    from Employees
    order by employee_id