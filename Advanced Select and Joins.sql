
The Number of Employees Which Report to Each Employee
SELECT 
    m.employee_id, 
    m.name, 
    COUNT(e.employee_id) AS reports_count, 
    ROUND(AVG(e.age)) AS average_age
FROM Employees m
JOIN Employees e ON m.employee_id = e.reports_to
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id

    
Primary Department for Each Employee
select
employee_id,
department_id
from employee
where primary_flag ='Y' or
employee_id in 
(select employee_id  from Employee group by employee_id having count(department_id)=1 )
group by employee_id

    
Triangle Judgement
select x,
y,
z,
case when abs(x)+abs(y) > abs(z)
 and abs(y)+abs(z) > abs(x)
  and abs(z)+abs(x) > abs(y)
    then 'Yes' else 'No' end as triangle 
from Triangle

    
Consecutive Numbers

    

Product Price at a Given Date

    

Last Person to Fit in the Bus

    

Count Salary Categories
