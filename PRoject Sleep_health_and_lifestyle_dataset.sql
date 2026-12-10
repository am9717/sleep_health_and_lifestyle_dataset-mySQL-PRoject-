create database money

select * from `money`.`sleep_health_and_lifestyle_dataset`

select count(*) as Total_Count from 
`money`.`sleep_health_and_lifestyle_dataset`

---Q5. How did you check for duplicates?

Select Person id count(*) as Duplicate_Number from `money`.`sleep_health_and_lifestyle_dataset`
group by  Person id
having count(*) > 1;

----How did you check for NULLs?
Select Sleep Duration
 Sum(Sleep Duration IS NULL) AS null_sleep,
  SUM(Sleep Disorder IS NULL) AS null_disorder,
  SUM(Blood Pressure is null) as np
  from 'money'.'sleep_health_and_lifestyle_dataset'
-----SHOW COLUMN NAME 
Select Column_name from information_schema.columns 
where table_schema = 'money' AND table_name = 'sleep_health_and_lifestyle_dataset';

----Q9. How do you standardise the BMI category?

update 'money'.'sleep_health_and_lifestyle_dataset' 
set bmi_category = 'Normal' where bmi_category = 'Normal Weight'

----Q10. How do you split blood pressure into systolic and diastolic?

Select Person id,
        cast(substring_index(blood Pressure,'/',1) as Unsigned) as Systolic,
        Cast(substring_index(blood Pressure,'/',1) as Unsigned) as diastolic
from 'money'.'sleep_health_and_lifestyle_dataset' 
---Q11. How do you store those permanently?

Alter table 'money'.'sleep_health_and_lifestyle_dataset' and systolic int, Add diastolic int;
Update 'money'.'sleep_health_and_lifestyle_dataset'
Set Systolic = substring_index(blood Pressure,'/',1),
 Systolic = substring_index(blood Pressure,'/',-1)
 
 ----Q12. How do you replace NULL in sleep_disorder with ‘None’?
 Update 'money'.'sleep_health_and_lifestyle_dataset'
 Set sleep_disorder = 'None' where sleep_disorder = IS Null 
 
-----Q13. How do you create age groups?

Select 
case 
when age <30 then '20-29'
when age < 40 then '30-39'
when age < 50 then '40-49'
Else '50+' END as age_group,
count(*) as People
from 'money'.'sleep_health_and_lifestyle_dataset'
group by age_group
-------------------------------------------------------------------
SELECT CASE
  WHEN age < 30 THEN '20-29'
  WHEN age < 40 THEN '30-39'
  WHEN age < 50 THEN '40-49'
  ELSE '50+' END AS age_group,
  COUNT(*) AS people
FROM 'money'.'sleep_health_and_lifestyle_dataset' 
GROUP BY age_group;
---------------------------------------------------------------------
------Q14. How do you trim and clean text columns?

Select * FROM `money`.`sleep_health_and_lifestyle_dataset`

Update 'money'.'sleep_health_and_lifestyle_dataset' 
Set Occupation = TRIM(Occupation),Gender = TRIM(gender);

---Q16. What is the average sleep duration by gender?

Select Gender,
Round(avg('Sleep Duration '),2) as Avg_Sleep_Duration 
from money.sleep_health_and_lifestyle_dataset
group by Gender ;
----Q17. What is the sleep disorder distribution, with percentages?

Select Coalesce('Sleep Disorder','None') as Disorder ,Count(*) as Cnt,
	Round(Count(*)*100.0/SUM(Count(*)) Over(),2) as Pct 
    from money.sleep_health_and_lifestyle_dataset
group by Disorder

----Q18. Which occupations have the lowest average sleep?
Select Occupation,
	  Round(Avg('Sleep Duration'),2) as Avg_Sleep
      from  money.sleep_health_and_lifestyle_dataset
Group by Occupation
Limit 5;

----Q19. How does stress level relate to sleep quality?

Select 'Stress Level',
       Round(Avg('Quality of Sleep'),2) as Avg_Qualtiy ,count(*) as n
from money.sleep_health_and_lifestyle_dataset
group by 'Stress Level'
order by 'Stress Level' 

----Q20. Which BMI category has the most sleep disorders?
Select 'BMI Category', 
       Round(Sum('Sleep Duration' <>  'None') as with_discroter ,  
       count(*) as Rn
From money.sleep_health_and_lifestyle_dataset
group by 'BMI Category'

----Q21. How does physical activity relate to sleep duration?

Select CASE
       WHEN `Physical Activity Level` <40 THEN 'LOW'
       WHEN `Physical Activity Level` <70 THEN 'Medium'
       Else 'High'
	END as Activity_Rated ,
    Round(AVG(`Sleep Duration`),2) as Avg_Sleep
from money.sleep_health_and_lifestyle_dataset
group by Activity_Rated 

-----Q22. Find people sleeping less than 6 hours with high stress.

Select 'Person ID',Occupation,'Sleep Duration','Stress Level'
 from money.sleep_health_and_lifestyle_dataset
where 'Sleep Duration' < 6  AND 'Stress Level' >=7 ;

---Q23. What is the average heart rate by sleep disorder?

Select 'Sleep Disorder',
           Round(Avg('Heart Rate'),2) as Avg_HeartRate
from money.sleep_health_and_lifestyle_dataset
group by 'Sleep Disorder'

---Q24. What is the difference between WHERE and HAVING?
where filter using before grouping and having using 
for example having using count(*) and  use where 
----Q25. Which occupations have more than 10 people and an average stress above 6?

Select Occupation, Count(*) as n,
         Round(Avg('Stress Level'),2) as Total_Avg
	from money.sleep_health_and_lifestyle_dataset
group by Occupation 
Having count(*) > 10 AND Avg('Stress Level') > 6;

----Q26. What are the average daily steps by age group and gender?

Select Case
	       When  Age<30 Then '20-29' when age<40 then '30-39'
           When age<50 Then '40-49' Else '50+' End as age_group,
           Gender ,
        Round(Avg(`Daily Steps`)) as Avg_DailySteps
from money.sleep_health_and_lifestyle_dataset
Group by Age,Gender
order by age_group,Gender desc

----Q27. Find the top 3 occupations by average sleep quality.

Select Occupation,count(*) as N ,
       Round(Avg(`Quality of Sleep`),2) as Avg_Quality
from money.sleep_health_and_lifestyle_dataset
group by Occupation
order by Avg_Quality Desc
Limit 3 

----Q28. How do you find people with hypertension-range blood pressure?

Select 'Person ID','Blood Pressure'
from money.sleep_health_and_lifestyle_dataset
WHERE systolic >= 140 OR diastolic >= 90;

---Q29. What is the gender split of each sleep disorder?

Select Gender,count(*) as n ,'Sleep Disorder' from money.sleep_health_and_lifestyle_dataset
group by Gender,'Sleep Disorder'
order by 'Sleep Disorder' 

----Q31. Rank occupations by average sleep quality using a window function.

Select Occupation,
       Round(Avg(`Quality of Sleep`),2) as Avg_QualitySleep,
       Rank() over( Order by Avg(`Quality of Sleep`) desc) as Rank_Quality 
From money.sleep_health_and_lifestyle_dataset
Group by  Occupation

---Q33. Find the person with the highest stress in each occupation.
Select * From (
	Select *, 
           Row_Number() Over (partition by  Occupation
                             Order by (`Stress Level`) desc) as rn
    from money.sleep_health_and_lifestyle_dataset) t
    where rn = 1;

---Q34. How do you compare each person sleep with their occupation average?

Select 'Person ID',Occupation,'Sleep Duration',
        Round(Avg('Sleep Duration') over (partition by Occupation),2) as Avg_SleepDuration,
        Round('Sleep Duration' - Avg('Sleep Duration')  over( Partition by Occupation ),2) as Avg_Occupation
from  money.sleep_health_and_lifestyle_dataset
        
SELECT 'person id', occupation, 'sleep_duration',
  ROUND(AVG('sleep_duration') OVER (PARTITION BY occupation),2) AS occ_avg,
  ROUND('sleep_duration' - AVG('sleep_duration') OVER (PARTITION BY occupation),2) AS diff
FROM money.sleep_health_and_lifestyle_dataset

-----Q35. Write a CTE to find occupations whose average sleep is below the overall average.

With OCC AS (
         Select Occupation,Avg(`Sleep Duration`) as Avg_Sleep 
           from money.sleep_health_and_lifestyle_dataset
		Group by Occupation)
	Select * from OCC
where Avg_Sleep <(Select Avg(`Sleep Duration`) from money.sleep_health_and_lifestyle_dataset)
        
        
----Q37. How do you calculate a running total or cumulative percentage by age?

Select Age,Count(*) as n,
        Sum(count(*)) over( Order by age) as  Running_Total,
        Round(sum(count(*)) over(Order by age )*100.0/sum(count(*)) over(),1) as cum_pct
from money.sleep_health_and_lifestyle_dataset
group by Age
        
----Q38. How do you pivot sleep disorders into columns by occupation?

Select Occupation,
      Sum('Sleep Disorder'= 'Insomnia') as Insomnia,
      Sum('Sleep Disorder'='Sleep Apnea') as Apna,
      Sum('Sleep Disorder' = 'None') as Healty
from money.sleep_health_and_lifestyle_dataset
group by Occupation
 
 
 ---Q39. Find the median sleep duration.
 Select Round(avg('Sleep Duration'),2) as Median_Sleepduraction 
 from
 (
 Select 'Sleep Duration',
 Row_number() over( order by 'Sleep Duration' desc) as rn
 from money.sleep_health_and_lifestyle_dataset
 
select * from money.sleep_health_and_lifestyle_dataset

-----



