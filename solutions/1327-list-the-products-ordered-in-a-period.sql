/*
1327. List the Products Ordered in a Period

Write a solution to get the names of products that have at least 100 units ordered in February 2020 and their amount.
Return the result table in any order.

Table: Products
+------------------+---------+
| Column Name      | Type    |
+------------------+---------+
| product_id       | int     |
| product_name     | varchar |
| product_category | varchar |
+------------------+---------+

Table: Orders
+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| product_id    | int     |
| order_date    | date    |
| unit          | int     |
+---------------+---------+


Input: 
  Products table:
  +-------------+-----------------------+------------------+
  | product_id  | product_name          | product_category |
  +-------------+-----------------------+------------------+
  | 1           | Leetcode Solutions    | Book             |
  | 2           | Jewels of Stringology | Book             |
  | 3           | HP                    | Laptop           |
  | 4           | Lenovo                | Laptop           |
  | 5           | Leetcode Kit          | T-shirt          |
  +-------------+-----------------------+------------------+

  Orders table:
  +--------------+--------------+----------+
  | product_id   | order_date   | unit     |
  +--------------+--------------+----------+
  | 1            | 2020-02-05   | 60       |
  | 1            | 2020-02-10   | 70       |
  | 2            | 2020-01-18   | 30       |
  | 2            | 2020-02-11   | 80       |
  | 3            | 2020-02-17   | 2        |
  | 3            | 2020-02-24   | 3        |
  | 4            | 2020-03-01   | 20       |
  | 4            | 2020-03-04   | 30       |
  | 4            | 2020-03-04   | 60       |
  | 5            | 2020-02-25   | 50       |
  | 5            | 2020-02-27   | 50       |
  | 5            | 2020-03-01   | 50       |
  +--------------+--------------+----------+
*/


SELECT p.product_name, SUM(o.unit) AS unit -- returns the name of the product and the sum of units purchased
FROM Products p
JOIN Orders o ON o.product_id = p.product_id -- inner join of Orders table on Products using product_id as the key
WHERE o.order_date BETWEEN '2020-02-01' AND '2020-02-29' -- 2020 is a leap year so this limits the date range to between Feb 1, 2020 and Feb 29, 2020
GROUP BY p.product_name -- resutls grouped by product name
HAVING SUM(o.unit) >= 100; -- only products with at least 100 units ordered


/*
Output: 
  +--------------------+---------+
  | product_name       | unit    |
  +--------------------+---------+
  | Leetcode Solutions | 130     |
  | Leetcode Kit       | 100     |
  +--------------------+---------+
*/
