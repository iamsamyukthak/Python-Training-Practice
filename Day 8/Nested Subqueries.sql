-- 21. Find learners enrolled in the course having the highest fee
SELECT
    Learner_ID,
    Learner_Name
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
    WHERE Course_ID IN (
        SELECT Course_ID
        FROM Course
        WHERE Fee = (
            SELECT MAX(Fee)
            FROM Course
        )
    )
);
