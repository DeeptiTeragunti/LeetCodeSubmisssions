# Window counts: tiv_2015 must be shared, the (lat, lon) location must be unique
WITH counted AS (
    SELECT
        tiv_2016,
        COUNT(*) OVER (PARTITION BY tiv_2015) AS same_tiv,
        COUNT(*) OVER (PARTITION BY lat, lon) AS same_location
    FROM Insurance
)
SELECT ROUND(SUM(tiv_2016), 2) AS tiv_2016
FROM counted
WHERE same_tiv > 1
  AND same_location = 1;