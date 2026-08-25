-- =====================================================
-- 02_readmission_analysis.sql
-- 30-Day Readmission Analysis
-- =====================================================


-- =====================================================
-- 1. Overall 30-Day Readmission Rate
-- =====================================================

select count(*) as eligible_encounters,
       sum(readmitted_flag) as readmitted_30d,
       count(*) - sum(readmitted_flag) as not_readmitted_30d,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false;

-- =====================================================
-- 2. 30-Day Readmission by Age Group
-- =====================================================

select age_group,
       count(*) as encounters,
       sum(readmitted_flag) as readmissions_30d,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by age_group
 order by readmission_rate desc;

-- =====================================================
-- 3. Age Groups With Sufficient Sample Size
-- =====================================================

select age_group,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by age_group
having count(*) >= 1000
 order by readmission_rate desc;

-- =====================================================
-- 4. 30-Day Readmission by Gender
-- =====================================================

select gender,
       count(*) as encounters,
       sum(readmitted_flag) as readmissions_30d,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by gender
 order by readmission_rate desc;

-- =====================================================
-- 5. 30-Day Readmission by Race
-- =====================================================

select race,
       count(*) as encounters,
       sum(readmitted_flag) as readmissions_30d,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by race
 order by readmission_rate desc;

-- =====================================================
-- 6. 30-Day Readmission by Length of Stay
-- =====================================================

select stay_group,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by stay_group
 order by readmission_rate desc;

-- =====================================================
-- 7. 30-Day Readmission by Exact Length of Stay
-- =====================================================

select time_in_hospital,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by time_in_hospital
 order by time_in_hospital;

-- =====================================================
-- 8. 30-Day Readmission by Previous Inpatient Visits
-- =====================================================

select prior_inpatient_group,
       count(*) as encounters,
       sum(readmitted_flag) as readmissions_30d,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by prior_inpatient_group
 order by readmission_rate desc;

-- =====================================================
-- 9. 30-Day Readmission by Previous Emergency Visits
-- =====================================================

select emergency_group,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by emergency_group
 order by readmission_rate desc;

-- =====================================================
-- 10. 30-Day Readmission by Number of Medications
-- =====================================================

select num_medications,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by num_medications
 order by num_medications;

-- =====================================================
-- 11. Medication Complexity Groups
-- =====================================================

select case
   when num_medications <= 5  then
      '0-5'
   when num_medications <= 10 then
      '6-10'
   when num_medications <= 20 then
      '11-20'
   when num_medications <= 30 then
      '21-30'
   else
      '31+'
       end as medication_group,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by medication_group
 order by readmission_rate desc;

-- =====================================================
-- 12. Readmission by Admission Type
-- =====================================================

select admission_type_desc,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by admission_type_desc
having count(*) >= 100
 order by readmission_rate desc;

-- =====================================================
-- 13. Readmission by Admission Source
-- =====================================================

select admission_source_desc,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by admission_source_desc
having count(*) >= 100
 order by readmission_rate desc;

-- =====================================================
-- 14. Readmission by Discharge Disposition
-- =====================================================

select discharge_disposition_desc,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by discharge_disposition_desc
having count(*) >= 100
 order by readmission_rate desc;

-- =====================================================
-- 15. Readmission by Diabetes Medication Status
-- =====================================================

select diabetesmed,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by diabetesmed
 order by readmission_rate desc;

-- =====================================================
-- 16. Readmission by Insulin Treatment
-- =====================================================

select insulin,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by insulin
 order by readmission_rate desc;

-- =====================================================
-- 17. Readmission by Medication Change
-- =====================================================

select change,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by change
 order by readmission_rate desc;

-- =====================================================
-- 18. Readmission by Medical Specialty
-- =====================================================

select medical_specialty,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by medical_specialty
having count(*) > 100
 order by readmission_rate desc;

-- =====================================================
-- 19. Readmission by Payer
-- =====================================================

select payer_code,
       count(*) as encounters,
       round(
          100.0 * avg(readmitted_flag),
          2
       ) as readmission_rate
  from diabetes_encounters
 where expired_or_hospice = false
 group by payer_code
having count(*) > 100
 order by readmission_rate desc;

-- =====================================================
-- 20. Patient Characteristics by Readmission Status
-- =====================================================

select readmitted_flag,
       count(*) as encounters,
       round(
          avg(time_in_hospital),
          2
       ) as avg_stay,
       round(
          avg(num_lab_procedures),
          2
       ) as avg_lab_procedures,
       round(
          avg(num_procedures),
          2
       ) as avg_procedures,
       round(
          avg(num_medications),
          2
       ) as avg_medications,
       round(
          avg(number_outpatient),
          2
       ) as avg_outpatient,
       round(
          avg(number_emergency),
          2
       ) as avg_emergency,
       round(
          avg(number_inpatient),
          2
       ) as avg_inpatient,
       round(
          avg(number_diagnoses),
          2
       ) as avg_diagnoses
  from diabetes_encounters
 where expired_or_hospice = false
 group by readmitted_flag
 order by readmitted_flag;

-- =====================================================
-- 21. Readmission Analysis View
-- =====================================================

create or replace view readmission_by_age as
   select age_group,
          count(*) as encounters,
          sum(readmitted_flag) as readmissions_30d,
          round(
             100.0 * avg(readmitted_flag),
             2
          ) as readmission_rate
     from diabetes_encounters
    where expired_or_hospice = false
    group by age_group;

select *
  from readmission_by_age
 order by readmission_rate desc;