-- 4. Display learner names along with their enrollment IDs and enrollment dates
SELECT
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID,
    E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID;


-- 5. Display each enrollment with its course name and course fee
SELECT
    E.Enrollment_ID,
    E.Learner_ID,
    C.Course_Name,
    C.Fee
FROM Enrollment E
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID;


-- 6. Display the trainer assigned to each batch
SELECT
    B.Batch_ID,
    B.Batch_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;


-- 7. Display enrollment IDs, attendance dates and attendance status
SELECT
    E.Enrollment_ID,
    E.Learner_ID,
    A.Attendance_Date,
    A.Status
FROM Enrollment E
INNER JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID;


-- 8. Display learner name, course name and enrollment date
SELECT
    L.Learner_Name,
    C.Course_Name,
    E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID;
