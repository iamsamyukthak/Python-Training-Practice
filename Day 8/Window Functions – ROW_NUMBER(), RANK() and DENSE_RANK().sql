-- 27. ROW_NUMBER()
-- Assign a unique sequential number to learners based on their scores
SELECT
    L.Learner_Name,
    A.Score,
    ROW_NUMBER() OVER (
        ORDER BY A.Score DESC
    ) AS Row_Number
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID;


-- 28. RANK()
-- Rank learners based on their assessment scores
-- Equal scores receive the same rank, with gaps in subsequent ranks
SELECT
    L.Learner_Name,
    A.Score,
    RANK() OVER (
        ORDER BY A.Score DESC
    ) AS Rank
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID;


-- 29. DENSE_RANK()
-- Rank learners based on scores without gaps in ranking
SELECT
    L.Learner_Name,
    A.Score,
    DENSE_RANK() OVER (
        ORDER BY A.Score DESC
    ) AS Dense_Rank
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID;
