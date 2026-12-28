# Write your MySQL query statement below
select 
    s1.student_id,
    s1.subject,
    s2.score as first_score,
    s3.score as latest_score
    from (
        select
            student_id,
            subject,
            min(exam_date) as first_date,
            max(exam_date) as latest_date
        from Scores 
        group by student_id, subject
        having count(distinct exam_date) >=2
    ) s1
    join 
    Scores s2
    on s1.student_id = s2.student_id
    and s1.subject = s2.subject
    and s1.first_date = s2.exam_date
    join
    Scores s3
    on s1.student_id = s3.student_id
    and s1.subject = s3.subject
    and s1.latest_date = s3.exam_date
    where s2.score < s3.score
    order by student_id,subject

