/*
196. Delete Duplicate Items

Write a solution to delete all duplicate emails, keeping only one unique email with the smallest id.
For SQL users, please note that you are supposed to write a DELETE statement and not a SELECT one.
For Pandas users, please note that you are supposed to modify Person in place.
After running your script, the answer shown is the Person table.
The driver will first compile and run your piece of code and then show the Person table.
The final order of the Person table does not matter.

Table: Person

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| email       | varchar |
+-------------+---------+


Input: 
  Person table:
  +----+------------------+
  | id | email            |
  +----+------------------+
  | 1  | john@example.com |
  | 2  | bob@example.com  |
  | 3  | john@example.com |
  +----+------------------+
*/


DELETE FROM Person -- specifies the table to delete rows from
WHERE id NOT IN(  -- excludes id's meeting the criteria of the subquery
    SELECT identity  -- selects the result to return as defined by the alias "identity"
    FROM (
        SELECT MIN(id) AS identity -- "identity" defined as the first queried record (email)
        FROM Person  -- data is being queried from the Person table
        GROUP BY email -- results are being grouped by email
    )
    AS selected -- alias for subquery assigned as "selected"
);


/*
Output: 
  +----+------------------+
  | id | email            |
  +----+------------------+
  | 1  | john@example.com |
  | 2  | bob@example.com  |
  +----+------------------+
*/
