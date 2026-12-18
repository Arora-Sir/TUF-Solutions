-- Reviewed: 2026-12-18 (TUF 7/7 accepted)
SELECT user_id, MAX(time_stamp) AS last_stamp
FROM Logins
WHERE YEAR(time_stamp)=2020
GROUP BY user_id;
