-- Sample data (fictional schedule)
INSERT INTO airports (code, name, city, country) VALUES
 ('ISB', 'Islamabad International Airport', 'Islamabad', 'Pakistan'),
 ('LHE', 'Allama Iqbal International Airport', 'Lahore', 'Pakistan'),
 ('KHI', 'Jinnah International Airport', 'Karachi', 'Pakistan'),
 ('DXB', 'Dubai International Airport', 'Dubai', 'UAE'),
 ('JED', 'King Abdulaziz International Airport', 'Jeddah', 'Saudi Arabia');

INSERT INTO aircraft (aircraft_id, model, seats) VALUES
 (1, 'Airbus A320', 12), (2, 'Boeing 777', 20), (3, 'ATR 72', 8);

INSERT INTO flights (flight_id, flight_no, origin, destination, departs_at, arrives_at, aircraft_id, base_fare) VALUES
 (1, 'AL101', 'ISB', 'KHI', '2026-12-20 08:00', '2026-12-20 10:00', 1, 18000),
 (2, 'AL102', 'KHI', 'ISB', '2026-12-20 18:00', '2026-12-20 20:00', 1, 18000),
 (3, 'AL201', 'LHE', 'DXB', '2026-12-21 03:30', '2026-12-21 06:00', 2, 65000),
 (4, 'AL301', 'ISB', 'JED', '2026-12-22 11:00', '2026-12-22 14:45', 2, 98000),
 (5, 'AL401', 'ISB', 'LHE', '2026-12-20 07:00', '2026-12-20 08:00', 3, 9500);

INSERT INTO passengers (passenger_id, full_name, passport_no, phone) VALUES
 (1, 'Usman Tariq', 'AB1234561', '0300-1111111'),
 (2, 'Sana Malik', 'AB1234562', '0301-2222222'),
 (3, 'Ahmed Raza', 'AB1234563', '0302-3333333'),
 (4, 'Hira Saeed', 'AB1234564', '0303-4444444'),
 (5, 'Zain Abbas', 'AB1234565', '0304-5555555'),
 (6, 'Mariam Iqbal', 'AB1234566', '0305-6666666');

INSERT INTO bookings (booking_id, flight_id, passenger_id, seat, class, fare_paid, status) VALUES
 (1, 1, 1, '1A', 'Business', 36000, 'Confirmed'),
 (2, 1, 2, '3C', 'Economy', 18000, 'Confirmed'),
 (3, 1, 3, '3D', 'Economy', 18000, 'Confirmed'),
 (4, 3, 4, '2A', 'Business', 130000, 'Confirmed'),
 (5, 3, 5, '10F', 'Economy', 65000, 'Confirmed'),
 (6, 4, 6, '12B', 'Economy', 98000, 'Confirmed'),
 (7, 4, 1, '1C', 'Business', 196000, 'Confirmed'),
 (8, 5, 2, '4A', 'Economy', 9500, 'Cancelled'),
 (9, 2, 3, '5B', 'Economy', 18000, 'Confirmed');
