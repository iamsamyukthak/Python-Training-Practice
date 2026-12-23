-- 30. Rank learners within each course based on their assessment scores
-- Ranking restarts for every course
SELECT
    C.Course_Name,
    L.Learner_Name,
    A.Score,
    DENSE_RANK() OVER (
        PARTITION BY C.Course_ID
        ORDER BY A.Score DESC
    ) AS Course_Rank
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID;
