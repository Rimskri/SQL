-- Suppose HR wants to generate an employee report where all employee names appear in uppercase and email addresses in lowercase.

SELECT
    emp_id,
    UPPER(emp_name) AS Employee_Name,
    LOWER(emp_email) AS Employee_Email
FROM Employee;

-- Suppose HR wants to generate a unique employee code using the employee ID and display the employee's name along with their department ID.

SELECT
    CONCAT('EMP-', emp_id) AS Employee_Code,
    CONCAT(emp_name, ' - Department ', dept_id) AS Employee_Details
FROM Employee;

-- HR wants to generate a report of active employees.

-- Display the following columns:
-- - Employee code in the format EMP-101 (using the actual employee ID).
-- - Employee name in uppercase.
-- - Employee email in lowercase.
-- - Employee details in the format Rahul - Active.
-- Conditions:
-- - Include only active employees.
-- - Salary must be greater than ₹50,000.
-- - Sort by salary in descending order.

SELECT CONCAT('EMP-',emp_id) AS `Employee Code`, UPPER(emp_name), LOWER(emp_email), CONCAT(emp_name, ' - ', emp_status) AS `Employee Details` FROM Employee WHERE emp_status = 'Active' AND emp_salary> 50000 ORDER BY emp_salary DESC; 

SELECT
    CONCAT_WS(' - ', emp_id, emp_name, emp_status)
    AS `Employee Details`
FROM Employee; --what it does it do same like concat only difference is whatever the separator you want to use you can use it once and then just add the column in normally scenario when you use concat you will need to mention that '-' multiple time so if you are sure about it yes you want to use same separator for every case then just use it no need to use concat use concat_Ws and if you are going to put diff diff separator for every case then you will need to use the concat

Suppose HR wants to identify employees whose names contain fewer than five characters for data verification.

SELECT emp_id, emp_name, CHAR_LENGTH(emp_name) AS `Name Length` FROM Employee WHERE CHAR_LENGTH(emp_name) < 5;

SELECT LENGTH('রিমি'), CHAR_LENGTH('রিমি'); -- Because the char_lenth actuatly mesage the charater length where length measure calculate text size in bytes

OUTPUT 
LENGTH	CHAR_LENGTH
12	        4

-- TRIM(), LTRIM() and RTRIM()
-- These functions remove unnecessary spaces from text.
-- Function	Purpose
-- TRIM()	Removes spaces from both sides
-- LTRIM()	Removes spaces from the left side
-- RTRIM()	Removes spaces from the right side

-- Suppose employee names and emails were imported from an Excel file containing unnecessary spaces.
-- Important point
-- TRIM() does not remove spaces between words.
UPDATE Employee
SET emp_name = TRIM(emp_name),
    emp_email = TRIM(emp_email);

-- - If you don't provide the length, it extracts everything from the starting position to the end.
-- - A negative starting position counts backwards from the end.

-- Suppose HR wants to generate an employee code using the first three characters of the employee's name and their employee ID.

SELECT emp_id, emp_name, CONCAT_WS(' - ',UPPER(SUBSTRING(emp_name,1,3)),emp_id) AS `Employee Code` FROM Employee;

-- These functions extract a specific number of characters from the beginning or end of a string.
-- - LEFT() — Extracts characters from the beginning.
-- - RIGHT() — Extracts characters from the end.

-- Suppose HR wants to generate short employee identifiers using the first three and last two characters of employee names.

SELECT emp_id, emp_name,  LEFT(emp_name, 3) AS `Prefix`, RIGHT(emp_name, 2) AS `Suffix` FROM Employee;

SELECT CONCAT('XXXXXX', RIGHT('9876543210', 4));

Difference between SUBSTRING(), LEFT() and RIGHT()
Requirement	Function
Extract from any position	SUBSTRING()
Extract from the beginning	LEFT()
Extract from the end	RIGHT()


-- Suppose our company changes its email domain from @mail.com to @company.com.

SELECT emp_email, REPLACE(emp_email, '@mail.com', '@accenture.com') AS `New Employee Email` FROM Employee; 


UPDATE Employee
SET emp_email = REPLACE(emp_email, '@mail.com', '@company.com')
WHERE emp_email LIKE '%@mail.com';

SELECT REPLACE('987-654-3210', '-', '');


What is the difference?
    LOCATE()	                    INSTR()
Search value comes first	String comes first
Supports starting position	Does not support starting position
Returns 0 if not found	    Returns 0 if not found

LOCATE(search_value, string, starting_position)
The starting position is optional.

INSTR(string, search_value)

SELECT
    emp_id,
    emp_email,
    LEFT(emp_email, LOCATE('@', emp_email) - 1)
    AS `Username`
FROM Employee;

-- SUBSTRING_INDEX() extracts text based on a separator, instead of a character position.

SELECT SUBSTRING_INDEX('rahul@mail.com', '@', 1); --SQL—starts from the left, finds the first @, and returns everything before it.

SELECT SUBSTRING_INDEX('rahul@mail.com', '@', -1); --SQL starts from the right, finds the first @, and returns everything after it.



-- Using our Employee table, display the following:
-- Column	Expected format for Rahul
-- Employee Code	EMP-1-RAH
-- Employee Name (uppercase)	RAHUL
-- Cleaned Email (lowercase, without surrounding spaces)	rahul@mail.com
-- Employee Summary (skip any NULL values)	Rahul - 2 - Active
-- Name Character Count	5
-- Name Size in Bytes	5
-- Middle Name Characters (3 characters starting from position 2)	ahu
-- Last Two Characters of Name	ul
-- Username	rahul
-- Email Domain	mail.com
-- Position of @ in Email	6
-- Position of . after @	11
-- New Email Address (replace @mail.com with @company.com)	rahul@company.com
-- Name Without Leading Spaces	Rahul
-- Name Without Trailing Spaces	Rahul
-- Conditions
-- - Consider only active employees.
-- - Salary must be greater than ₹50,000.
-- - Experience must be at least 2 years.
-- - Sort by salary in descending order and employee name in ascending order when salaries are equal.
-- - Do not permanently modify the database.
-- - Perform everything in a single query.
'
SELECT
    CONCAT('EMP-', emp_id, '-', UPPER(LEFT(emp_name, 3)))
        AS `Employee Code`,

    UPPER(emp_name)
        AS `Employee Name`,

    LOWER(TRIM(emp_email))
        AS `Cleaned Email`,

    CONCAT_WS(' - ', emp_name, dept_id, emp_status)
        AS `Employee Summary`,

    CHAR_LENGTH(emp_name)
        AS `Name Character Count`,

    LENGTH(emp_name)
        AS `Name Size in Bytes`,

    SUBSTRING(emp_name, 2, 3)
        AS `Middle Characters`,

    RIGHT(emp_name, 2)
        AS `Last Two Characters`,

    SUBSTRING_INDEX(emp_email, '@', 1)
        AS `Username`,

    SUBSTRING_INDEX(emp_email, '@', -1)
        AS `Email Domain`,

    INSTR(emp_email, '@')
        AS `Position of @`,

    LOCATE('.', emp_email, INSTR(emp_email, '@') + 1)
        AS `Position of Dot`,

    REPLACE(emp_email, '@mail.com', '@company.com')
        AS `New Email Address`,

    LTRIM(emp_name)
        AS `Name Without Leading Spaces`,

    RTRIM(emp_name)
        AS `Name Without Trailing Spaces`

FROM Employee
WHERE emp_status = 'Active'
    AND emp_salary > 50000
    AND emp_experience >= 2
ORDER BY emp_salary DESC, emp_name ASC;

