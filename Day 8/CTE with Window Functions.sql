-- 31. Calculate total learners in each batch
-- Rank batches based on the number of enrolled learners

WITH BatchPerformance AS (
    SELECT
        B.Batch_ID,
        B.Batch_Name,
        COUNT(E.Enrollment_ID) AS Total_Learners
    FROM Batch B
    LEFT JOIN Enrollment E
        ON B.Batch_ID = E.Batch_ID
    GROUP BY
        B.Batch_ID,
        B.Batch_Name
)
SELECT
    Batch_ID,
    Batch_Name,
    Total_Learners,
    DENSE_RANK() OVER (
        ORDER BY Total_Learners DESC
    ) AS Batch_Rank
FROM BatchPerformance
ORDER BY Batch_Rank;
