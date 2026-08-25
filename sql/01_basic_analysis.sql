-- =====================================================
-- Healthcare Data Analysis
-- PostgreSQL Data Preparation
-- =====================================================

DROP TABLE IF EXISTS diabetes_encounters;

CREATE TABLE diabetes_encounters AS
SELECT
    encounter_id::BIGINT AS encounter_id,
    patient_nbr::BIGINT AS patient_nbr,

    race,
    gender,
    age,
    weight,

    admission_type_id::INTEGER AS admission_type_id,
    discharge_disposition_id::INTEGER AS discharge_disposition_id,
    admission_source_id::INTEGER AS admission_source_id,

    time_in_hospital::INTEGER AS time_in_hospital,

    payer_code,
    medical_specialty,

    num_lab_procedures::INTEGER AS num_lab_procedures,
    num_procedures::INTEGER AS num_procedures,
    num_medications::INTEGER AS num_medications,

    number_outpatient::INTEGER AS number_outpatient,
    number_emergency::INTEGER AS number_emergency,
    number_inpatient::INTEGER AS number_inpatient,

    diag_1,
    diag_2,
    diag_3,

    number_diagnoses::INTEGER AS number_diagnoses,

    max_glu_serum,
    a1cresult,

    metformin,
    repaglinide,
    nateglinide,
    chlorpropamide,
    glimepiride,
    acetohexamide,
    glipizide,
    glyburide,
    tolbutamide,
    pioglitazone,
    rosiglitazone,
    acarbose,
    miglitol,
    troglitazone,
    tolazamide,
    examide,
    citoglipton,

    insulin,

    glyburide_metformin,
    glipizide_metformin,
    glimepiride_pioglitazone,
    metformin_rosiglitazone,
    metformin_pioglitazone,

    change,
    diabetesmed,
    readmitted,

    weight_recorded::INTEGER AS weight_recorded,

    admission_type_desc,
    discharge_disposition_desc,
    admission_source_desc,

    expired_or_hospice::BOOLEAN AS expired_or_hospice,

    readmitted_flag::INTEGER AS readmitted_flag,
    any_readmission::INTEGER AS any_readmission,

    age_group,
    prior_inpatient_group,
    emergency_group,
    stay_group

FROM diabetes_encounters_raw;

-- =====================================================
-- 01_basic_analysis.sql
-- Healthcare Data Analysis
-- =====================================================


-- =====================================================
-- 1. Dataset overview
-- =====================================================

SELECT
    COUNT(*) AS total_encounters,
    COUNT(DISTINCT patient_nbr) AS unique_patients,
    COUNT(DISTINCT encounter_id) AS unique_encounters
FROM diabetes_encounters;


-- =====================================================
-- 2. Basic hospital stay statistics
-- =====================================================

SELECT
    ROUND(AVG(time_in_hospital), 2) AS avg_stay,
    MIN(time_in_hospital) AS min_stay,
    MAX(time_in_hospital) AS max_stay,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY time_in_hospital) AS median_stay
FROM diabetes_encounters;


-- =====================================================
-- 3. Medication statistics
-- =====================================================

SELECT
    ROUND(AVG(num_medications), 2) AS avg_medications,
    MIN(num_medications) AS min_medications,
    MAX(num_medications) AS max_medications
FROM diabetes_encounters;


-- =====================================================
-- 4. Laboratory procedure statistics
-- =====================================================

SELECT
    ROUND(AVG(num_lab_procedures), 2) AS avg_lab_procedures,
    MIN(num_lab_procedures) AS min_lab_procedures,
    MAX(num_lab_procedures) AS max_lab_procedures
FROM diabetes_encounters;


-- =====================================================
-- 5. Previous healthcare utilization
-- =====================================================

SELECT
    ROUND(AVG(number_outpatient), 2) AS avg_outpatient_visits,
    ROUND(AVG(number_emergency), 2) AS avg_emergency_visits,
    ROUND(AVG(number_inpatient), 2) AS avg_inpatient_visits
FROM diabetes_encounters;


-- =====================================================
-- 6. Gender distribution
-- =====================================================

SELECT
    gender,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM diabetes_encounters
GROUP BY gender
ORDER BY encounters DESC;


-- =====================================================
-- 7. Age distribution
-- =====================================================

SELECT
    age_group,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM diabetes_encounters
GROUP BY age_group
ORDER BY age_group;


-- =====================================================
-- 8. Readmission distribution
-- =====================================================

SELECT
    readmitted,
    COUNT(*) AS encounters,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM diabetes_encounters
GROUP BY readmitted
ORDER BY encounters DESC;


-- =====================================================
-- 9. Missing-value checks
-- =====================================================

SELECT
    COUNT(*) AS total_rows,

    COUNT(weight) AS weight_recorded,
    COUNT(*) - COUNT(weight) AS weight_missing,

    COUNT(payer_code) AS payer_recorded,
    COUNT(*) - COUNT(payer_code) AS payer_missing,

    COUNT(medical_specialty) AS specialty_recorded,
    COUNT(*) - COUNT(medical_specialty) AS specialty_missing,

    COUNT(diag_1) AS diag_1_recorded,
    COUNT(*) - COUNT(diag_1) AS diag_1_missing,

    COUNT(diag_2) AS diag_2_recorded,
    COUNT(*) - COUNT(diag_2) AS diag_2_missing,

    COUNT(diag_3) AS diag_3_recorded,
    COUNT(*) - COUNT(diag_3) AS diag_3_missing

FROM diabetes_encounters;


-- =====================================================
-- 10. Readmission summary
-- =====================================================

CREATE OR REPLACE VIEW readmission_summary AS

SELECT
    COUNT(*) AS eligible_encounters,

    COUNT(DISTINCT patient_nbr) AS unique_patients,

    SUM(readmitted_flag) AS thirty_day_readmissions,

    ROUND(
        100.0 * AVG(readmitted_flag),
        2
    ) AS thirty_day_readmission_rate,

    ROUND(
        100.0 * AVG(any_readmission),
        2
    ) AS any_readmission_rate,

    ROUND(
        AVG(time_in_hospital),
        2
    ) AS average_length_of_stay,

    ROUND(
        AVG(num_medications),
        2
    ) AS average_medications,

    ROUND(
        AVG(num_lab_procedures),
        2
    ) AS average_lab_procedures

FROM diabetes_encounters

WHERE expired_or_hospice = FALSE;


-- Test the view
SELECT *
FROM readmission_summary;