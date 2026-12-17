-- name: Flight schedule with seats left
SELECT flight_no, origin || ' → ' || destination AS route, departs_at, seats, sold, remaining
FROM flight_load
ORDER BY departs_at;

-- name: Passenger manifest for AL101
SELECT b.seat, p.full_name, b.class, b.status
FROM bookings b
JOIN passengers p ON p.passenger_id = b.passenger_id
JOIN flights f ON f.flight_id = b.flight_id
WHERE f.flight_no = 'AL101'
ORDER BY b.seat;

-- name: Revenue per flight
SELECT f.flight_no, a1.city || ' → ' || a2.city AS route,
       SUM(CASE WHEN b.status = 'Confirmed' THEN b.fare_paid ELSE 0 END) AS revenue
FROM flights f
JOIN airports a1 ON a1.code = f.origin
JOIN airports a2 ON a2.code = f.destination
LEFT JOIN bookings b ON b.flight_id = f.flight_id
GROUP BY f.flight_id, f.flight_no, a1.city, a2.city
ORDER BY revenue DESC;

-- name: Flights from Islamabad
SELECT f.flight_no, a.city AS destination, f.departs_at, f.base_fare
FROM flights f JOIN airports a ON a.code = f.destination
WHERE f.origin = 'ISB'
ORDER BY f.departs_at;

-- name: Frequent flyers
SELECT p.full_name, COUNT(*) AS trips, SUM(b.fare_paid) AS total_spent
FROM bookings b JOIN passengers p ON p.passenger_id = b.passenger_id
WHERE b.status = 'Confirmed'
GROUP BY p.passenger_id, p.full_name
ORDER BY trips DESC, total_spent DESC;

-- name: Occupancy rate
SELECT flight_no, sold, seats, ROUND(100.0 * sold / seats, 1) AS occupancy_pct
FROM flight_load
ORDER BY occupancy_pct DESC;
