-- 35. Enroll a learner only if seats are available
-- Step 1: Begin transaction
-- Step 2: Reserve one available seat
-- Step 3: Insert enrollment record
-- Step 4: Commit if successful
-- Step 5: Rollback if any error occurs

BEGIN TRY

    BEGIN TRANSACTION;

    -- Step 1: Reserve one seat only if seats are available
    UPDATE Batch
    SET Available_Seats = Available_Seats - 1
    WHERE Batch_ID = 101
      AND Available_Seats > 0;

    -- Check whether a seat was successfully reserved
    IF @@ROWCOUNT = 0
        THROW 50001, 'No seats available in this batch.', 1;


    -- Step 2: Insert enrollment record
    INSERT INTO Enrollment (
        Enrollment_ID,
        Learner_ID,
        Course_ID,
        Batch_ID,
        Enrollment_Date
    )
    VALUES (
        6,
        106,
        1,
        1,
        GETDATE()
    );


    -- Step 3: Save changes permanently
    COMMIT TRANSACTION;

    PRINT 'Enrollment successful.';

END TRY

BEGIN CATCH

    -- Step 4: Undo changes if an error occurs
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Enrollment failed. Transaction rolled back.';
    PRINT ERROR_MESSAGE();

END CATCH;
