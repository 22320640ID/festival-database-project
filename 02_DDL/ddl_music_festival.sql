
DROP DATABASE IF EXISTS music_festival_db;
CREATE DATABASE music_festival_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE music_festival_db;

-- 1. VENUES
CREATE TABLE venues (
    venue_id    INT AUTO_INCREMENT PRIMARY KEY,
    venue_name  VARCHAR(100) NOT NULL,
    city        VARCHAR(60)  NOT NULL,
    country     VARCHAR(60)  NOT NULL DEFAULT 'Cyprus',
    address     VARCHAR(200),
    capacity    INT NOT NULL,
    CONSTRAINT chk_venue_capacity CHECK (capacity > 0),
    CONSTRAINT uq_venue_name_city UNIQUE (venue_name, city)
) ;

-- 2. STAGES 
CREATE TABLE stages (
    stage_id    INT AUTO_INCREMENT PRIMARY KEY,
    venue_id    INT NOT NULL,
    stage_name  VARCHAR(80) NOT NULL,
    capacity    INT NOT NULL,
    CONSTRAINT chk_stage_capacity CHECK (capacity > 0),
    CONSTRAINT fk_stage_venue FOREIGN KEY (venue_id)
        REFERENCES venues(venue_id) ON DELETE CASCADE,
    CONSTRAINT uq_stage UNIQUE (venue_id, stage_name)
) ;

-- 3. EVENTS 
CREATE TABLE events (
    event_id     INT AUTO_INCREMENT PRIMARY KEY,
    event_name   VARCHAR(120) NOT NULL,
    event_type   VARCHAR(20)  NOT NULL DEFAULT 'Concert',
    venue_id     INT NOT NULL,
    start_date   DATE NOT NULL,
    end_date     DATE NOT NULL,
    status       VARCHAR(20) NOT NULL DEFAULT 'Planned',
    budget       DECIMAL(12,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_event_venue FOREIGN KEY (venue_id) REFERENCES venues(venue_id),
    CONSTRAINT chk_event_type   CHECK (event_type IN ('Festival', 'Concert')),
    CONSTRAINT chk_event_status CHECK (status IN ('Planned', 'On Sale', 'Sold Out', 'Completed', 'Cancelled')),
    CONSTRAINT chk_event_budget CHECK (budget >= 0),
    CONSTRAINT chk_event_dates  CHECK (end_date >= start_date)
) ;

-- 4. ARTISTS
CREATE TABLE artists (
    artist_id      INT AUTO_INCREMENT PRIMARY KEY,
    stage_name     VARCHAR(100) NOT NULL UNIQUE,
    genre          VARCHAR(50)  NOT NULL,
    country        VARCHAR(60),
    booking_fee    DECIMAL(10,2) NOT NULL DEFAULT 0,
    contact_email  VARCHAR(120) UNIQUE,
    CONSTRAINT chk_artist_fee CHECK (booking_fee >= 0)
) ;

-- 5. PERFORMANCES 
CREATE TABLE performances (
    performance_id   INT AUTO_INCREMENT PRIMARY KEY,
    event_id         INT NOT NULL,
    artist_id        INT NOT NULL,
    stage_id         INT NOT NULL,
    performance_date DATE NOT NULL,
    start_time       TIME NOT NULL,
    end_time         TIME NOT NULL,
    agreed_fee       DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_perf_event  FOREIGN KEY (event_id)  REFERENCES events(event_id)   ON DELETE CASCADE,
    CONSTRAINT fk_perf_artist FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    CONSTRAINT fk_perf_stage  FOREIGN KEY (stage_id)  REFERENCES stages(stage_id),
    CONSTRAINT chk_perf_time  CHECK (end_time > start_time),
    CONSTRAINT chk_perf_fee   CHECK (agreed_fee >= 0),
    CONSTRAINT uq_perf_slot   UNIQUE (stage_id, performance_date, start_time)
) ;

-- 6. CUSTOMERS
CREATE TABLE customers (
    customer_id    INT AUTO_INCREMENT PRIMARY KEY,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    email          VARCHAR(120) NOT NULL UNIQUE,
    phone          VARCHAR(25),
    birth_date     DATE,
    registered_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ;

-- 7. TICKET_TYPES
CREATE TABLE ticket_types (
    ticket_type_id      INT AUTO_INCREMENT PRIMARY KEY,
    event_id            INT NOT NULL,
    type_name           VARCHAR(50) NOT NULL,
    price               DECIMAL(8,2) NOT NULL,
    quantity_available  INT NOT NULL,
    CONSTRAINT fk_tt_event FOREIGN KEY (event_id)
        REFERENCES events(event_id) ON DELETE CASCADE,
    CONSTRAINT chk_tt_price CHECK (price >= 0),
    CONSTRAINT chk_tt_qty   CHECK (quantity_available >= 0),
    CONSTRAINT uq_ticket_type UNIQUE (event_id, type_name)
) ;

-- 8. TICKETS 
CREATE TABLE tickets (
    ticket_id       INT AUTO_INCREMENT PRIMARY KEY,
    ticket_type_id  INT NOT NULL,
    customer_id     INT NOT NULL,
    purchase_date   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payment_method  VARCHAR(20) NOT NULL DEFAULT 'Card',
    status          VARCHAR(15) NOT NULL DEFAULT 'Valid',
    qr_code         VARCHAR(40) NOT NULL UNIQUE,
    CONSTRAINT fk_ticket_type     FOREIGN KEY (ticket_type_id) REFERENCES ticket_types(ticket_type_id),
    CONSTRAINT fk_ticket_customer FOREIGN KEY (customer_id)    REFERENCES customers(customer_id),
    CONSTRAINT chk_ticket_payment CHECK (payment_method IN ('Card', 'Cash', 'Online', 'Bank Transfer')),
    CONSTRAINT chk_ticket_status  CHECK (status IN ('Valid', 'Used', 'Refunded', 'Cancelled'))
) ;

-- 9. STAFF
CREATE TABLE staff (
    staff_id     INT AUTO_INCREMENT PRIMARY KEY,
    first_name   VARCHAR(50) NOT NULL,
    last_name    VARCHAR(50) NOT NULL,
    role         VARCHAR(50) NOT NULL,
    hourly_rate  DECIMAL(6,2) NOT NULL DEFAULT 10.00,
    hire_date    DATE NOT NULL DEFAULT (CURRENT_DATE),
    email        VARCHAR(120) UNIQUE,
    CONSTRAINT chk_staff_rate CHECK (hourly_rate > 0)
) ;

-- 10. EVENT_STAFF 
CREATE TABLE event_staff (
    event_id      INT NOT NULL,
    staff_id      INT NOT NULL,
    assigned_role VARCHAR(50) NOT NULL,
    hours_worked  DECIMAL(5,1) NOT NULL DEFAULT 0,
    PRIMARY KEY (event_id, staff_id),
    CONSTRAINT fk_es_event FOREIGN KEY (event_id) REFERENCES events(event_id) ON DELETE CASCADE,
    CONSTRAINT fk_es_staff FOREIGN KEY (staff_id) REFERENCES staff(staff_id)  ON DELETE CASCADE,
    CONSTRAINT chk_es_hours CHECK (hours_worked >= 0)
) ;

-- 11. SPONSORS
CREATE TABLE sponsors (
    sponsor_id    INT AUTO_INCREMENT PRIMARY KEY,
    sponsor_name  VARCHAR(100) NOT NULL UNIQUE,
    industry      VARCHAR(60),
    contact_email VARCHAR(120)
) ;

-- 12. EVENT_SPONSORS 
CREATE TABLE event_sponsors (
    event_id            INT NOT NULL,
    sponsor_id          INT NOT NULL,
    sponsorship_amount  DECIMAL(12,2) NOT NULL,
    sponsorship_level   VARCHAR(15) NOT NULL DEFAULT 'Silver',
    PRIMARY KEY (event_id, sponsor_id),
    CONSTRAINT fk_sp_event   FOREIGN KEY (event_id)   REFERENCES events(event_id)     ON DELETE CASCADE,
    CONSTRAINT fk_sp_sponsor FOREIGN KEY (sponsor_id) REFERENCES sponsors(sponsor_id) ON DELETE CASCADE,
    CONSTRAINT chk_sp_amount CHECK (sponsorship_amount > 0),
    CONSTRAINT chk_sp_level  CHECK (sponsorship_level IN ('Bronze', 'Silver', 'Gold', 'Platinum'))
) ;
