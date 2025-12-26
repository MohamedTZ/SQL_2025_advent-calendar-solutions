-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH cte1 AS
(SELECT u.user_id, 
  DATE(m.sent_at) as day, 
  m.message_id
FROM npn_users AS u
INNER JOIN npn_messages AS m
ON u.user_id = m.sender_id),
cte2 AS
(SELECT 
  day,
  user_id,
  COUNT(message_id) AS total_messages
FROM cte1
GROUP BY day, user_id),
CTE3 AS
(SELECT 
  *,
  DENSE_RANK() OVER(PARTITION BY day ORDER BY total_messages DESC) AS dn_rnk
FROM cte2)
SELECT day, user_id, total_messages
FROM CTE3
WHERE dn_rnk = 1;
