-- 1. Display learners who are not enrolled in any course
SELECT *
FROM Learner
WHERE Learner_ID NOT IN (
    SELECT Learner_ID
    FROM Enrollment
);


-- 2. Display learners who have at least one enrollment
SELECT *
FROM Learner L
WHERE EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);


-- 3. Display learner IDs and names of all enrolled learners
SELECT Learner_ID, Learner_Name
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);
