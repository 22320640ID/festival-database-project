
USE music_festival_db;

START TRANSACTION;

-- Seed data. All names and contact details are supplied as fictional examples.
INSERT INTO venues (venue_id, venue_name, city, capacity) VALUES
    (1, 'Seafront Arts Park', 'Limassol', 1600),
    (2, 'Old Town Music Hall', 'Nicosia', 450);

INSERT INTO stages (stage_id, venue_id, stage_name, capacity) VALUES
    (1, 1, 'Main Stage', 1000),
    (2, 1, 'Harbour Stage', 400),
    (3, 2, 'Hall Stage', 450);

INSERT INTO events (event_id, event_name, event_type, venue_id, start_date, end_date, status, budget) VALUES
    (1, 'Limassol Summer Sounds', 'Festival', 1, '2027-07-17', '2027-07-18', 'Planned', 24000.00),
    (2, 'Nicosia Jazz Night', 'Concert', 2, '2027-09-11', '2027-09-11', 'On Sale', 9000.00);

INSERT INTO artists (artist_id, stage_name, genre, country, booking_fee, contact_email) VALUES
    (1, 'Amber Current', 'Indie Pop', 'Cyprus', 1500.00, 'amber@example.com'),
    (2, 'Harbour Echo', 'Electronic', 'Greece', 2200.00, 'harbour@example.com'),
    (3, 'Mosaic Trio', 'Jazz', 'Cyprus', 1250.00, 'mosaic@example.com');

INSERT INTO performances (performance_id, event_id, artist_id, stage_id, performance_date, start_time, end_time, agreed_fee) VALUES
    (1, 1, 1, 1, '2027-07-17', '18:00:00', '19:00:00', 1500.00),
    (2, 1, 2, 2, '2027-07-18', '19:00:00', '20:15:00', 2100.00),
    (3, 2, 3, 3, '2027-09-11', '20:00:00', '21:30:00', 1250.00);

INSERT INTO customers (customer_id, first_name, last_name, email, registered_at) VALUES
    (1, 'Eleni', 'Georgiou', 'eleni@example.com', '2027-05-10 09:00:00'),
    (2, 'Andreas', 'Christou', 'andreas@example.com', '2027-05-12 10:30:00'),
    (3, 'Maya', 'Demetriou', 'maya@example.com', '2027-05-13 12:00:00');

INSERT INTO ticket_types (ticket_type_id, event_id, type_name, price, quantity_available) VALUES
    (1, 1, 'General Admission', 35.00, 900),
    (2, 1, 'VIP', 85.00, 100),
    (3, 2, 'General Admission', 28.00, 349),
    (4, 2, 'Reserved Seating', 48.00, 99);

INSERT INTO tickets (ticket_id, ticket_type_id, customer_id, purchase_date, payment_method, status, qr_code) VALUES
    (1, 3, 1, '2027-05-14 14:10:00', 'Card', 'Valid', 'NJN-2027-0001'),
    (2, 4, 2, '2027-05-15 11:20:00', 'Online', 'Valid', 'NJN-2027-0002');

INSERT INTO staff (staff_id, first_name, last_name, role, hourly_rate, hire_date, email) VALUES
    (1, 'Sofia', 'Ioannou', 'Stage Manager', 19.00, '2027-04-01', 'sofia@example.com'),
    (2, 'Nikos', 'Petrou', 'Sound Technician', 17.50, '2027-04-08', 'nikos@example.com'),
    (3, 'Lea', 'Michael', 'Ticketing Assistant', 13.00, '2027-05-01', 'lea@example.com');

INSERT INTO event_staff (event_id, staff_id, assigned_role, hours_worked) VALUES
    (1, 1, 'Main Stage Manager', 0.0),
    (1, 2, 'Harbour Stage Audio', 0.0),
    (2, 2, 'Hall Audio', 0.0),
    (2, 3, 'Ticket Desk', 0.0);

INSERT INTO sponsors (sponsor_id, sponsor_name, industry, contact_email) VALUES
    (1, 'Saltline Roasters', 'Food and Beverage', 'saltline@example.com'),
    (2, 'Cedar Wave Telecom', 'Telecommunications', 'cedar@example.com');

INSERT INTO event_sponsors (event_id, sponsor_id, sponsorship_amount, sponsorship_level) VALUES
    (1, 1, 2500.00, 'Silver'),
    (1, 2, 6000.00, 'Gold'),
    (2, 1, 1000.00, 'Bronze');

-- Test 1: Expect all 12 tables to contain rows.
SELECT 'venues' AS table_name, COUNT(*) AS inserted_rows FROM venues
UNION ALL SELECT 'stages', COUNT(*) FROM stages
UNION ALL SELECT 'events', COUNT(*) FROM events
UNION ALL SELECT 'artists', COUNT(*) FROM artists
UNION ALL SELECT 'performances', COUNT(*) FROM performances
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'ticket_types', COUNT(*) FROM ticket_types
UNION ALL SELECT 'tickets', COUNT(*) FROM tickets
UNION ALL SELECT 'staff', COUNT(*) FROM staff
UNION ALL SELECT 'event_staff', COUNT(*) FROM event_staff
UNION ALL SELECT 'sponsors', COUNT(*) FROM sponsors
UNION ALL SELECT 'event_sponsors', COUNT(*) FROM event_sponsors;

-- Test 2: Expect the festival status to change from Planned to On Sale.
SELECT 'Before update' AS test_step, event_id, event_name, status
FROM events WHERE event_id = 1;
UPDATE events SET status = 'On Sale' WHERE event_id = 1 AND status = 'Planned';
SELECT 'After update' AS test_step, event_id, event_name, status
FROM events WHERE event_id = 1;

-- Test 3: Delete the demo customer only if they have no tickets.
-- Expect the customer count for ID 3 to go from 1 to 0.
SELECT 'Before delete' AS test_step, COUNT(*) AS customer_3_rows
FROM customers WHERE customer_id = 3;
DELETE FROM customers
WHERE customer_id = 3
  AND NOT EXISTS (SELECT 1 FROM tickets WHERE customer_id = 3);
SELECT 'After delete' AS test_step, COUNT(*) AS customer_3_rows
FROM customers WHERE customer_id = 3;

COMMIT;
