WITH first_p AS (SELECT patient_id, MIN(test_date) AS test_date_p
FROM covid_tests
WHERE result = 'Positive'
GROUP BY patient_id),

recovered_list AS (
SELECT c.patient_id,min(c.test_date) AS test_date_n,f.test_date_p
FROM covid_tests c
INNER JOIN first_p f
ON f.patient_id = c. patient_id
AND c.result = 'Negative'
AND f.test_date_p < c.test_date
GROUP BY c.patient_id,f.test_date_p)

SELECT r.patient_id, p.patient_name , p.age , r.test_date_n - r.test_date_p AS recovery_time
FROM recovered_list r
LEFT JOIN patients p
ON p.patient_id = r.patient_id

ORDER BY recovery_time,patient_name
