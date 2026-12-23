-- CTE Syntax
-- WITH CTE_Name AS (
--     SELECT columns
--     FROM Table_Name
-- )
-- SELECT *
-- FROM CTE_Name;


-- 25. Display course-wise enrollment count in descending order
WITH CourseWiseEnrollment AS (
    SELECT
        C.Course_ID,
        C.Course_Name,
        COUNT(E.Enrollment_ID) AS Total_Enrollments
    FROM Course C
    LEFT JOIN Enrollment E
        ON C.Course_ID = E.Course_ID
    GROUP BY
        C.Course_ID,
        C.Course_Name
)
SELECT *
FROM CourseWiseEnrollment
ORDER BY Total_Enrollments DESC;


-- 26. Generate a learner performance report
-- Calculate the average assessment score of each learner
WITH LearnerPerformance AS (
    SELECT
        L.Learner_ID,
        L.Learner_Name,
        AVG(CAST(A.Score AS DECIMAL(10,2))) AS Average_Score
    FROM Learner L
    INNER JOIN Enrollment E
        ON L.Learner_ID = E.Learner_ID
    INNER JOIN Assessment_Score A
        ON E.Enrollment_ID = A.Enrollment_ID
    GROUP BY
        L.Learner_ID,
        L.Learner_Name
)
SELECT *
FROM LearnerPerformance
ORDER BY Average_Score DESC;
