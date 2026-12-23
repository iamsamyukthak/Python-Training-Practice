-- 32. Add Available_Seats column to the Batch table
-- Set the default number of available seats to 30
ALTER TABLE Batch
ADD Available_Seats INT NOT NULL
    CONSTRAINT DF_Batch_Available DEFAULT 30;


-- 33. Update available seats for Batch ID 101
UPDATE Batch
SET Available_Seats = 1
WHERE Batch_ID = 101;


-- 34. Display all batch records
SELECT *
FROM Batch;
