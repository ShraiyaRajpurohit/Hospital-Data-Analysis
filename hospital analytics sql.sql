Drop table if exists hospital_patients;
Create table hospital_patients(
name VARCHAR (100),
AGE INT,
Gender VARCHAR (20),
medical_condition VARCHAR (100),
DATE_OF_ADMISSION DATE,
hospital VARCHAR (100),
INSURANCE_PROVIDER VARCHAR(100),
Billing_amount NUMERIC(12,2),
admission_type VARCHAR(50),
DISCHARGE_DATE date,
name_pro varchar(100),
patient_type VARCHAR(30),
LENGTH_OF_STAY INT,
BILLING_CATEGORY VARCHAR(50)
);

SELECT * FROM hospital_patients;

#total patients,total revenue,average_billing,Average_lengthofstay,highest lowestbilling, Male femalepatients,revenue contribution percentage, hospital ranking

select  hospital, count(*) as total_patients, sum(billing_amount) as total_revenue,
ROUND(AVG(Billing_amount),2)AS avg_billing,
ROUND(AVG(Length_of_stay),2)AS avg_stay,
    MAX(BILLING_AMOUNT)AS highest_bill,
	min(billing_amount)AS lowest_bill,
	count(*) FILTER(WHERE gender= 'Male')as male_patients,
	count(*) FILTER(WHERE gender='Female')as female_patients,
	 ROUND (SUM(billing_amount)*100.0 / sum(sum(billing_amount)) over (),2) AS REVENUE_Percentage,
	 DENSE_RANK() OVER(order by sum(billing_amount) desc) as revenue_rank
	 from hospital_patients
	 group by hospital
	 order by total_revenue DESC;
##MEDICAL CONDITION_ANALYSIS
#which medical condition has highest no. of patients,generate highest revenue,highest avg bill, avg stay
select medical_condition, count(*)as total_patients,
    ROUND(avg(billing_amount)) as avg_bill,
	ROUND(AVG(length_of_stay)) as avg_stay,
	sum(billing_amount) as total_revenue from hospital_patients
	group by medical_condition
	order by total_revenue desc;
	
##PATIENT_TYPE ANALYSIS
#which age group has highest no. of patients,generate highest revenue,highest avg bill,avg stay

select patient_type, count(*)as total_patients,
    ROUND(avg(billing_amount)) as avg_bill,
	ROUND(AVG(length_of_stay)) as avg_stay,
	sum(billing_amount) as total_revenue from hospital_patients
	group by patient_type
	order by total_revenue desc;
	
#INSURANCE PROVIDER ANALYSIS
##which insurance provider has highest no. of patients,generate highest revenue,highest avg bill

select insurance_provider, count(*)as total_patients,
    ROUND(avg(billing_amount)) as avg_bill,
	sum(billing_amount) as total_revenue from hospital_patients
	group by insurance_provider
	order by total_revenue desc;


##ADMISSION TYPE ANALYSIS
#How many Emergency, Elective and urgent amission , which admission type has highest billing, the longest avg stay,highest avg bill
select admission_type, count(*)as total_patients,
    ROUND(avg(billing_amount)) as avg_bill,
	ROUND(AVG(length_of_stay)) as avg_stay,
	sum(billing_amount) as total_revenue from hospital_patients
	group by admission_type
	order by total_revenue desc;

##MONTHLY ADMISSION TREND ANALYSIS
#Which month were most patient admitted,generated highest revenue, are patient admission increasing or decreasing over time

select TO_CHAR(date_trunc('month',date_of_admission),'Mon YYYY' )as admission_month,
    count(*)as total_patients,
	ROUND(sum(billing_amount),2) as total_revenue from hospital_patients
   group by admission_month
   order by total_patients DESC ;

##billing category analysis
#which billing category highest number of patients, contribute best revenue ,avg billing amount in each category

select billing_category, count(*)as total_patients,
    ROUND(avg(billing_amount)) as avg_bill,
	sum(billing_amount) as total_revenue from hospital_patients
	group by billing_category
	order by total_revenue desc;

## LENGTH OF STAY ANALYSIS
#which medical condition  has longest avg stay,which admission type has the shortest avg stay,how many patient stay more than 15 days,
how many patient stay for 1-5 days

select case
           when length_of_stay <=5 then '1-5 Days' 
		   when length_of_stay <=10 then '6-10 Days'
		   when length_of_stay <=15 then '11-15 Days' 
		   else 'Above 15 days'end as stay_category,
		   count(*) as  total_patients,
		   round(avg(billing_amount),2) as avg_billing from hospital_patients
		   group by stay_category
		   order by total_patients DESC;


  
	



