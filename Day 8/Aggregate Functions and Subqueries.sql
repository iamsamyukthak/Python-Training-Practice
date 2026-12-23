-- 12. Display courses whose fees are greater than the average course fee
SELECT
    Course_Name,
    Fee
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);


-- 13. Display the course having the highest fee
SELECT
    Course_Name,
    Fee
FROM Course
WHERE Fee = (
    SELECT MAX(Fee)
    FROM Course
);


-- 14. Display courses that have no enrollments
SELECT
    Course_ID,
    Course_Name
FROM Course
WHERE Course_ID NOT IN (
    SELECT Course_ID
    FROM Enrollment
    WHERE Course_ID IS NOT NULL
);


-- 15. Insert a new course
INSERT INTO Course
VALUES (4, 'Web Development', 40, 25000);
