/*
176. Second Highest Salary

Write a solution to find the second highest distinct salary from the Employee table.
If there is no second highest salary, return null (return None in Pandas).

Table: Employee
+-------------+------+
| Column Name | Type |
+-------------+------+
| id          | int  |
| salary      | int  |
+-------------+------+


Input: 
Employee table:
+----+--------+
| id | salary |
+----+--------+
| 1  | 100    |
| 2  | 200    |
| 3  | 300    |
+----+--------+
*/

SELECT MAX(salary) AS SecondHighestSalary -- selects the highest salary from the Employee table after excuting the WHERE clause
FROM Employee
WHERE salary < ( -- identifies the highest salary, then returns the second highest salary
    SELECT MAX(salary) -- selects the highest salary
    FROM Employee
    );

/*
Output: 
+---------------------+
| SecondHighestSalary |
+---------------------+
| 200                 |
+---------------------+
*/
