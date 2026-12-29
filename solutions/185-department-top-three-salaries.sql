/*
185. Department Top Three Salaries

A company's executives are interested in seeing who earns the most money in each of the company's departments.
A high earner in a department is an employee who has a salary in the top three unique salaries for that department.
Write a solution to find the employees who are high earners in each of the departments.
Return the result table in any order.

Table: Employee
+--------------+---------+
| Column Name  | Type    |
+--------------+---------+
| id           | int     |
| name         | varchar |
| salary       | int     |
| departmentId | int     |
+--------------+---------+

Table: Department
+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| name        | varchar |
+-------------+---------+


Input: 
  Employee table:
  +----+-------+--------+--------------+
  | id | name  | salary | departmentId |
  +----+-------+--------+--------------+
  | 1  | Joe   | 85000  | 1            |
  | 2  | Henry | 80000  | 2            |
  | 3  | Sam   | 60000  | 2            |
  | 4  | Max   | 90000  | 1            |
  | 5  | Janet | 69000  | 1            |
  | 6  | Randy | 85000  | 1            |
  | 7  | Will  | 70000  | 1            |
  +----+-------+--------+--------------+

  Department table:
  +----+-------+
  | id | name  |
  +----+-------+
  | 1  | IT    |
  | 2  | Sales |
  +----+-------+
*/


WITH RankedSalaries AS ( -- creates a cte to rank salaries within departments
    SELECT
        d.name AS Department,
        e.name AS Employee,
        e.salary AS Salary,
        DENSE_RANK() OVER ( -- assigns a rank to each salary without skipping values that match
            PARTITION BY d.id -- restarts the ranking to assign values for each department
            ORDER BY e.salary DESC -- rank from highest salary to lowest salary
        ) AS sal_rank
    FROM Employee e
    INNER JOIN Department d ON d.id = e.departmentId -- joins Department tabel on Employees using Department table's id key
)
SELECT -- filters the ranked results
    Department,
    Employee,
    Salary
FROM RankedSalaries
WHERE sal_rank <= 3; -- keep only the top three ranked salaries across departments


/*
Output:
  +------------+----------+--------+
  | Department | Employee | Salary |
  +------------+----------+--------+
  | IT         | Max      | 90000  |
  | IT         | Joe      | 85000  |
  | IT         | Randy    | 85000  |
  | IT         | Will     | 70000  |
  | Sales      | Henry    | 80000  |
  | Sales      | Sam      | 60000  |
  +------------+----------+--------+
*/
