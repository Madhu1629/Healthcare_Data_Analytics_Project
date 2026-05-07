use collage;
-- CREATE TABLE healthcare(
--     age INT,
--     gender VARCHAR(10),
--     blood_type VARCHAR(5),
--     medical_condition VARCHAR(50),
--     date_of_admission DATE,
--     hospital VARCHAR(255),
--     insurance_provider VARCHAR(100),
--     billing_amount DECIMAL(10,2),
--     admission_type VARCHAR(20),
--     discharge_date DATE,
--     medication VARCHAR(50),
--     test_results VARCHAR(20),
--     stay_days INT
-- );

-- show all records 
select * from healthcare;

-- Total number of patients
select count(*) as total_patients from healthcare;

-- Find distinct medical conditions
select distinct(medical_condition) from healthcare;

-- Count number of unique hospitals
select count(distinct hospital) as unique_hospitals from healthcare;

-- Count Gender distribution 
select gender ,count(gender) as total_patients  from healthcare
group by gender;

-- Show unique hospitals
select distinct(hospital) from healthcare;

-- Show blood types
select distinct(blood_type) from healthcare;

-- Show All Insurance provider 
select distinct(insurance_provider) from healthcare;

-- Showing Types of admission 
select distinct(admission_type) from healthcare;

-- Show types of test results
select distinct(test_results) from healthcare;

-- show how many patients are in different blood types
select blood_type , count(*) as patients from healthcare 
group by blood_type;
 
-- Patients count by medical condition in different blood types
select medical_condition , blood_type, count(*) as num_patients from healthcare 
group by medical_condition , blood_type
order by  medical_condition,num_patients desc;

-- Which blood type gives better test results?
select blood_type,test_results,count(*) as results_count from healthcare 
group by blood_type,test_results
order by blood_type ,results_count desc;

-- Patients count by medical condition
select medical_condition , count(medical_condition) as patients_count from healthcare
group by medical_condition
order by patients_count desc;

-- Average billing per insurance provider
select insurance_provider , round(avg(billing_amount),2)as avg_bill from healthcare
group by insurance_provider;

-- Average,minmum and maximum stay days by admission type
select admission_type, round(avg(stay_days)) as avg_stay , min(stay_days) as min_stay , max(stay_days) as max_stay from healthcare
group by admission_type;

-- Average,minmum and maximum stay days by medical_condition
select medical_condition, round(avg(stay_days))as avg_stay , min(stay_days) as min_stay , max(stay_days) as max_stay from healthcare
group by medical_condition;

-- Top 5 most expensive conditions
select medical_condition ,round(avg(billing_amount),2) as avg_cost_per_condition  from healthcare
group by medical_condition
order by avg(billing_amount) desc
limit 5;

-- Top 10 most expensive hospital
select hospital ,round(avg(billing_amount),2) as avg_billing from healthcare
group by hospital
order by avg(billing_amount) desc
limit 10;

-- Patients admitted per hospital 
select hospital, count(*) as patients_admitted from healthcare
group by hospital
order by patients_admitted desc;

-- Test result distribution
select test_results , count(*) as result_count from healthcare
group by test_results ;

-- Test result distribution by medical condition
select medical_condition , test_results , count(*) as result_count from healthcare
group by medical_condition, test_results
order by medical_condition;

-- Age group vs average stay
select case
when age<18 then 'Teen'
when age between 18 and 35 then 'Young'
when age between 36 and 60 then 'Adults'
else 'Senior'
end as age_group ,round(avg(stay_days)) as avg_stay from healthcare 
group by age_group
order by avg_stay  desc;

-- Number of patients is joind based on age group by different medical condition
select medical_condition ,
case
when age<18 then 'Teen'
when age between 18 and 35 then 'Young'
when age between 36 and 60 then 'Adults'
else 'Senior'
end as age_group ,count(*) as num_patients from healthcare 
group by medical_condition,age_group
order by medical_condition, num_patients asc;

-- Admission type vs billing trend
select admission_type, round(avg(billing_amount),2) from healthcare
group by admission_type;

-- Find patients billing amount more then avgrage billing 
select * from healthcare where billing_amount > (select avg(billing_amount) from healthcare);

-- Condition-wise most used medication
select medical_condition , medication ,count(*) as count_medication from healthcare 
group by medical_condition , medication
order by medical_condition ,count(*) desc;

-- Length of stay categories
select  case 
when stay_days <=3 then 'Short'
when stay_days <=10 then 'Medium'
when stay_days <=20 then 'long'
else 'Very Long' 
end  as stay_categories , count(*) as total from healthcare 
group by stay_categories;

-- Length of stay categories by the medical condition 
select medical_condition,
 case 
when stay_days <=3 then 'Short'
when stay_days <=10 then 'Medium'
when stay_days <=20 then 'long'
else 'Very Long' 
end  as stay_categories,
 count(*) as total from healthcare 
group by medical_condition,stay_categories
order by medical_condition , count(*) desc;

-- To find Does longer stay have higher cost?
select stay_days , round(avg(billing_amount),2) bill_per_day from healthcare
group by stay_days
order by stay_days;

-- Monthly patient admissions
select month(date_of_admission) as month_adm ,count(*) as patient_count from healthcare 
group by month_adm 
order by  month_adm ;


-- Yearly patient admissions 
select year(date_of_admission) as year_adm ,count(*) as patient_count from healthcare 
group by year_adm 
order by  year_adm  ;


-- Monthly patient admissions by medical condition
select month(date_of_admission) as month_adm ,medical_condition ,count(*) as patient_count from healthcare 
group by month_adm ,medical_condition
order by  month_adm ,patient_count desc;

-- Monthly patient admissions by admission type 
select month(date_of_admission) as month_adm ,admission_type ,count(*) as patient_count from healthcare 
group by month_adm ,admission_type
order by  month_adm ,patient_count desc;


-- avgrage  days stayed by genders in different medical condition
select medical_condition,gender, round(avg(stay_days)) as avg_days from healthcare 
group by medical_condition ,gender
order by medical_condition,avg_days desc; 

-- find avg Billing amount based on age
select age , round(avg(billing_amount),2) as avg_amount from healthcare 
group by age
order by age ;

-- find avg Billing amount based on medical condition
select medical_condition , round(avg(billing_amount),2) as avg_amount from healthcare 
group by medical_condition 
order by avg_amount ;

-- Find most expensive patient per condition
select * from healthcare h  where billing_amount =
 (select max(billing_amount) from healthcare where medical_condition = h.medical_condition );
 
 
--  Top 3 hospitals by medical condition
select * from (select hospital, medical_condition,
count(*) as num_patient ,rank() over(partition by medical_condition order by count(*) desc)
 as rnk from healthcare group by hospital ,medical_condition) t
where rnk<=3;

-- Insurence Proformnce summery 
select insurance_provider, count(*) as admissions , sum(billing_amount) as total_billing , 
round(avg(billing_amount),2) as avg_billing ,round(avg(stay_days)) as avg_stay from healthcare
group by insurance_provider ;

-- % contribution of each insurance provider
select insurance_provider,
count(*) * 100/ (select count(*) from healthcare) as percentage
from healthcare
group by insurance_provider;

-- Hospital proformnce summery 
select hospital ,count(*) as admissions,sum(billing_amount) as total_bill ,
round(avg(stay_days)) as avg_stay from healthcare
group by hospital
order by admissions desc;

