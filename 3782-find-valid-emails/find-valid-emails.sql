# Write your MySQL query statement below
select 
    user_id,
    email
from Users
WHERE email REGEXP '^[a-zA-Z0-9]+@[a-zA-Z]+\\.com$'
order by user_id
