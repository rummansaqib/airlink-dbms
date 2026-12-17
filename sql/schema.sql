-- AirLink DBMS — airline management database
-- Author: Rumman Saqib
-- Works in MySQL and SQLite.

CREATE TABLE airports (
  code      CHAR(3) PRIMARY KEY,          -- IATA code, e.g. ISB
  name      VARCHAR(120) NOT NULL,
  city      VARCHAR(60) NOT NULL,
  country   VARCHAR(60) NOT NULL
);

CREATE TABLE aircraft (
  aircraft_id INTEGER PRIMARY KEY,
  model       VARCHAR(60) NOT NULL,
  seats       INTEGER NOT NULL CHECK (seats > 0)
);

CREATE TABLE flights (
  flight_id   INTEGER PRIMARY KEY,
  flight_no   VARCHAR(10) NOT NULL,
  origin      CHAR(3) NOT NULL REFERENCES airports(code),
  destination CHAR(3) NOT NULL REFERENCES airports(code),
  departs_at  DATETIME NOT NULL,
  arrives_at  DATETIME NOT NULL,
  aircraft_id INTEGER NOT NULL REFERENCES aircraft(aircraft_id),
  base_fare   DECIMAL(10,2) NOT NULL,
  CHECK (origin <> destination)
);

CREATE TABLE passengers (
  passenger_id INTEGER PRIMARY KEY,
  full_name    VARCHAR(100) NOT NULL,
  passport_no  VARCHAR(20) UNIQUE NOT NULL,
  phone        VARCHAR(20)
);

CREATE TABLE bookings (
  booking_id   INTEGER PRIMARY KEY,
  flight_id    INTEGER NOT NULL REFERENCES flights(flight_id),
  passenger_id INTEGER NOT NULL REFERENCES passengers(passenger_id),
  seat         VARCHAR(4) NOT NULL,
  class        VARCHAR(10) NOT NULL CHECK (class IN ('Economy', 'Business')),
  fare_paid    DECIMAL(10,2) NOT NULL,
  status       VARCHAR(10) NOT NULL DEFAULT 'Confirmed' CHECK (status IN ('Confirmed', 'Cancelled')),
  UNIQUE (flight_id, seat)
);

-- Seats sold and remaining per flight
CREATE VIEW flight_load AS
SELECT f.flight_id, f.flight_no, f.origin, f.destination, f.departs_at, a.seats,
       COUNT(CASE WHEN b.status = 'Confirmed' THEN 1 END) AS sold,
       a.seats - COUNT(CASE WHEN b.status = 'Confirmed' THEN 1 END) AS remaining
FROM flights f
JOIN aircraft a ON a.aircraft_id = f.aircraft_id
LEFT JOIN bookings b ON b.flight_id = f.flight_id
GROUP BY f.flight_id, f.flight_no, f.origin, f.destination, f.departs_at, a.seats;
