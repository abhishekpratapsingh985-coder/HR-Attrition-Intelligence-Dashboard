                                                      -- HR Attrition Analysis Project --
                                                    -- ----------------------------------- --   
-- Purpose :- Succesfully import raw data into SQL and build connection with Microsoft Power Bi,
--  so data stays updated , whenever we add or remove some part of detail from our database
 
 

--  CREATE DATABASe AND TABLES :- 
-- ================================

create database HR_Analysis;

use HR_Analysis;

create table employees(
	Employee_ID int,                             
	Age int,                                       
	Attrition char(5),
	Business_Travel varchar(20),
	Department varchar(30),
	Distance_from_Home int,
	Education varchar(15),
	Environment_Satisfaction int,
	Gender varchar(10),
	Salary float,
	Job_Involvment int,
	Job_Level int,
	Job_Role varchar(20),
	Job_Satisfaction int,
	Marital_Status varchar(30),
	No_of_companies_worked_previously int,
	Overtime char(5),
	Salary_hike_percent int,
	Total_working_year_experience int,
	work_life_balanced int,
	No_of_years_worked_at_current_company int,
	No_of_years_in_current_role int,
	Year_since_last_promotion int
);


-- Next use Table data import wizard to get table values from path......

-- For confirmation :-
select * from employees;            # we are getting 10000 rows as mention in dataset.... 
-- ---------------------------------------------------------------------------------------


-- NEXT STEP :- build connection with Power BI for interactive visuals...... 



-- UPDATING TABLE TO SEE IF ITS WORKING
-- =====================================

INSERT INTO Employees
(
	Employee_ID,Age,Attrition,Business_Travel,Department,Distance_From_Home,Education,
	Environment_Satisfaction,Gender,Salary,Job_Involvment,Job_Level,Job_Role,Job_Satisfaction,Marital_Status,
	No_of_Companies_Worked_previously,Overtime,Salary_Hike_percent,Total_working_year_experience,
	Work_life_balanced,No_of_years_worked_at_current_company,No_of_years_in_current_role,Year_since_last_promotion
)
VALUES
-- Employee 10001
(10001, 29, 'No', 'Travel Rarely', 'Sales', 8, 'Graduation', 3, 'Male', 55000, 3, 1, 'HR', 4, 'Single', 1, 'No', 12, 5, 3, 2, 2, 1),

-- Employee 10002
(10002, 41, 'Yes', 'Travel Frequently', 'IT', 15, 'Postgraduate', 2, 'Female', 73000, 2, 2, 'IT', 3, 'Married', 3, 'Yes', 20, 12, 2, 4, 3, 2),

-- Employee 10003
(10003, 34, 'No', 'Non-Travel', 'Finance', 5, 'Doctorate', 4, 'Male', 91000, 4, 3, 'Manager', 4, 'Divorced', 4, 'No', 15, 9, 4, 6, 4, 1),

-- Employee 10004
(10004, 26, 'Yes', 'Travel Rarely', 'Marketing', 20, 'Graduation', 1, 'Female', 48000, 2, 1, 'Developer', 2, 'Single', 2, 'Yes', 10, 3, 2, 1, 1, 0),

-- Employee 10005
(10005, 38, 'No', 'Travel Frequently', 'Operations', 10, 'Postgraduate', 3, 'Male', 82000, 3, 3, 'Business Analyst', 3, 'Married', 5, 'No', 17, 11, 3, 5, 5, 3);

SELECT COUNT(*)
FROM Employees