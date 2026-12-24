-- 1. Display all records from the Learner table
SELECT *
FROM Learner;


-- 2. Create a view to display basic learner details
-- This view includes only Learner_ID, Learner_name, Email and City

CREATE VIEW vw_learner_details AS
SELECT
    Learner_ID,
    Learner_name,
    Email,
    City
FROM Learner;


-- 3. Retrieve all records from the vw_learner_details view
SELECT *
FROM vw_learner_details;


-- 4. Create a view to display learner enrollment details
-- Joins Learner, Enrollment, Course and Batch tables
-- Displays learner name, course name, batch name and enrollment date

CREATE VIEW vw_learner_enrollment AS
SELECT
    L.Learner_name,
    C.Course_name,
    B.Batch_name,
    E.Enrollment_date
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Course C
    ON E.Course_ID = C.Course_ID
JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;


-- 5. Retrieve all records from the vw_learner_enrollment view
SELECT *
FROM vw_learner_enrollment;

-- Create a view to display learners from Chennai

CREATE VIEW vw_chennai_learners AS
SELECT
    Learner_ID,
    Learner_name,
    Email,
    City
FROM Learner
WHERE City = 'Chennai';


-- Display the view
SELECT *
FROM vw_chennai_learners;

-- Create a view to display course-wise enrollment count

CREATE VIEW vw_course_enrollment_count AS
SELECT
    C.Course_ID,
    C.Course_name,
    COUNT(E.Learner_ID) AS Total_Learners
FROM Course C
LEFT JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY
    C.Course_ID,
    C.Course_name;


-- Display the view
SELECT *
FROM vw_course_enrollment_count;

-- 1. Alter the existing view to display only Learner_ID and Learner_name

ALTER VIEW vw_learner_details AS
SELECT
    Learner_ID,
    Learner_name
FROM Learner;


-- 2. Drop (delete) the existing vw_learner_enrollment view

DROP VIEW vw_learner_enrollment;

-- 1. Create a view to display learners from Jodhpur
-- WITH CHECK OPTION ensures that INSERT/UPDATE operations
-- through this view satisfy the WHERE condition (City = 'Jodhpur')

CREATE VIEW vw_jodhpur_learners AS
SELECT
    Learner_ID,
    Learner_name,
    Email,
    City
FROM Learner
WHERE City = 'Jodhpur'
WITH CHECK OPTION;


-- 2. Display all records from the Jodhpur learners view

SELECT *
FROM vw_jodhpur_learners;

-- ============================================
-- SQL VIEW PRACTICE
-- Learner Management Database
-- ============================================


-- Q1. Create vw_course_details showing
-- Course ID, Course Name, Duration and Fee.

CREATE VIEW vw_course_details AS
SELECT
    Course_ID,
    Course_name,
    Duration,
    Fee
FROM Course;


-- Q2. Create vw_trainer_batches showing
-- Trainer Name and Batch Name.

CREATE VIEW vw_trainer_batches AS
SELECT
    T.Trainer_name,
    B.Batch_name
FROM Trainer T
JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID;


-- Q3. Create vw_learner_enrollment showing
-- Learner, Course and Batch details.

CREATE VIEW vw_learner_enrollment AS
SELECT
    L.Learner_ID,
    L.Learner_name,
    C.Course_name,
    B.Batch_name,
    E.Enrollment_date
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Course C
    ON E.Course_ID = C.Course_ID
JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;


-- Q4. Alter vw_learner_enrollment to add
-- another column (Learner Email).

ALTER VIEW vw_learner_enrollment AS
SELECT
    L.Learner_ID,
    L.Learner_name,
    L.Email,
    C.Course_name,
    B.Batch_name,
    E.Enrollment_date
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Course C
    ON E.Course_ID = C.Course_ID
JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;


-- Q5. Execute all views and verify the results.

SELECT * FROM vw_course_details;

SELECT * FROM vw_trainer_batches;

SELECT * FROM vw_learner_enrollment;


-- ============================================
-- END OF VIEW PRACTICE
-- ============================================

-- =====================================================
-- VIEW 1: LEARNER PROGRESS
-- Displays learner details, course name, total assessments
-- and average assessment score for each learner.
-- =====================================================

CREATE OR ALTER VIEW vw_learner_progress AS
SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    COUNT(A.Score_ID) AS Total_Assessments,
    AVG(CAST(A.Score AS DECIMAL(10,2))) AS Average_Score
FROM Learner L
JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
JOIN Course C
    ON E.Course_ID = C.Course_ID
LEFT JOIN Assessment_Score A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name;

GO

-- Display learner progress
SELECT *
FROM vw_learner_progress;


-- =====================================================
-- VIEW 2: COURSE UTILIZATION
-- Displays each course, total number of batches
-- and total number of learner enrollments.
-- =====================================================

CREATE OR ALTER VIEW vw_course_utilization AS
SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(DISTINCT B.Batch_ID) AS Total_Batches,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    C.Course_ID,
    C.Course_Name;

GO

-- Display course utilization
SELECT *
FROM vw_course_utilization;


-- =====================================================
-- VIEW 3: TRAINER LOAD
-- Displays trainer details, total batches handled
-- and total learners enrolled in those batches.
-- =====================================================

CREATE OR ALTER VIEW vw_trainer_load AS
SELECT
    T.Trainer_ID,
    T.Trainer_Name,
    COUNT(DISTINCT B.Batch_ID) AS Total_Batches,
    COUNT(E.Enrollment_ID) AS Total_Learners
FROM Trainer T
LEFT JOIN Batch B
    ON T.Trainer_ID = B.Trainer_ID
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    T.Trainer_ID,
    T.Trainer_Name;

GO

-- Display trainer workload
SELECT *
FROM vw_trainer_load;


-- =====================================================
-- END OF VIEW CREATION AND EXECUTION
-- =====================================================
