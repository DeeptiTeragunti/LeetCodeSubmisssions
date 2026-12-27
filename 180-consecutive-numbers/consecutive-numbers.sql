# Look ahead one and two rows; if all three match, the number is consecutive
WITH next_rows AS (
    SELECT
        num,
        LEAD(num, 1) OVER (ORDER BY id) AS next_1,
        LEAD(num, 2) OVER (ORDER BY id) AS next_2
    FROM Logs
)
SELECT DISTINCT num AS ConsecutiveNums
FROM next_rows
WHERE num = next_1
  AND num = next_2;