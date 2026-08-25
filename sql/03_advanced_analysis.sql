-- =====================================================
-- 03_advanced_analysis.sql
-- Advanced Readmission Analysis
-- =====================================================


-- =====================================================
-- 1. Overall baseline
-- =====================================================

WITH baseline AS (
    SELECT
        AVG(readmitted_flag) AS overall_readmission_rate
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
)

SELECT
    ROUND(100.0 * overall_readmission_rate, 2)
        AS overall_readmission_rate
FROM baseline;

-- =====================================================
-- 2. Age groups vs overall readmission rate
-- =====================================================

WITH baseline AS (
    SELECT
        AVG(readmitted_flag) AS overall_rate
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
),
age_analysis AS (
    SELECT
        age_group,
        COUNT(*) AS encounters,
        AVG(readmitted_flag) AS readmission_rate
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
    GROUP BY age_group
)
SELECT
    age_group,
    encounters,
    ROUND(
        100.0 * readmission_rate,
        2
    ) AS readmission_rate,
    ROUND(
        100.0 * (readmission_rate - overall_rate),
        2
    ) AS difference_from_overall
FROM age_analysis
CROSS JOIN baseline
ORDER BY readmission_rate DESC;

-- =====================================================
-- 3. Rank age groups by readmission rate
-- =====================================================

WITH age_analysis AS (
    SELECT
        age_group,
        COUNT(*) AS encounters,
        AVG(readmitted_flag) AS readmission_rate
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
    GROUP BY age_group
)
SELECT
    age_group,
    encounters,
    ROUND(
        100.0 * readmission_rate,
        2
    ) AS readmission_rate,
    RANK() OVER (
        ORDER BY readmission_rate DESC
    ) AS readmission_rank
FROM age_analysis
ORDER BY readmission_rank;

-- =====================================================
-- 4. Rank admission types
-- =====================================================

WITH admission_analysis AS (
    SELECT
        admission_type_desc,
        COUNT(*) AS encounters,
        AVG(readmitted_flag) AS readmission_rate
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
    GROUP BY admission_type_desc
    HAVING COUNT(*) >= 100
)
SELECT
    admission_type_desc,
    encounters,
    ROUND(
        100.0 * readmission_rate,
        2
    ) AS readmission_rate,
    RANK() OVER (
        ORDER BY readmission_rate DESC
    ) AS readmission_rank
FROM admission_analysis
ORDER BY readmission_rank;

-- =====================================================
-- 5. Patient utilization risk groups
-- =====================================================

SELECT
    CASE
        WHEN number_inpatient = 0
             AND number_emergency = 0
             AND number_outpatient = 0
            THEN 'Low Utilization'
        WHEN number_inpatient <= 1
             AND number_emergency <= 1
            THEN 'Moderate Utilization'
        ELSE 'High Utilization'
    END AS utilization_group,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY utilization_group
ORDER BY readmission_rate DESC;

-- =====================================================
-- 6. Detailed utilization risk segmentation
-- =====================================================

WITH patient_segments AS (
    SELECT
        CASE
            WHEN number_inpatient >= 4
                 OR number_emergency >= 3
                THEN 'Very High Risk'
            WHEN number_inpatient BETWEEN 2 AND 3
                 OR number_emergency BETWEEN 1 AND 2
                THEN 'High Risk'
            WHEN number_inpatient = 1
                THEN 'Moderate Risk'
            ELSE 'Low Risk'
        END AS risk_group,
        readmitted_flag
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
)
SELECT
    risk_group,
    COUNT(*) AS encounters,
    SUM(readmitted_flag) AS readmissions_30d,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM patient_segments
GROUP BY risk_group
ORDER BY readmission_rate DESC;

-- =====================================================
-- 7. Age + Previous Inpatient Utilization
-- =====================================================

SELECT
    age_group,
    prior_inpatient_group,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY
    age_group,
    prior_inpatient_group
HAVING COUNT(*) >= 100
ORDER BY
    readmission_rate DESC;

-- =====================================================
-- 8. Length of Stay + Previous Inpatient Utilization
-- =====================================================

SELECT
    stay_group,
    prior_inpatient_group,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY
    stay_group,
    prior_inpatient_group
HAVING COUNT(*) >= 100
ORDER BY readmission_rate DESC;

-- =====================================================
-- 9. Medication Complexity + Readmission
-- =====================================================

WITH medication_groups AS (
    SELECT
        CASE
            WHEN num_medications <= 5 THEN '0-5'
            WHEN num_medications <= 10 THEN '6-10'
            WHEN num_medications <= 20 THEN '11-20'
            WHEN num_medications <= 30 THEN '21-30'
            ELSE '31+'
        END AS medication_group,
        readmitted_flag
    FROM diabetes_encounters
    WHERE expired_or_hospice = FALSE
)
SELECT
    medication_group,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM medication_groups
GROUP BY medication_group
ORDER BY readmission_rate DESC;

-- =====================================================
-- 10. Highest-risk combinations
-- =====================================================

SELECT
    age_group,
    prior_inpatient_group,
    stay_group,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY
    age_group,
    prior_inpatient_group,
    stay_group
HAVING COUNT(*) >= 100
ORDER BY readmission_rate DESC
LIMIT 20;

-- =====================================================
-- 11. Insulin + Diabetes Medication
-- =====================================================

SELECT
    insulin,
    diabetesmed,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY
    insulin,
    diabetesmed
HAVING COUNT(*) >= 100
ORDER BY readmission_rate DESC;

-- =====================================================
-- 12. Length of Stay by Readmission Status
-- =====================================================

SELECT
    readmitted_flag,
    COUNT(*) AS encounters,
    ROUND(AVG(time_in_hospital), 2) AS mean_stay,
    ROUND(
        STDDEV_SAMP(time_in_hospital),
        2
    ) AS stddev_stay,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (
            ORDER BY time_in_hospital
        ) AS median_stay
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY readmitted_flag;

-- =====================================================
-- 13. Power BI Readmission Summary
-- =====================================================

CREATE OR REPLACE VIEW powerbi_readmission_summary AS
SELECT
    age_group,
    gender,
    race,
    prior_inpatient_group,
    emergency_group,
    stay_group,
    COUNT(*) AS encounters,
    SUM(readmitted_flag) AS readmissions_30d,
    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS readmission_rate,
    ROUND(
        AVG(time_in_hospital),
        2
    ) AS avg_length_of_stay,
    ROUND(
        AVG(num_medications),
        2
    ) AS avg_medications,
    ROUND(
        AVG(num_lab_procedures),
        2
    ) AS avg_lab_procedures,
    ROUND(
        AVG(number_inpatient),
        2
    ) AS avg_previous_inpatient,
    ROUND(
        AVG(number_emergency),
        2
    ) AS avg_previous_emergency
FROM diabetes_encounters
WHERE expired_or_hospice = FALSE
GROUP BY
    age_group,
    gender,
    race,
    prior_inpatient_group,
    emergency_group,
    stay_group;
SELECT *
FROM powerbi_readmission_summary
LIMIT 20;