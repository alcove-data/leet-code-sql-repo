/*
1484. Group Sold Products By The Date

Write a solution to find for each date the number of different products sold and their names.
The sold products names for each date should be sorted lexicographically.
Return the result table ordered by sell_date.

Table Activities:
+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| sell_date   | date    |
| product     | varchar |
+-------------+---------+


Input: 
  Activities table:
  +------------+------------+
  | sell_date  | product     |
  +------------+------------+
  | 2020-05-30 | Headphone  |
  | 2020-06-01 | Pencil     |
  | 2020-06-02 | Mask       |
  | 2020-05-30 | Basketball |
  | 2020-06-01 | Bible      |
  | 2020-06-02 | Mask       |
  | 2020-05-30 | T-Shirt    |
  +------------+------------+
*/


SELECT
    sell_date,
    COUNT(DISTINCT product) AS num_sold, -- returns the count of unique products
    GROUP_CONCAT(DISTINCT product) AS products -- concatenates a list of unique product names
FROM Activities
GROUP BY sell_date -- results grouped by date sold
ORDER BY sell_date, products -- resuls queried chronologically by sell date and alphaebetically by product name


/*
Output: 
  +------------+----------+------------------------------+
  | sell_date  | num_sold | products                     |
  +------------+----------+------------------------------+
  | 2020-05-30 | 3        | Basketball,Headphone,T-shirt |
  | 2020-06-01 | 2        | Bible,Pencil                 |
  | 2020-06-02 | 1        | Mask                         |
  +------------+----------+------------------------------+
*/
