# Join Users twice so both client and driver must be unbanned.
# In MySQL a condition is 1 or 0, so AVG(condition) is the cancellation rate.
SELECT
    t.request_at AS Day,
    ROUND(AVG(t.status <> 'completed'), 2) AS 'Cancellation Rate'
FROM Trips t
JOIN Users c ON c.users_id = t.client_id AND c.banned = 'No'
JOIN Users d ON d.users_id = t.driver_id AND d.banned = 'No'
WHERE t.request_at BETWEEN '2013-10-01' AND '2013-10-03'
GROUP BY t.request_at;