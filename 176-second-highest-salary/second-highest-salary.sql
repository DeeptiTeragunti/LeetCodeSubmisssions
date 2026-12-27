# DISTINCT handles ties; the outer SELECT returns NULL when no second salary exists
SELECT (
    SELECT DISTINCT salary
    FROM Employee
    ORDER BY salary DESC
    LIMIT 1 OFFSET 1
) AS SecondHighestSalary;