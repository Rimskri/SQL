## **SQL Numeric Functions — Revision Notes**

| Function     | Purpose                                       | Example               | Output |
| ------------ | --------------------------------------------- | --------------------- | ------ |
| `ROUND()`    | Rounds a number to specified decimal places   | `ROUND(45.678, 2)`    | 45.68  |
| `ROUND()`    | Rounds to the nearest integer                 | `ROUND(45.678)`       | 46     |
| `CEIL()`     | Rounds upward to the nearest integer          | `CEIL(45.2)`          | 46     |
| `CEILING()`  | Same as CEIL()                                | `CEILING(45.2)`       | 46     |
| `FLOOR()`    | Rounds downward to the nearest integer        | `FLOOR(45.8)`         | 45     |
| `TRUNCATE()` | Removes extra decimal digits without rounding | `TRUNCATE(45.678, 2)` | 45.67  |
| `ABS()`      | Returns the absolute (non-negative) value     | `ABS(-500)`           | 500    |
| `MOD()`      | Returns the remainder after division          | `MOD(10, 3)`          | 1      |

### **Additional useful numeric functions**

| Function     | Purpose                                                           | Example                 | Output     |
| ------------ | ----------------------------------------------------------------- | ----------------------- | ---------- |
| `POWER()`    | Raises a number to a specified power                              | `POWER(2, 3)`           | 8          |
| `SQRT()`     | Returns the square root                                           | `SQRT(25)`              | 5          |
| `FORMAT()`   | Formats a number with commas and decimal places; returns a string | `FORMAT(104362.567, 2)` | 104,362.57 |
| `GREATEST()` | Returns the largest among given values                            | `GREATEST(10, 20, 30)`  | 30         |
| `LEAST()`    | Returns the smallest among given values                           | `LEAST(10, 20, 30)`     | 10         |

**Important interview point:** `TRUNCATE(number, decimals)` is a numeric function, whereas `TRUNCATE TABLE` removes all records from a table. They are completely different.