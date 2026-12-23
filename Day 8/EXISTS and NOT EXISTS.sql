-- 16. Find learners who are not enrolled in any course
SELECT
    L.Learner_ID,
    L.Learner_Name
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);


-- 17. Find learners who are enrolled in at least one course
SELECT
    L.Learner_ID,
    L.Learner_Name
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);
