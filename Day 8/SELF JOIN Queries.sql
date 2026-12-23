-- 9. Find batches that belong to the same course
SELECT
    B1.Batch_Name AS First_Batch,
    B2.Batch_Name AS Second_Batch,
    B1.Course_ID
FROM Batch B1
INNER JOIN Batch B2
    ON B1.Course_ID = B2.Course_ID
WHERE B1.Batch_ID < B2.Batch_ID;


-- 10. Find batches assigned to the same trainer
SELECT
    B1.Batch_Name AS Batch_1,
    B2.Batch_Name AS Batch_2,
    B1.Trainer_ID
FROM Batch B1
INNER JOIN Batch B2
    ON B1.Trainer_ID = B2.Trainer_ID
WHERE B1.Batch_ID < B2.Batch_ID;

-- 11. Insert a new batch record
INSERT INTO Batch
VALUES (104, 'Python Full Stack', 1, 1);
