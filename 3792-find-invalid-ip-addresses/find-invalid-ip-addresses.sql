# Write your MySQL query statement below
Select
    ip,
    count(*) as  invalid_count
from logs
where ip not Regexp "^(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])(\\.(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])){3}$"
group by ip
order by invalid_count desc,ip desc