-- 24. Find courses having more enrollments than the average
-- number of enrollments across all courses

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
HAVING COUNT(E.Enrollment_ID) > (
    SELECT AVG(CAST(TotalCount AS DECIMAL(10,2)))
    FROM (
        SELECT
            COUNT(E2.Enrollment_ID) AS TotalCount
        FROM Course C2
        LEFT JOIN Enrollment E2
            ON C2.Course_ID = E2.Course_ID
        GROUP BY C2.Course_ID
    ) AS CourseCounts
);
