-- HR wants to identify active employees who are available for new project assignments.

-- Conditions:
-- - The employee must belong to a department that has at least one active project with a budget greater than ₹2,00,000.
-- - The employee must not be assigned to any project.
-- - Do not manually enter employee IDs or department IDs.
-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- Sort by employee salary in descending order.

SELECT emp_id, emp_name, dept_id, emp_salary FROM Employee WHERE emp_status = 'Active' AND dept_id IN (SELECT dept_id FROM Projects WHERE project_status = 'Active' AND project_budget > 200000) AND emp_id NOT IN (SELECT emp_id FROM EmployeeProjects ) ORDER BY emp_salary DESC;

-- HR wants to find active employees whose experience is greater than the experience of at least one inactive employee.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee experience
-- - Employee salary
-- Sort by experience in descending order.

-- Do not manually enter the experience values.

SELECT emp_id, emp_name, emp_experience, emp_salary FROM Employee WHERE emp_status = 'Active' AND emp_experience > ANY (SELECT emp_experience FROM Employee WHERE emp_status = 'Inactive' ) ORDER BY emp_experience DESC;

-- HR wants to find active employees who earn more than every inactive employee and have experience greater than or equal to every inactive employee's experience.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Employee experience
-- Conditions:
-- - Do not manually enter salary or experience values.
-- - Sort by salary in descending order.


SELECT emp_id, emp_name, emp_experience, emp_salary FROM Employee WHERE emp_status = 'Active' AND emp_salary > ALL (SELECT emp_salary FROM Employee WHERE emp_status = 'Inactive' ) AND emp_experience >= ALL (SELECT emp_experience FROM Employee WHERE emp_status = 'Inactive' ) ORDER BY emp_salary DESC;


-- HR wants to find active projects assigned to employees who earn more than the company's average employee salary.

-- Display:
-- - Project ID
-- - Project name
-- - Project budget
-- - Project status
-- Conditions:
-- - Only active projects should appear.
-- - The qualifying employees must also be active.
-- - Do not manually calculate the average salary or enter any IDs.
-- - Do not display duplicate projects.
-- - Sort by project budget in descending order.

SELECT project_id, project_name, project_budget, project_status
FROM Projects
WHERE project_status = 'Active'
AND project_id IN (
    SELECT project_id
    FROM EmployeeProjects
    WHERE emp_id IN (
        SELECT emp_id
        FROM Employee
        WHERE emp_status = 'Active'
        AND emp_salary > (SELECT AVG(emp_salary) FROM Employee)
    )
)
ORDER BY project_budget DESC;


-- HR wants to find active employees assigned to active projects whose budgets are greater than the average budget of all active projects.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Employee experience
-- Conditions:
-- - No duplicate employees.
-- - No hardcoded IDs or budget amounts.
-- - Sort by employee salary in descending order..


SELECT emp_id, emp_name, emp_salary, emp_experience FROM Employee WHERE emp_status = 'Active' AND emp_id IN (SELECT emp_id FROM EmployeeProjects WHERE project_id IN (SELECT project_id FROM Projects WHERE project_status = 'Active' AND project_budget > ALL (SELECT AVG(project_budget) FROM Projects WHERE project_status = 'Active'))) ORDER BY emp_salary DESC;

-- HR wants a salary comparison report for all active employees.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee monthly salary
-- - Average monthly salary of all active employees
-- - Difference between the employee's salary and the active employees' average salary
-- - Highest salary among active employees
-- Conditions:
-- - Display only active employees.
-- - Round calculated amounts to two decimal places.
-- - Do not manually enter any calculated values.
-- - Sort by employee salary in descending order.

SELECT emp_id,
       emp_name,
       emp_salary,
       (SELECT ROUND(AVG(emp_salary), 2)
        FROM Employee
        WHERE emp_status = 'Active') AS `Average Monthly Salary`,

       ROUND(emp_salary - (
           SELECT AVG(emp_salary)
           FROM Employee
           WHERE emp_status = 'Active'
       ), 2) AS `Salary Difference`,

       (SELECT MAX(emp_salary)
        FROM Employee
        WHERE emp_status = 'Active') AS `Highest Salary`

FROM Employee
WHERE emp_status = 'Active'
ORDER BY emp_salary DESC;

-- HR wants a payroll summary based on the total monthly salary of active employees in each department.

-- Display:
-- - Total number of departments having active employees.
-- - Average department monthly payroll.
-- - Highest department monthly payroll.
-- - Lowest department monthly payroll.
-- Conditions:
-- - Consider only active employees.
-- - Round calculated amounts to two decimal places.
-- - Return a single summary row.
-- - Use a derived table.
-- - Do not manually enter any calculated values.

SELECT COUNT(*) AS `Total Departments`,
       ROUND(AVG(total_salary), 2) AS `Average Department Payroll`,
       ROUND(MAX(total_salary), 2) AS `Highest Department Payroll`,
       ROUND(MIN(total_salary), 2) AS `Lowest Department Payroll`
FROM (
    SELECT dept_id, SUM(emp_salary) AS total_salary
    FROM Employee
    WHERE emp_status = 'Active'
    GROUP BY dept_id
) AS department_report;

Same requirement: **Employee name aur department name fetch karna hai.**

### **Using correlated subquery**

```sql
SELECT e.emp_name,
       (
           SELECT d.dept_name
           FROM Departments d
           WHERE d.dept_id = e.dept_id
       ) AS Department
FROM Employee e;
```

### **Using INNER JOIN**

```sql
SELECT e.emp_name, d.dept_name AS Department
FROM Employee e
INNER JOIN Departments d
ON d.dept_id = e.dept_id;
```

Dono mein condition same hai:

```sql
d.dept_id = e.dept_id
```

- JOIN mein ye condition `ON` ke andar hai.
- Correlated subquery mein ye condition inner query ke `WHERE` mein hai.

Correlated subquery ke andar `e.dept_id` outer query se aa raha hai.

**Yahan dono approaches matching employees ke liye same result deti hain.** Difference ye hai ki correlated subquery wala version bina matching department ke bhi employee ko display karega, department name `NULL` ke saath. INNER JOIN us employee ko remove karega.


Achha, SQL ko 1 minute ke liye bhool jao. Tum developer ho, toh function ke example se samjho.

### **Normal subquery**

Imagine ek function hai:

```javascript
getAverageSalary()
```

Isko call karne ke liye koi argument dene ki zarurat nahi hai. Ye poori company ki average salary return karega.

Ab tum loop chala rahi ho:

```javascript
for (let employee of employees) {
    let average = getAverageSalary();
}
```

Har employee ke liye same average milega.

### **Correlated subquery**

Ab function hai:

```javascript
getAverageSalary(departmentId)
```

Isko result calculate karne ke liye department ID deni padegi.

```javascript
for (let employee of employees) {
    let average = getAverageSalary(employee.dept_id);
}
```

Ab Rahul ke liye department 2 jayega, Amit ke liye department 1 jayega.

### **SQL mein bhi bas yahi ho raha hai**

| Normal subquery              | Correlated subquery                   |
| ---------------------------- | ------------------------------------- |
| `getAverageSalary()`         | `getAverageSalary(employee.dept_id)`  |
| Koi outer input nahi chahiye | Outer employee ki information chahiye |
| Company average              | Employee ke department ka average     |

Ye JavaScript sirf samjhane ke liye hai.

**Correlated ka matlab hai dependent.** Inner query ko apna result nikalne ke liye outer query se input chahiye, jaise function ko argument chahiye.

Chalo sirf do employees lete hain.

**Employee table:**

| emp_name | dept_id |
| -------- | ------- |
| Rahul    | 2       |
| Amit     | 1       |

**Departments table (example):**

| dept_id | dept_name |
| ------- | --------- |
| 1       | IT        |
| 2       | HR        |

Mujhe dono employees ke department names chahiye.

```sql
SELECT e.emp_name,
       (
           SELECT dept_name
           FROM Departments
           WHERE dept_id = e.dept_id
       ) AS Department
FROM Employee e;
```

Ab jab outer query Rahul ki row par hogi, inner query banegi:

```sql
SELECT dept_name FROM Departments WHERE dept_id = 2;
```

Jab Amit ki row par hogi:

```sql
SELECT dept_name FROM Departments WHERE dept_id = 1;
```

### **Output**

| emp_name | Department |
| -------- | ---------- |
| Rahul    | HR         |
| Amit     | IT         |

Ab batao, inner query ko department ID kahan se mili?

**Outer query se!**

Isi wajah se ye correlated subquery hai.

Agar andar `WHERE dept_id = 2` hardcode kar deti, toh woh normal subquery hoti aur dono employees ke saamne HR aata.

Haan, ye requirement JOIN se bhi solve ho sakti hai. Ye example sirf correlated subquery samjhane ke liye hai.ss


-- HR wants a report showing every employee along with the average salary of their own department.

-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Average salary of their department
-- Conditions:
-- - Display all employees, including inactive employees.
-- - Calculate the department's average using all employees in that department.
-- - Round the average salary to two decimal places.
-- - Use a correlated subquery.
-- - Sort by department ID in ascending order.


SELECT e1.emp_id,
       e1.emp_name,
       e1.dept_id,
       e1.emp_salary,
       (
           SELECT ROUND(AVG(e2.emp_salary), 2)
           FROM Employee e2
           WHERE e2.dept_id = e1.dept_id
       ) AS `Department Average Salary`
FROM Employee e1
ORDER BY e1.dept_id ASC;


-- HR wants a report showing every employee along with the highest salary and total number of employees in their own department.

-- Display:
-- - Employee ID
-- - Employee name
-- - Department ID
-- - Employee salary
-- - Highest salary in their department
-- - Total employees in their department
-- Conditions:
-- - Display only active employees.
-- - Department calculations must include both active and inactive employees.
-- - Use correlated subqueries.
-- - Sort by department ID ascending, followed by employee salary descending.

SELECT e1.emp_id, e1.emp_name, e1.dept_id, e1.emp_salary, (SELECT MAX(emp_salary) FROM Employee e2 WHERE e2.dept_id = e1.dept_id) AS `Highes Salary`, (SELECT COUNT(*) FROM Employee e3 WHERE e3.dept_id = e1.dept_id) AS `Total Employee` FROM Employee e1
WHERE emp_status = 'Active' ORDER BY e1.dept_id ASC, e1.emp_salary DESC;

Chalo, tumhari query ko **ek-ek column aur ek-ek step** se dry run karte hain. Kuch bhi skip nahi karenge.

```sql
SELECT e1.emp_id,
       e1.emp_name,
       e1.dept_id,
       e1.emp_salary,
       (
           SELECT MAX(emp_salary)
           FROM Employee e2
           WHERE e2.dept_id = e1.dept_id
       ) AS `Highest Salary`,
       (
           SELECT COUNT(*)
           FROM Employee e3
           WHERE e3.dept_id = e1.dept_id
       ) AS `Total Employee`
FROM Employee e1
WHERE emp_status = 'Active'
ORDER BY e1.dept_id ASC, e1.emp_salary DESC;
```

# **Step 1: FROM Employee e1**

Sabse pehle logically SQL Employee table ko identify karega aur usko `e1` naam dega.

| emp_id | emp_name | dept_id | emp_salary | emp_status |
| ------ | -------- | ------- | ---------- | ---------- |
| 1      | Rahul    | 2       | 63525.00   | Active     |
| 2      | Priya    | 2       | 40000.00   | Inactive   |
| 3      | Amit     | 1       | 104362.50  | Active     |
| 4      | Sneha    | 4       | 45000.00   | Inactive   |
| 5      | Arjun    | 1       | 104362.50  | Active     |

# **Step 2: WHERE**

```sql
WHERE emp_status = 'Active'
```

Outer query se Priya aur Sneha filter out ho jayengi.

| emp_id | emp_name | dept_id | emp_salary |
| ------ | -------- | ------- | ---------- |
| 1      | Rahul    | 2       | 63525.00   |
| 3      | Amit     | 1       | 104362.50  |
| 5      | Arjun    | 1       | 104362.50  |

Ab hum in teen employees ki result rows banayenge.

# **Step 3: SELECT — Rahul ki row**

Samjhane ke liye pehle Rahul ki row process karte hain.

### **Column 1**

```sql
e1.emp_id
```

Value: `1`

### **Column 2**

```sql
e1.emp_name
```

Value: `Rahul`

### **Column 3**

```sql
e1.dept_id
```

Value: `2`

### **Column 4**

```sql
e1.emp_salary
```

Value: `63525.00`

Ab tak hamare paas ye data hai:

| emp_id | emp_name | dept_id | emp_salary |
| ------ | -------- | ------- | ---------- |
| 1      | Rahul    | 2       | 63525.00   |

### **Column 5 — Highest Salary**

Ab pehli subquery aayi:

```sql
SELECT MAX(emp_salary)
FROM Employee e2
WHERE e2.dept_id = e1.dept_id
```

**3.5.1 — FROM Employee e2**

SQL original Employee table ko `e2` ke naam se reference karega. Ismein Priya aur Sneha bhi hain.

**3.5.2 — WHERE**

Rahul ka `e1.dept_id` currently `2` hai.

Isliye condition logically banegi:

```sql
WHERE e2.dept_id = 2
```

Ab matching records:

| emp_name | dept_id | emp_salary |
| -------- | ------- | ---------- |
| Rahul    | 2       | 63525.00   |
| Priya    | 2       | 40000.00   |

**3.5.3 — SELECT MAX(emp_salary)**

In dono salaries mein maximum find karega.

Result: `63525.00`

Ab fifth column ki value mil gayi.

### **Column 6 — Total Employee**

Ab second subquery aayi:

```sql
SELECT COUNT(*)
FROM Employee e3
WHERE e3.dept_id = e1.dept_id
```

**3.6.1 — FROM Employee e3**

Original Employee table ko `e3` naam se reference karega.

**3.6.2 — WHERE**

Rahul ka department ID abhi bhi 2 hai.

```sql
WHERE e3.dept_id = 2
```

Matching records:

| emp_name | dept_id |
| -------- | ------- |
| Rahul    | 2       |
| Priya    | 2       |

**3.6.3 — SELECT COUNT(\*)**

Total matching rows count karega.

Result: `2`

### **Rahul ki complete row**

| emp_id | emp_name | dept_id | emp_salary | Highest Salary | Total Employee |
| ------ | -------- | ------- | ---------- | -------------- | -------------- |
| 1      | Rahul    | 2       | 63525.00   | 63525.00       | 2              |

# **Step 4: SELECT — Amit ki row**

Ab outer query Amit ki row par aayi.

| Column          | Value     |
| --------------- | --------- |
| `e1.emp_id`     | 3         |
| `e1.emp_name`   | Amit      |
| `e1.dept_id`    | 1         |
| `e1.emp_salary` | 104362.50 |

### **First subquery**

Ab `e1.dept_id = 1` hai.

```sql
SELECT MAX(emp_salary)
FROM Employee e2
WHERE e2.dept_id = 1;
```

Matching records:

| Employee | Salary    |
| -------- | --------- |
| Amit     | 104362.50 |
| Arjun    | 104362.50 |

Maximum salary: `104362.50`

### **Second subquery**

```sql
SELECT COUNT(*)
FROM Employee e3
WHERE e3.dept_id = 1;
```

Matching employees: Amit and Arjun.

Total: `2`

### **Amit ki complete row**

| emp_id | emp_name | dept_id | emp_salary | Highest Salary | Total Employee |
| ------ | -------- | ------- | ---------- | -------------- | -------------- |
| 3      | Amit     | 1       | 104362.50  | 104362.50      | 2              |

# **Step 5: SELECT — Arjun ki row**

Ab outer query Arjun ki row par aayi.

| Column          | Value     |
| --------------- | --------- |
| `e1.emp_id`     | 5         |
| `e1.emp_name`   | Arjun     |
| `e1.dept_id`    | 1         |
| `e1.emp_salary` | 104362.50 |

### **First subquery**

```sql
SELECT MAX(emp_salary)
FROM Employee e2
WHERE e2.dept_id = 1;
```

Result: `104362.50`

### **Second subquery**

```sql
SELECT COUNT(*)
FROM Employee e3
WHERE e3.dept_id = 1;
```

Result: `2`

### **Arjun ki complete row**

| emp_id | emp_name | dept_id | emp_salary | Highest Salary | Total Employee |
| ------ | -------- | ------- | ---------- | -------------- | -------------- |
| 5      | Arjun    | 1       | 104362.50  | 104362.50      | 2              |

# **Step 6: ORDER BY**

```sql
ORDER BY e1.dept_id ASC, e1.emp_salary DESC;
```

Pehle department ID ascending, phir same department ke andar salary descending.

### **Final output**

| emp_id | emp_name | dept_id | emp_salary | Highest Salary | Total Employee |
| ------ | -------- | ------- | ---------- | -------------- | -------------- |
| 3      | Amit     | 1       | 104362.50  | 104362.50      | 2              |
| 5      | Arjun    | 1       | 104362.50  | 104362.50      | 2              |
| 1      | Rahul    | 2       | 63525.00   | 63525.00       | 2              |

Amit aur Arjun ki salary same hai, isliye unka relative order change bhi ho sakta hai.

### **Sabse important observation**

| Outer query ka current employee | `e1.dept_id` used inside both subqueries |
| ------------------------------- | ---------------------------------------- |
| Rahul                           | 2                                        |
| Amit                            | 1                                        |
| Arjun                           | 1                                        |

**Jaise-jaise outer query ki row change hui, waise-waise inner query ko milne wala department ID change hua. Isi ko correlated subquery kehte hain.**

Ye conceptual dry run hai. Actual database optimizer calculation ko cache ya optimize kar sakta hai; SQL ko physically isi order mein har calculation karna zaroori nahi hai.


SELECT e1.emp_id, e1.emp_name, e1.emp_salary, e1.dept_id
FROM Employee e1
WHERE e1.emp_salary > (
    SELECT AVG(e2.emp_salary)
    FROM Employee e2
    WHERE e2.dept_id = e1.dept_id
);

### **Step 1 — FROM**

```sql
FROM Employee e1
```

Sabse pehle SQL `Employee` table ko identify karega aur uska alias `e1` rakhega.

Abhi saare 5 employees available hain. Koi filtering ya salary calculation nahi hui hai.


### **Step 2 — Outer WHERE**

```sql
WHERE e1.emp_salary > (...)
```

Ab logically SQL employee ki row consider karega.

Suppose pehli row Rahul ki hai:

- `e1.emp_salary = 63525`
- `e1.dept_id = 2`

Ab `63525` ko kis value se compare karna hai, ye jaanne ke liye SQL andar wali subquery evaluate karega.

### **Step 3 — Inner FROM**

```sql
FROM Employee e2
```

Ab inner query original Employee table ko `e2` alias ke saath reference karegi.

`e2` mein saare 5 employees available hain.

Outer query mein Rahul ki current values abhi bhi wahi hain:

- `e1.emp_salary = 63525`
- `e1.dept_id = 2`

### **Step 4 — Inner WHERE**

```sql
WHERE e2.dept_id = e1.dept_id
```

Rahul ka `e1.dept_id = 2` hai.

Isliye condition logically banegi:

```sql
WHERE e2.dept_id = 2
```

Ab inner query ke paas sirf ye do records bachenge:

| emp_name | dept_id | emp_salary |
| -------- | ------- | ---------- |
| Rahul    | 2       | 63525      |
| Priya    | 2       | 40000      |


### **Step 5 — Inner SELECT**

```sql
SELECT AVG(e2.emp_salary)
```

Ab inner query filtered records ki average salary calculate karegi.

```plaintext
(63525 + 40000) / 2 = 51762.50
```

Inner query `51762.50` return karegi.

### **Step 6 — Complete Outer WHERE**

```sql
WHERE e1.emp_salary > (...)
```

Ab inner query ka result mil gaya hai.

Rahul ke liye condition banegi:

```plaintext
63525 > 51762.50
```

Result: **True**

Isliye Rahul ki row outer WHERE condition pass kar jayegi.


-- Management wants to find active projects whose budgets are greater than the average budget of all projects in their own department.

-- Display:
-- - Project ID
-- - Project name
-- - Department ID
-- - Project budget
-- Conditions:
-- - Display only active projects.
-- - Calculate the department's average budget using all projects, regardless of their status.
-- - Sort by project budget in descending order.
-- - Use a correlated subquery inside WHERE.

SELECT p1.project_id, p1.project_name, p1.dept_id, p1.project_budget FROM Projects p1 WHERE project_status = 'Active' AND p1.project_budget >  (SELECT AVG(p2.project_budget) FROM Projects p2 WHERE p2.dept_id = p1.dept_id ) ORDER BY p1.project_budget DESC;

-- HR wants to identify active employees who have been assigned at least one project but have never worked as a Coordinator on any project.

-- Display:
-- - Employee ID
-- - Employee name
-- - Employee salary
-- - Employee experience
-- Conditions:
-- - Employee must be active.
-- - Employee must have at least one project assignment.
-- - Employee must not have any project assignment with the role 'Coordinator'.
-- - Do not display duplicate employees.
-- - Sort by salary in descending order.
-- - Use both EXISTS and NOT EXISTS.

SELECT e1.emp_id, e1.emp_name, e1.emp_salary, e1.emp_experience
 FROM Employee e1
  WHERE e1.emp_status = 'Active'
   AND  EXISTS ( 
    SELECT ep.emp_id 
    FROM EmployeeProjects ep 
    WHERE e1.emp_id = ep.emp_id 
    )  
    AND  NOT EXISTS(
    SELECT emp_id 
    FROM Employee Projects ep 
    WHERE  e1.emp_id = ep.emp_id 
     AND ep.project_role = 'Coordinator' 
     ) 
     ORDER BY e1.emp_salary DESC;

--      Management wants to find departments that have at least one active employee but no inactive employees.

-- Display:
-- - Department ID
-- - Department name
-- - Department location
-- Conditions:
-- - Departments without employees should not appear.
-- - Departments containing even one inactive employee should be excluded.
-- - Sort by department name in ascending order.
-- - Use both EXISTS and NOT EXISTS.

SELECT d1.dept_id, d1.dept_name, d1.dept_location FROM Departments d1 WHERE EXISTS (SELECT e1.dept_id FROM Employee e1 WHERE e1.dept_id = d1.dept_id AND e1.emp_status = 'Active') AND NOT EXISTS (SELECT e1.dept_id FROM Employee e1 WHERE e1.dept_id = d1.dept_id AND e1.emp_status = 'Inactive') ORDER BY d1.dept_name ASC; 

SELECT d.dept_id, d.dept_name, d.dept_location
FROM Departments d
INNER JOIN Employee e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name, d.dept_location
HAVING COUNT(CASE WHEN e.emp_status = 'Active' THEN 1 END) >= 1
AND COUNT(CASE WHEN e.emp_status = 'Inactive' THEN 1 END) = 0
ORDER BY d.dept_name ASC;


