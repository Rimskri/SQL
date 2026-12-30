Okay bro, let's keep only the **high-priority date and time functions** for MNC interviews and real-life backend projects.

| Function            | Purpose                                    | Example                                         | Output                |
| ------------------- | ------------------------------------------ | ----------------------------------------------- | --------------------- |
| `CURDATE()`         | Current date                               | `CURDATE()`                                     | 2026-12-30            |
| `NOW()`             | Current date and time                      | `NOW()`                                         | 2026-12-30 12:30:00   |
| `CURRENT_TIMESTAMP` | Automatic record timestamps                | `DEFAULT CURRENT_TIMESTAMP`                     | Current date and time |
| `YEAR()`            | Extract year                               | `YEAR('2026-12-30')`                            | 2026                  |
| `MONTH()`           | Extract month                              | `MONTH('2026-12-30')`                           | 12                    |
| `DAY()`             | Extract day                                | `DAY('2026-12-30')`                             | 30                    |
| `DATE()`            | Extract date from datetime                 | `DATE('2026-12-30 12:30:00')`                   | 2026-12-30            |
| `DATEDIFF()`        | Difference in days                         | `DATEDIFF('2026-12-30','2026-12-21')`           | 9                     |
| `TIMESTAMPDIFF()`   | Calculate age, experience or working hours | `TIMESTAMPDIFF(YEAR,'2020-01-01','2026-12-30')` | 6                     |
| `DATE_ADD()`        | Calculate future dates                     | `DATE_ADD('2026-12-01', INTERVAL 5 DAY)`        | 2026-12-06            |
| `DATE_SUB()`        | Calculate previous dates                   | `DATE_SUB('2026-12-30', INTERVAL 5 DAY)`        | 2026-12-25            |
| `DATE_FORMAT()`     | Format dates for reports                   | `DATE_FORMAT('2026-12-30','%d-%m-%Y')`          | 30-12-2026            |
| `LAST_DAY()`        | Find month-end date                        | `LAST_DAY('2026-12-15')`                        | 2026-12-31            |

### **Important interview question patterns**

1. Find employees who joined in the last 30 days.
2. Find employees who joined in the current month.
3. Calculate employee age using date of birth.
4. Calculate employee experience using joining date.
5. Calculate probation completion date after six months.
6. Count employees who joined each month and year.
7. Find employees who have completed five years in the company.

**These are sufficient for our current preparation.** We will practice 2–3 combined questions and move to **Window Functions**, which deserve more of your study time.

