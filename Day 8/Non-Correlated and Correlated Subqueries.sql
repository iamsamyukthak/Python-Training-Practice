-- 22. Non-Correlated Subquery
-- Find courses whose fees are greater than the average course fee
SELECT
    Course_Name,
    Fee
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);


-- 23. Correlated Subquery
-- Find learners who have at least one enrollment
SELECT
    L.Learner_ID,
    L.Learner_Name
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);
