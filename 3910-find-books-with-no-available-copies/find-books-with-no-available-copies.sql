# Write your MySQL query statement below
Select
    br.book_id,
    lb.title,
    lb.author,
    lb.genre,
    lb.publication_year,
    lb.total_copies as current_borrowers
from library_books lb
join 
(
    Select 
        book_id,
        count(*) as c
    from borrowing_records
    where return_date is Null
    group by book_id
) br
on lb.book_id = br.book_id
and lb.total_copies = br.c
order by current_borrowers desc,lb.title

