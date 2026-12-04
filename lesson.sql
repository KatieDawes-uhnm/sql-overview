/*
Example lesson stub
*/
SELECT		ps.PatientID,
			ps.Hospital,
			ps.Ward,
			ps.AdmittedDate,
			ps.DischargeDate,
			DATEDIFF(day, ps.AdmittedDate, ps.DischargeDate) AS [Length of Stay]
FROM		PatientStay AS ps
WHERE		ps.Hospital IN ('Kingston', 'PRUH')
			AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-03-01'
--and ps.ward IN ('Day Surgery', 'General Surgery')
--and ps.ward LIKE 'D%'
ORDER BY	ps.AdmittedDate ASC, ps.PatientId DESC;

SELECT		ps.Hospital,
			COUNT(DISTINCT ps.PatientID) AS [Number of Patients],
			SUM(ps.Tariff) AS TotalTariff
FROM		PatientStay AS ps
GROUP BY	ps.Hospital
ORDER BY	ps.Hospital;