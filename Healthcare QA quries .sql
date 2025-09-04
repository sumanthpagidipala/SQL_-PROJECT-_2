# 1) count of doctor
SELECT 
    CONCAT(ROUND(COUNT(doctorId) / 1000), 'K') AS count_doctor
FROM
    doctors;
#_________________________________________________________________    
# 2) count of patient
SELECT 
    CONCAT(ROUND(COUNT(PatientId) / 1000), 'K') AS count_Patient
FROM
    patient;
#______________________________________________________________  
# 3) count of visit 
SELECT 
    CONCAT(ROUND(COUNT(visitId) / 1000), 'K') AS count_Visit
FROM
    visits;
 #_________________________________________________________________   
# 4) follow up rate
SELECT 
    CONCAT(ROUND((sum(CASE
                        WHEN `Follow Up Required` = 'Yes' THEN 1
                        ELSE 0
                    END) * 100 / COUNT(`Follow Up Required`)),
                    2),
            '%') AS Follow_UP_Rate
FROM
    visits;
#____________________________________________________________
# 5) avg age
SELECT 
    ROUND(AVG(Age)) AS average_age
FROM
    patient;
 #____________________________________________________________   
# 6)total revenue
SELECT 
    CONCAT(ROUND((SUM(`treatment Cost`) + SUM(Cost)) / 1000000,
                    2),
            'M') AS `total revenue`
FROM
    treatments;
 #_____________________________________________________________________   
# 7) top 5 digonosis by patient count
SELECT 
    Diagnosis,
    CONCAT(ROUND(COUNT(`Patient ID`) / 1000, 2),
            'K') AS `Patient count`
FROM
    visits
GROUP BY Diagnosis
ORDER BY `Patient count` DESC;
#___________________________________________________________________________ 
# 8) Visit type by patient count
SELECT 
    `Visit Type`,
    CONCAT(ROUND(COUNT(`patient ID`) / 1000, 2),
            'K') AS `Patient count`
FROM
    visits
GROUP BY `Visit Type`
ORDER BY `Patient count` DESC;
#_________________________________________________________________________________
# 9) Patient count by state
SELECT 
    State,
    CONCAT(ROUND(COUNT(PatientId) / 1000, 3), 'K') AS `patient count`
FROM
    patient
GROUP BY State
ORDER BY `patient count` DESC;
#_____________________________________________________________________________
# 10) month wise patient count
SELECT 
    MONTHNAME(visit_date) AS `Month`,
    COUNT(`patient ID`) AS ` patient count`
FROM
    Visits
GROUP BY MONTH(visit_date) , MONTHNAME(visit_date)
ORDER BY MONTH(visit_date);
#_________________________________________________________________
# 11) month wise revenue
SELECT 
    MONTHNAME(v.visit_date) AS `Month`,
    CONCAT(ROUND((SUM(t.`Treatment Cost`) + SUM(t.Cost)) / 1000000,
                    2),
            'M') AS revenue
FROM
    visits v
        INNER JOIN
    treatments t ON v.VisitId = t.`Visit ID`
GROUP BY MONTH(visit_date) , MONTHNAME(visit_date)
ORDER BY MONTH(visit_date);  
#_______________________________________________________________________________________
# 12)age group wise count
SELECT 
    CASE
        WHEN Age BETWEEN 0 AND 20 THEN '0 - 20'
        WHEN Age BETWEEN 21 AND 40 THEN '21 - 40'
        WHEN Age BETWEEN 41 AND 60 THEN '41 - 60'
        WHEN Age BETWEEN 61 AND 80 THEN '61 - 80'
        ELSE '81 - 100'
    END AS age_group,
    COUNT(PatientId) AS `patient count`
FROM
    patient
GROUP BY age_group
ORDER BY MIN(Age);
#____________________________________________________________________________
# 13) avg treatment cost
SELECT 
    CONCAT(ROUND(AVG(`Treatment Cost`) / 1000, 1),
            'K') AS `avg treatment cost`
FROM
    treatments;
#______________________________________________________________________________
# 14) total lab test
SELECT 
    CONCAT(ROUND(COUNT(ResultId) / 1000, 0), 'K') AS `total lab test`
FROM
    labs;
#________________________________________________________________________
# 15) doctor workload
SELECT 
    ROUND(COUNT(VisitId) / COUNT(DISTINCT `Doctor ID`)) AS `Doctor workload`
FROM
    visits;
#_______________________________________________________________________
# 16)Abnormal lab Result
select * from Labs;
SELECT 
    CONCAT(ROUND((sum(CASE
                        WHEN `Test Result` = 'Abnormal' THEN 1
                        ELSE 0
                    END) * 100 / COUNT(`Test Result`)),
                    2),
            '%') AS Abnormal_Lab_result
FROM
    Labs;
#______________________________________________________________________________
# 17) Doctor by specialist
SELECT 
    Specialty, COUNT(doctorId) AS `doctor count`
FROM
    doctors
GROUP BY Specialty
ORDER BY `doctor count` DESC;
#_____________________________________________________________________
# 18) revenue by specialist 
SELECT 
    d.Specialty,
    CONCAT(ROUND((SUM(t.`Treatment Cost`) + SUM(t.`Cost`)) / 1000000,
                    2),
            "M") AS `Total Revenue`
FROM
    treatments t
        INNER JOIN
    visits v ON t.`Visit ID` = v.`VisitId`
        INNER JOIN
    doctors d ON v.`Doctor ID` = d.`doctorId`
GROUP BY d.Specialty order by `Total Revenue` desc ;  
#____________________________________________________________
# 19) Patient by gender 
SELECT 
    Gender, COUNT(PatientId) AS `Patient count`
FROM
    patient
GROUP BY Gender
ORDER BY `Patient count` DESC;
#______________________________________________________________________
# 20) Blood Group wise count
SELECT 
    BloodGrp,
    CONCAT(ROUND(COUNT(PatientId) / 1000, 2), 'K') AS `Patient count`
FROM
    patient
GROUP BY BloodGrp
ORDER BY `Patient count` DESC;
#_________________________________________________________________________
# 21)revenue wise Top 5 doctors 
SELECT 
    d.`Doctor Name`,
    CONCAT(ROUND((SUM(t.`Treatment Cost`) + SUM(t.`Cost`)) / 1000),
            'K') AS `Total Revenue`
FROM
    treatments t
        INNER JOIN
    visits v ON t.`Visit ID` = v.`VisitId`
        INNER JOIN
    doctors d ON v.`Doctor ID` = d.`doctorId`
GROUP BY d.`doctorId` , d.`Doctor Name`
ORDER BY (SUM(t.`Treatment Cost`) + SUM(t.`Cost`)) DESC
LIMIT 5;



