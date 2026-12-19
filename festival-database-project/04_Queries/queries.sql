-- 1
SELECT event_name, event_type, budget
FROM events
WHERE event_type = 'Festival'
OR budget < 10000;
-- 2
SELECT type_name, price
FROM ticket_types
WHERE price BETWEEN 30 AND 50;
-- 3
SELECT event_name, status
FROM events
WHERE status IN ('Planned', 'On Sale');
-- 4
SELECT event_name
FROM events
WHERE event_name LIKE '%Jazz%';
-- 5
SELECT DISTINCT genre
FROM artists;
-- 6
SELECT COUNT(*) AS Total_Artists
FROM artists;
-- 7
SELECT SUM(budget) AS Total_Budget
FROM events;
-- 8
SELECT ROUND(AVG(booking_fee), 2) AS Average_Fee
FROM artists;
-- 9
SELECT
    MIN(price) AS Cheapest_Ticket,
    MAX(price) AS Most_Expensive_Ticket
FROM ticket_types;
-- 10
SELECT
    genre,
    COUNT(*) AS Artist_Count
FROM artists
GROUP BY genre;
-- 11
SELECT
    event_type,
    SUM(budget) AS Total_Budget
FROM events
GROUP BY event_type;
-- 12
SELECT
    event_type,
    SUM(budget) AS Total_Budget
FROM events
GROUP BY event_type
HAVING SUM(budget) > 10000;
-- 13
SELECT
    CONCAT(first_name, ' ', last_name) AS Full_Name
FROM customers;
-- 14
SELECT
    event_name,
    budget,
    CASE
        WHEN budget >= 20000 THEN 'High'
        WHEN budget >= 10000 THEN 'Medium'
        ELSE 'Low'
    END  Budget_Category
FROM events;
-- 15
SELECT
    event_name,
    DATEDIFF(end_date, start_date) + 1 AS Duration_Days
FROM events;
-- 16
SELECT
    e.event_name,
    v.venue_name,
    v.city
FROM events e
INNER JOIN venues v
    ON e.venue_id = v.venue_id;
-- 17
SELECT
    a.stage_name,
    p.performance_date,
    p.start_time,
    p.end_time
FROM artists a
INNER JOIN performances p
    ON a.artist_id = p.artist_id;
-- 18
SELECT
    a.stage_name,
    e.event_name,
    v.venue_name
FROM performances p
JOIN artists a
    ON p.artist_id = a.artist_id
JOIN events e
    ON p.event_id = e.event_id
JOIN venues v
    ON e.venue_id = v.venue_id;
-- 19
SELECT
    c.first_name,
    c.last_name,
    t.ticket_id,
    t.status
FROM customers c
LEFT JOIN tickets t
    ON c.customer_id = t.customer_id;
-- 20
SELECT
    c.first_name,
    c.last_name
FROM customers c
LEFT JOIN tickets t
    ON c.customer_id = t.customer_id
WHERE t.ticket_id IS NULL;
-- 21
SELECT
    e.event_name,
    p.performance_date,
    p.start_time
FROM performances p
RIGHT JOIN events e
    ON p.event_id = e.event_id;
-- 22
SELECT stage_name AS Name
FROM artists

UNION

SELECT first_name AS Name
FROM customers;
-- 23
SELECT event_name AS Information
FROM events

UNION ALL

SELECT city AS Information
FROM venues;
-- 24
SELECT
    stage_name,
    booking_fee
FROM artists
WHERE booking_fee > (
    SELECT AVG(booking_fee)
    FROM artists
);
-- 25
SELECT
    stage_name
FROM artists
WHERE artist_id IN (
    SELECT p.artist_id
    FROM performances p
    JOIN events e
        ON p.event_id = e.event_id
    WHERE e.event_type = 'Festival'
);
-- 26
SELECT
    e.event_name,
    (
        SELECT COUNT(*)
        FROM ticket_types tt
        JOIN tickets t
            ON tt.ticket_type_id = t.ticket_type_id
        WHERE tt.event_id = e.event_id
    ) AS Tickets_Sold
FROM events e;
-- 27
SELECT AVG(IFNULL(agreed_fee, 0)) AS average_fee
FROM performances;
-- 28
SELECT 
    e.event_name, 
    COUNT(p.event_id) AS performance_count 
FROM performances p
JOIN events e ON p.event_id = e.event_id
GROUP BY e.event_id, e.event_name 
HAVING COUNT(*) > 1;
-- 29
SELECT stage_name,
       COALESCE(booking_fee, 0) AS fee
FROM artists;
-- 30
SELECT LOWER(stage_name) AS lowercase_name,
       UPPER(stage_name) AS uppercase_name
FROM artists;
-- 31
SELECT stage_name,
       SUBSTR(stage_name, 1, 5) AS short_name
FROM artists;
-- 32
SELECT event_name,
       LENGTH(event_name) AS name_length
FROM events;
-- 33
SELECT REPLACE(event_name, 'Summer', 'Winter') AS new_name
FROM events;
-- 34
SELECT type_name,
       ROUND(price, 0) AS rounded_price
FROM ticket_types;
-- 35
SELECT type_name,
       MOD(price, 10) AS remainder
FROM ticket_types;
-- 36
SELECT event_name,
       ADDDATE(start_date, INTERVAL 7 DAY) AS new_date
FROM events;
-- 37
SELECT event_name,
       SUBDATE(start_date, INTERVAL 10 DAY) AS earlier_date
FROM events;
-- 38
SELECT event_name,
       DATE_FORMAT(start_date, '%Y') AS event_year,
       DATE_FORMAT(start_date, '%M') AS event_month,
       DATE_FORMAT(start_date, '%d') AS event_day,
       DATE_FORMAT(start_date, '%u') AS week_number
FROM events;
-- 39
SELECT event_name,
       LAST_DAY(start_date) AS last_day_of_month
FROM events;
-- 40
SELECT event_name,
       DATE_ADD(start_date, INTERVAL 3 MONTH) AS new_date
FROM events;
-- 41
SELECT DATE_FORMAT(start_date, '%d-%m-%Y') AS formatted_date
FROM events;
-- 42
SELECT FORMAT(budget, 2) AS formatted_budget
FROM events;
-- 43
SELECT ROUND(AVG(IFNULL(agreed_fee, 0)), 2) AS average_fee
FROM performances;