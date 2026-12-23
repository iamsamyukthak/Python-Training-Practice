-- 18. Find courses whose fee is greater than ANY course fee
-- offered by a course other than Python Foundation
SELECT
    Course_Name,
    Fee
FROM Course
WHERE Fee > ANY (
    SELECT Fee
    FROM Course
    WHERE Course_Name <> 'Python Foundation'
);


-- 19. Find courses whose fee is greater than ALL course fees
-- offered by courses other than Python Foundation
SELECT
    Course_Name,
    Fee
FROM Course
WHERE Fee > ALL (
    SELECT Fee
    FROM Course
    WHERE Course_Name <> 'Python Foundation'
);


-- 20. Alternative approach using Course_ID
SELECT
    Course_Name,
    Fee
FROM Course
WHERE Fee > ALL (
    SELECT Fee
    FROM Course
    WHERE Course_ID <> (
        SELECT Course_ID
        FROM Course
        WHERE Course_Name = 'Python Foundation'
    )
);
