USE music_festival_db;

SELECT * FROM venues ORDER BY venue_id;
SELECT * FROM stages ORDER BY stage_id;
SELECT * FROM events ORDER BY event_id;
SELECT * FROM artists ORDER BY artist_id;
SELECT * FROM performances ORDER BY performance_id;
SELECT * FROM customers ORDER BY customer_id;
SELECT * FROM ticket_types ORDER BY ticket_type_id;
SELECT * FROM tickets ORDER BY ticket_id;
SELECT * FROM staff ORDER BY staff_id;
SELECT * FROM event_staff ORDER BY event_id, staff_id;
SELECT * FROM sponsors ORDER BY sponsor_id;
SELECT * FROM event_sponsors ORDER BY event_id, sponsor_id;