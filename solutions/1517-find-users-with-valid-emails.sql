/*
1517. Find Users With Valid E-Mails

Write a solution to find the users who have valid emails.
A valid e-mail has a prefix name and a domain where:
    The prefix name is a string that may contain letters (upper or lower case), digits, underscore '_', period '.', and/or dash '-'. The prefix name must start with a letter.
    The domain must be exactly '@leetcode.com' in lowercase.
Return the result table in any order.

Table: Users
+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| user_id       | int     |
| name          | varchar |
| mail          | varchar |
+---------------+---------+


Input: 
  Users table:
  +---------+-----------+-------------------------+
  | user_id | name      | mail                    |
  +---------+-----------+-------------------------+
  | 1       | Winston   | winston@leetcode.com    |
  | 2       | Jonathan  | jonathanisgreat         |
  | 3       | Annabelle | bella-@leetcode.com     |
  | 4       | Sally     | sally.come@leetcode.com |
  | 5       | Marwan    | quarz#2020@leetcode.com |
  | 6       | David     | david69@gmail.com       |
  | 7       | Shapiro   | .shapo@leetcode.com     |
  +---------+-----------+-------------------------+
*/


SELECT user_id, name, mail -- returns the user's id, name, and email address
FROM Users
WHERE REGEXP_LIKE(mail, '^[a-zA-Z][a-zA-Z0-9._-]*@leetcode\\.com$', 'c');
/* ^[a-zA-Z] ensures the email's prefix is anchored to the first character and begins with an uppercase or lowercase letter
[a-zA-Z0-9._-]* matches combinations of specified uppercase, lowercase, and special characters while the '-' prevents it from being treated as a range of characters
@leetcode\\.com$ ensures the exact domain name matches the definition of a valid email
'c' is needed since REGEXP_LIKE doesn't have case sensitivty and will accept the domain @LEETCODE.COM without this parameter */


/*
Output: 
  +---------+-----------+-------------------------+
  | user_id | name      | mail                    |
  +---------+-----------+-------------------------+
  | 1       | Winston   | winston@leetcode.com    |
  | 3       | Annabelle | bella-@leetcode.com     |
  | 4       | Sally     | sally.come@leetcode.com |
  +---------+-----------+-------------------------+
*/
