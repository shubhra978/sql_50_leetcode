Fix Names in a Table
    
select
user_id,
concat(upper(left(name,1)),lower(substring(name,2))) as name  
from users
order by user_id 

Patients With a Condition
    
select 
patient_id,
patient_name,
conditions
from Patients
where conditions like 'DIAB1%' or conditions like '% DIAB1%'

    
Delete Duplicate Emails
    
WITH email_rank_cte AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (PARTITION BY email ORDER BY id ASC) AS email_rank
    FROM person
)
DELETE FROM person
USING email_rank_cte
WHERE person.id = email_rank_cte.id
  AND email_rank_cte.email_rank > 1;

Second Highest Salary
    
  /*using subquery */
select max(salary) as SecondHighestSalary 
from employee
where 
salary < (select max(salary) from employee)

  /* using limit */
SELECT (
    SELECT DISTINCT salary
    FROM Employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
) AS SecondHighestSalary;

Group Sold Products By The Date
    
select 
sell_date,
count(distinct product) as num_sold,
STRING_AGG(DISTINCT product, ',' ORDER BY product) AS products
from Activities
group by sell_date
order by sell_date

List the Products Ordered in a Period


Find Users With Valid E-Mails
