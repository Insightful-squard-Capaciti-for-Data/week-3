-- Add an auto-incrementing ID column to the transformed table
ALTER TABLE StudentsPerformance_Transformed
ADD COLUMN student_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST;

-- Verification
SELECT student_id, gender, average_score FROM StudentsPerformance_Transformed LIMIT 5;

-- Label 1.2a: Create the structure for the mock demographics table
CREATE TABLE StudentDemographics (
    student_id INT NOT NULL PRIMARY KEY,
    city VARCHAR(50),
    region VARCHAR(50)
);

-- Label 1.2b: Insert mock data for the first few students
-- NOTE: In a real-world scenario, you would import 1000 rows here.
INSERT INTO StudentDemographics (student_id, city, region) VALUES
(1, 'New York', 'East'),
(2, 'Los Angeles', 'West'),
(3, 'Chicago', 'Midwest'),
(4, 'Houston', 'South'),
(5, 'Phoenix', 'West');

-- Verification:
SELECT * FROM StudentDemographics LIMIT 5;

-- Label 1.3: Execute INNER JOIN to create the final integrated dataset
-- This query fulfills the "Integrated Dataset" deliverable.
SELECT
    t.*,
    d.city,
    d.region
FROM
    StudentsPerformance_Transformed t
INNER JOIN
    StudentDemographics d
ON
    t.student_id = d.student_id
LIMIT 10; -- Displaying 10 rows to confirm the join worked


-- Label 2.1: Create overall summary table and metrics
-- This data is used for the "Exported CSV summary tables" deliverable.
SELECT
    COUNT(student_id) AS total_students,
    -- Average Scores
    ROUND(AVG(math_score), 2) AS avg_math_score,
    ROUND(AVG(reading_score), 2) AS avg_reading_score,
    ROUND(AVG(writing_score), 2) AS avg_writing_score,
    ROUND(AVG(average_score), 2) AS overall_avg_score,
    -- Max Scores
    MAX(average_score) AS max_score,
    -- Min Scores
    MIN(average_score) AS min_score,
    -- Pass/Fail Breakdown
    SUM(CASE WHEN pass_fail_status = 'Pass' THEN 1 ELSE 0 END) AS total_passed,
    SUM(CASE WHEN pass_fail_status = 'Fail' THEN 1 ELSE 0 END) AS total_failed
FROM
    StudentsPerformance_Transformed;
    
    -- Label 3.1: Analyze average score trend by Gender and Test Preparation Course
-- This output is the data for the Gender vs. Test Prep analysis table.
SELECT
    gender,
    test_preparation_course,
    ROUND(AVG(average_score), 2) AS avg_score,
    COUNT(student_id) AS student_count
FROM
    StudentsPerformance_Transformed
GROUP BY
    gender,
    test_preparation_course
ORDER BY
    gender,
    avg_score DESC;
    
    
    -- Label 3.2: Analyze average score trend by Race/Ethnicity
-- This output is the data for the Race/Ethnicity bar chart visualization.
SELECT
    race_ethnicity,
    ROUND(AVG(average_score), 2) AS avg_score
FROM
    StudentsPerformance_Transformed
GROUP BY
    race_ethnicity
ORDER BY
    avg_score DESC;
