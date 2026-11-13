SELECT *
FROM parks_and_recreation.employee_demographics;

Select first_name
FROM parks_and_recreation.employee_demographics;

SELECT first_name, last_name, birth_date, age, (age + 10)*10
FROM parks_and_recreation.employee_demographics; 

SELECT first_name
FROM parks_and_recreation.employee_demographics;

SELECT gender
FROM parks_and_recreation.employee_demographics;

SELECT distinct gender
FROM parks_and_recreation.employee_demographics;

SELECT *
FROM parks_and_recreation.employee_salary
WHERE first_name = "Leslie";

SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary >= '50000';

SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary > '75000';

SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary < '25000';

SELECT *
FROM parks_and_recreation.employee_salary
WHERE salary != '25000';

SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE age > '25' AND gender = 'male';

SELECT *
FROM parks_and_recreation.employee_demographics
WHERE age > '44' OR NOT gender = 'male';

SELECT *
FROM parks_and_recreation.employee_demographics
Where first_name LIKE "JER%";

# % anything 
# _ specific

SELECT gender
FROM parks_and_recreation.employee_demographics
group by gender;

SELECT gender, AVG(age)
FROM parks_and_recreation.employee_demographics
group by gender;

SELECT *
FROM parks_and_recreation.employee_salary;

SELECT occupation, AVG(salary)
FROM parks_and_recreation.employee_salary
group by occupation;

SELECT occupation, salary
FROM parks_and_recreation.employee_salary
group by occupation, salary;

SELECT gender, MAX(age), MIN(age)
FROM parks_and_recreation.employee_demographics
group by gender;

SELECT gender, MAX(age), MIN(age), COUNT(age)
FROM parks_and_recreation.employee_demographics
group by gender;
# here basically count is calculating how many rows are there for it like 4 females and 7 males

SELECT *
FROM parks_and_recreation.employee_demographics;

SELECT *
FROM parks_and_recreation.employee_demographics
order by first_name;

SELECT *
FROM parks_and_recreation.employee_demographics
order by first_name desc;

SELECT *
FROM parks_and_recreation.employee_demographics
order by gender;

SELECT *
FROM parks_and_recreation.employee_demographics
order by age;

SELECT *
FROM parks_and_recreation.employee_demographics
order by age desc;

SELECT *
FROM parks_and_recreation.employee_demographics
order by gender, age;

SELECT *
FROM parks_and_recreation.employee_demographics
order by first_name, age;

SELECT *
FROM parks_and_recreation.employee_demographics
order by age, first_name;
# both are same but just to be on a clarity understand the output, one gives the first name in a sequence and then age whereas the second gives the age and then first name as a sequence

SELECT *
FROM parks_and_recreation.employee_demographics
order by gender, age desc;

SELECT *
FROM parks_and_recreation.employee_demographics
order by 5, 4 desc;

# here 5th is gender and 4th is age so i just gave their column position and here we got the output

SELECT gender, avg(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender
Having AVG(age) > 40;

SELECT first_name, avg(age)
FROM parks_and_recreation.employee_demographics
GROUP BY first_name
Having AVG(age) > 40;

SELECT *
FROM parks_and_recreation.employee_salary;

SELECT occupation, salary
FROM parks_and_recreation.employee_salary
WHERE occupation LIKE '%manager%';
# here if you had given an average, it would have never run here reason being group had never happened so of what thing it would give you the average of

SELECT occupation, avg(salary)
FROM parks_and_recreation.employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation;
# here group by basically did the aggregate work by which we got values"

SELECT occupation, avg(salary)
FROM parks_and_recreation.employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
having avg(salary) > 60000;
# this is something where can't do which is the comparison amongst them only after getting an aggregated value

SELECT *
FROM parks_and_recreation.employee_demographics
LIMIT 3;
# Here, it has limited the columns to only 3 so we're confined till 3 only, seems easy right but it can be combined with group by and gets made really powerful

SELECT *
FROM parks_and_recreation.employee_demographics
order by age desc
LIMIT 3;

SELECT *
FROM parks_and_recreation.employee_demographics
order by age desc
LIMIT 2,1; 
# here we started at 2nd row and came down 1 row as per the input

SELECT gender, avg(age) as avg_age
from parks_and_recreation.employee_demographics
group by gender
having avg_age > 40;
# here as acted as one more thing which could just rename the data and make a new query itself, we don't really have to keep as even if we do not, it'll still consider that over there as is there

SELECT*
FROM parks_and_recreation.employee_demographics
JOIN employee_salary 
on employee_demographics.employee_id = employee_salary.employee_id;

SELECT*
FROM parks_and_recreation.employee_demographics;

SELECT*
FROM parks_and_recreation.employee_salary;

SELECT*
FROM parks_and_recreation.employee_demographics AS edj
JOIN employee_salary AS eds 
on edj.employee_id = eds.employee_id;

SELECT edj.employee_id,age,occupation
FROM parks_and_recreation.employee_demographics AS edj
JOIN employee_salary AS eds 
on edj.employee_id = eds.employee_id;

SELECT *
FROM parks_and_recreation.employee_demographics AS edj
LEFT JOIN employee_salary AS eds 
on edj.employee_id = eds.employee_id;

SELECT *
FROM parks_and_recreation.employee_demographics AS edj
Right JOIN employee_salary AS eds 
on edj.employee_id = eds.employee_id;

SELECT *
FROM parks_and_recreation.employee_salary As emps1
Join employee_salary As emps2 
on emps1.employee_id = emps2.employee_id;

SELECT emps1.employee_id As id_santa,
emps1.first_name As firstname_santa,
emps1.last_name As lastname_santa,
emps2.employee_id As emp_id,
emps2.first_name As emp_fname,
emps2.last_name As emp_lname
FROM parks_and_recreation.employee_salary As emps1
Join employee_salary As emps2 
on emps1.employee_id + 1  = emps2.employee_id;
# here basically we wanted to surprise the employees with thwir secret santa as we assigned and every simple employee with their secret santa leading to which we now have each person assigned with secret santa

SELECT *
FROM parks_and_recreation.employee_demographics AS edj
JOIN employee_salary AS eds 
on edj.employee_id = eds.employee_id
JOIN parks_departments AS pd
on pd.department_id = eds.dept_id
# Multiple Joins
;

SELECT first_name, last_name
from employee_demographics
union all 
select first_name, last_name
from employee_salary;
# unique

SELECT first_name, last_name, "OLD Man" As Label
from employee_demographics
where age > 40 and gender = "Male"
union
SELECT first_name, last_name, "Old Lady" As label
from employee_demographics
where age > 40 and gender = "Female"
union
SELECT first_name, last_name, "Highly Paid Emoloyee" As Label
from employee_salary
where salary > 70000
order by first_name, last_name;

select length('skyfall');

select first_name, length(first_name)
from employee_demographics
order by length(first_name);

select upper('Anshuman');

select lower('Anshuman');

select last_name, length(last_name), upper(last_name)
from employee_demographics;

select trim('      sky     ');

select ltrim('      sky     ');

select rtrim('      sky     ');

select *
from employee_demographics;

select first_name, left(gender, 1)
# here this number after this gender is basically asking how many characters do you want there if i wanted whole male and female i could have added 6 there too )
from employee_demographics;

select * 
from employee_salary;

select first_name, last_name
from employee_demographics
union #(union all)
select first_name, last_name
from employee_salary;

select first_name, left(last_name,1)
from employee_demographics;

select first_name, left(last_name,1), right(gender,6) 
from employee_demographics;

select first_name, substr(last_name,1,3)
from employee_demographics;

select first_name, substr(last_name,1,3), substr(birth_date,1,4) as Birth_year
from employee_demographics;

select *
from employee_demographics;

select first_name, replace(last_name, last_name, left(last_name,1)) As last_letter
from employee_demographics;


select first_name, locate('a',last_name)
from employee_demographics;

select first_name, last_name, concat(last_name,' ',first_name) as name
from employee_demographics;

select *
from employee_demographics;

select employee_id, concat(first_name,last_name), age, gender, birth_date,
case
when gender = 'male' or birth_date >= 1975 then 'Eligible' 
end
from employee_demographics;

select first_name, last_name, age, 
case when age <= 30 then 'Young'
when age between 31 and 50 then 'Old'
when age between 51 and 70 then 'Chief Guests' 
end As guest_type
from employee_demographics;

Select *
from employee_salary;

# less than 50k = 5% bonus
# greater than 50k = 7% bonus
# finance = 10% bonus
Select first_name, last_name, salary,
case when salary <= 50000 then salary + (salary*0.05) # * 1.05
when salary > 50000 then salary + (salary*0.07) # *1.07
end As total_salary,
case when dept_id = 6 then salary * .10
end As bonus
from employee_salary;

Select * 
from parks_departments;

select *
from employee_demographics;

select * 
from employee_demographics
where employee_id in (
Select employee_id
from employee_salary
where dept_id = 1); 

select *
from employee_salary;

select first_name, salary, 
(select avg(salary)
from employee_salary)
from employee_salary;

select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender;

select *
from (select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender) as Aggregated;

select gender, avg(max(age))
from (select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender) as Aggregated; # unknown field

select gender, avg(`max(age)`)
from (select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender) as Aggregated
group by gender; # unknown field # really confusing 

select gender, avg(salary)
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id
group by gender;

select gender, avg(salary) over()
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;

select employee_demographics.first_name, employee_demographics.last_name, gender, sum(salary) over(partition by gender order by employee_demographics.employee_id) as rolling_total
# instead of the average salary, this time we'll be using sum of salaries  
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

select employee_demographics.first_name, employee_demographics.last_name, gender, salary, row_number() over()
# it is basically giving a dedicated row number to each row so that if at all our sr number has missed some data we can add it again here
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

select employee_demographics.first_name, employee_demographics.last_name, gender, salary, row_number() over()
# it is basically giving a dedicated row number to each row so that if at all our sr number has missed some data we can add it again here
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

select employee_demographics.first_name, employee_demographics.last_name, gender, salary, row_number() over(partition by gender)
# if we do partition by gender or anything else then there will be repition based on the uniqueness
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

select employee_demographics.first_name, employee_demographics.last_name, gender, salary, 
row_number() over(partition by gender order by salary desc)
# here we have used the order by based on off salary which in resultant will rank it 
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

select employee_demographics.first_name, employee_demographics.last_name, gender, salary, 
row_number() over(partition by gender order by salary desc) as row_num,
rank() over(partition by gender order by salary desc) as rank_num
# here we have used rank and it looks very much similar except when it finds duplicates, it at that time finds one 5 and then another when having the same number it skips and goes to next number like ( 5, 5, 7) which is also called as not numerically but positionally
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

select employee_demographics.first_name, employee_demographics.last_name, gender, salary, 
row_number() over(partition by gender order by salary desc) as row_num,
rank() over(partition by gender order by salary desc) as rank_num,
dense_rank() over(partition by gender order by salary desc) as dense_rank_num
# here we have used dense rank and it looks very much similar except when it finds duplicates, it at that time finds one 5 and then another when having the same number it stays to the same like ( 5, 5, 6) which is also called as not positionally but numerically 
from employee_demographics
join employee_salary
on employee_demographics.employee_id = employee_salary.employee_id;
# this was fun

# Advanced CTE

with cte_example as
( 
select gender, avg(salary) as Average_Salary, max(salary) as Max_Salary, min(salary) as Min_Salary, count(salary) as Count_Salary
from employee_demographics
join employee_salary
on employee_demographics.employee_id=employee_salary.employee_id
group by gender
)
select avg(average_salary)#* 
from cte_example
# we can do this using subquery but it'll be little tougher, you can check in the video at 02:02:21
# although cte and subquery both would give you the output but cte is more advanced and preffered as it does the work a lot quicker
;

select avg(average_salary)#* 
from cte_example;

with cte_example1 as
( 
select employee_id, gender, birth_date
from employee_demographics
where birth_date > '1985-01-01'
),
	cte_example2 as
( 
select employee_id, salary
from employee_salary
where salary > 50000
)
select * 
from cte_example1
join cte_example2
on cte_example1.employee_id = cte_example2.employee_id;

# Advanced tempt_table

CREATE TEMPORARY TABLE tempt_table
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);

select *
from tempt_table
;

INSERT INTO tempt_table
VALUES('Alex','Freberg','Lord of the Rings; The Two Towers');

select *
from tempt_table;

Select *
from employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
SELECT *
from employee_salary
where salary >= 50000;

SELECT *
from salary_over_50k;

# Advanced Stored Procedures

SELECT * 
from employee_salary
where salary >= 50000;

CREATE PROCEDURE Large_Salaries()
select *
from employee_salary
where salary >= 50000;

Call Large_Salaries();

DELIMITER $$
CREATE PROCEDURE Large_Salaries3() # We're saying that delimiter $$ is this that will separate the queries here, so my queries will go
# only in one starting from begin and ending at $$ which says this is the end
BEGIN
	select *
	from employee_salary
	where salary >= 50000;
	select *
	from employee_salary
	where salary >= 10000; 
END $$
DELIMITER ;

CALL Large_Salaries3();

#Parameter
DELIMITER $$
CREATE PROCEDURE Large_Salaries5(P_EMPLOYEE_ID INT) 
BEGIN
	SELECT salary
    # i removed everything and selected salary plus i removed where instead i added 1 during calling which means employee id
	FROM employee_salary
    WHERE employee_id = P_EMPLOYEE_ID;
END $$
DELIMITER ;
CALL Large_Salaries5(4);

# Advanced Trigger and Events
Select *
from employee_demographics;

Select *
from employee_salary;

DELIMITER $$
	CREATE TRIGGER INSERT_EMPLOYEE # Creating a trigger called Insert_Employee
    AFTER INSERT ON employee_salary # After a row in inserted in Employee_Salary 
    FOR EACH ROW # Here is what's gonna happen
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name) # We're gonna insert into Employee_Demographics ( ID, FN, LN )
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name); # Then we're taking the values New.ei, New.fn, New.ln
END $$
DELIMITER ;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation,
salary, dept_id)
VALUES ( 14, 'Jean-Ralphio', 'Saperstein', 'Exntertainment 720 CEO',1000000, NULL ); 

# Events
Select *
FROM employee_demographics;

Delimiter $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO 
BEGIN	
	DELETE	
    FROM employee_demographics
    WHERE age >= 60;
END $$
Delimiter ;

SHOW VARIABLES LIKE 'event%';

############################Projects#################################

#🕳️Data Cleaning

SELECT *
FROM layoffs;

# 1. Remove Duplicates
# 2. Standardize the data
# 3. Null Values or Black Values
# 4. Remove any columns

Create Table layoff_staging #Created one new table in order to make data meaningful 
Like layoffs;

Select * #Just to check all the data
From layoff_staging;

Insert layoff_staging #Copied all the data in layoff_staging in order to edit it, remember we should never work on raw data
Select * 
From layoffs;

# Creating a row number now in order to give the uniqueness using row number

Select *, 
ROW_NUMBER() OVER(
PARTITION BY company, industry, total_laid_off, percentage_laid_off, `date`) AS row_num
FROM layoff_staging;
# we have created a row number here 

# Now we'll work on CTE 
WITH duplicate_cte AS 
(
Select *, 
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoff_staging
)
SELECT * 
FROM duplicate_cte
WHERE row_num > 1;
# Now, these ones which we just got are the duplicate ones and these needs to be removed, changed the cte to partition over everything   	 	

# TO VERIFY IT, LET'S CHECK
SELECT * 
FROM layoff_staging
WHERE company = 'casper';
# but no wait these are not duplicated their funds raised are different, we need to do partition by every single of the column
# we got two duplicated of one making it 3, we'll remove two duplicated and keep one


WITH duplicate_cte AS 
(
Select *, 
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoff_staging
)
DELETE
FROM duplicate_cte
WHERE row_num > 1;
# Deleting the duplicated now


CREATE TABLE `layoff_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * 
FROM layoff_staging2
WHERE row_num > 1;

INSERT INTO layoff_staging2
Select *, 
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoff_staging;

DELETE 
FROM layoff_staging2
WHERE row_num > 1;

SELECT * 
FROM layoff_staging2
WHERE row_num > 1;

SET SQL_SAFE_UPDATES = 0;

DELETE 
FROM layoff_staging2
WHERE row_num > 1;

SET SQL_SAFE_UPDATES = 1;

SELECT * 
FROM layoff_staging2;

#🕳️ Standardizing Data - Finding issue in your data and then fixing it

SELECT company, TRIM(company) # ( TRIM REMOVES THE WHITE SPACES GIVEN HERE AND THERE )
FROM layoff_staging2;

UPDATE layoff_staging2
SET company = TRIM(company);

SELECT distinct(industry)
FROM layoff_staging2
Order by 1;

SELECT *
FROM layoff_staging2
where industry LIKE 'CRYPTO%';

UPDATE layoff_staging2
SET industry = 'Crypto'
where industry like 'Crypto%'; # (03:06:28)

SELECT distinct(Country)
FROM layoff_staging2
ORDER BY 1;

SELECT *
FROM layoff_staging2
ORDER BY 1;

UPDATE layoff_staging2 #2
SET country = TRIM(TRAILING '.' FROM country)
where country LIKE 'United States%';

SELECT DISTINCT country, TRIM(TRAILING '.' FROM country) #1
FROM layoff_staging2
ORDER BY 1;

SELECT *
FROM layoff_staging2;

#Changing date format from text to date for time series
SELECT `date`,
STR_TO_DATE(`date`, '%m/%d/%Y') AS dated
FROM layoff_staging2;

UPDATE layoff_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

SELECT `date`
FROM layoff_staging2;

#Changing the table itself for date column to get it coverted to date format instead of text
ALTER TABLE layoff_staging2
MODIFY COLUMN `date` DATE; #(Never do this on raw data )

SELECT *
FROM layoff_staging2
where total_laid_off IS NULL
AND percentage_laid_off IS NULL;

UPDATE layoff_staging2
SET industry = NULL
WHERE industry = ''; #we're just updaing null whereever it is blank

SELECT * 
FROM layoff_staging2
WHERE industry IS NULL
OR industry = ''; #let's see whether we can populate this data, further , the steps are getting added 

select * 
from layoff_staging2
where company LIKE "Bally's Interactive"; #Earlier it was AIRBNB 

SELECT t1.industry, t2.industry
from layoff_staging2 t1
JOIN layoff_staging2 t2
	ON t1.company = t2.company
    AND t1.location = t2.location
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;

UPDATE layoff_staging2 t1
JOIN layoff_staging2 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

SELECT * 
FROM layoff_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

DELETE
FROM layoff_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT *
FROM layoff_staging2;

ALTER TABLE layoff_staging2
DROP COLUMN row_num;

# Project 1 Finished 