-- =============================================================================
-- CineBook - PostgreSQL / Supabase Seed Data
-- Run AFTER schema.sql in Supabase SQL Editor or psql
-- =============================================================================

-- =============================================================================
-- LOCATIONS (5 cities)
-- =============================================================================
INSERT INTO locations (city, state, country, latitude, longitude, is_active) VALUES
('Mumbai',    'Maharashtra', 'India', 19.0760000, 72.8777000, TRUE),
('Delhi',     'Delhi',       'India', 28.7041000, 77.1025000, TRUE),
('Bangalore', 'Karnataka',   'India', 12.9716000, 77.5946000, TRUE),
('Hyderabad', 'Telangana',   'India', 17.3850000, 78.4867000, TRUE),
('Chennai',   'Tamil Nadu',  'India', 13.0827000, 80.2707000, TRUE)
ON CONFLICT (city, state) DO NOTHING;

-- =============================================================================
-- ADMIN USER (bootstrap placeholder; use backend/scripts/createAdmin.js in prod)
-- =============================================================================
INSERT INTO users (user_id, firebase_uid, phone_number, email, password_hash, role, account_status) VALUES
(1, 'FIREBASE_UID_ADMIN_PLACEHOLDER', '+919000000000', 'admin@cinebook.com', '$2a$10$1s6dfT71lNiEJdrUzU11BuALzm3COIVVopmmSlmxDRIRa8Kne0lYu', 'ADMIN', 'ACTIVE')
ON CONFLICT DO NOTHING;

INSERT INTO user_profiles (user_id, full_name, gender) VALUES
(1, 'CineBook Admin', 'PREFER_NOT_TO_SAY')
ON CONFLICT (user_id) DO NOTHING;

INSERT INTO user_preferences (user_id, preferred_city, preferred_language) VALUES
(1, 'Mumbai', 'Hindi')
ON CONFLICT (user_id) DO NOTHING;

INSERT INTO rewards (user_id, balance_points) VALUES (1, 0)
ON CONFLICT (user_id) DO NOTHING;

-- =============================================================================
-- MOVIES (5 movies)
-- =============================================================================
INSERT INTO movies
  (movie_id, movie_name, description, language, genre, duration_minutes, rating,
   poster_url, banner_url, trailer_url, release_date, movie_status, director, certificate)
VALUES
(
  1, 'Kalki 2898 AD',
  'A futuristic saga set in the mythological city of Kashi 2898 AD. The last avatar of Vishnu must rise to defeat the ultimate evil.',
  'Hindi', 'Action, Sci-Fi, Mythology', 181, 8.4,
  'https://image.tmdb.org/t/p/w500/rstcAnBeCkxNQjNp3YXrF6IP1tW.jpg',
  'https://image.tmdb.org/t/p/w500/rstcAnBeCkxNQjNp3YXrF6IP1tW.jpg',
  'https://youtube.com/watch?v=kalki_trailer',
  '2024-06-27', 'NOW_SHOWING', 'Nag Ashwin', 'UA'
),
(
  2, 'Stree 2',
  'The spirit of Stree returns to Chanderi. This time the men must confront something far more terrifying.',
  'Hindi', 'Horror, Comedy', 165, 8.9,
  'https://image.tmdb.org/t/p/w500/3ew3uTW9qlzHHafyXDWLHoXoqyX.jpg',
  'https://image.tmdb.org/t/p/w500/3ew3uTW9qlzHHafyXDWLHoXoqyX.jpg',
  'https://youtube.com/watch?v=stree2_trailer',
  '2024-08-15', 'NOW_SHOWING', 'Amar Kaushik', 'UA'
),
(
  3, 'Pushpa 2: The Rule',
  'Pushpa Raj''s red sandalwood smuggling empire faces new threats as enemies conspire to bring him down.',
  'Telugu', 'Action, Thriller', 220, 8.7,
  'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500',
  'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500',
  'https://youtube.com/watch?v=pushpa2_trailer',
  '2024-12-05', 'NOW_SHOWING', 'Sukumar', 'A'
),
(
  4, 'Singham Again',
  'ACP Bajirao Singham leads a daring mission deep into enemy territory to rescue his wife.',
  'Hindi', 'Action', 155, NULL,
  'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500',
  'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500',
  'https://youtube.com/watch?v=singham_again_trailer',
  '2024-11-01', 'NOW_SHOWING', 'Rohit Shetty', 'UA'
),
(
  5, 'Dune: Part Three',
  'Paul Atreides continues his legendary journey as the messianic figure on Arrakis.',
  'English', 'Sci-Fi, Adventure', 170, NULL,
  'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
  'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
  'https://youtube.com/watch?v=dune3_trailer',
  '2025-05-23', 'UPCOMING', 'Denis Villeneuve', 'UA'
)
ON CONFLICT (movie_id) DO NOTHING;

INSERT INTO movie_cast (movie_id, actor_name, role_name, sort_order) VALUES
(1, 'Prabhas',      'Kalki',       1),
(1, 'Amitabh Bachchan', 'Ashwatthama', 2),
(1, 'Deepika Padukone', 'SUM-80',   3),
(2, 'Shraddha Kapoor', 'Stree',    1),
(2, 'Rajkummar Rao',   'Vicky',    2),
(3, 'Allu Arjun',   'Pushpa Raj',  1),
(3, 'Rashmika Mandanna', 'Srivalli', 2),
(4, 'Ajay Devgn',   'Singham',     1),
(4, 'Deepika Padukone', 'Shakti Shetty', 2),
(5, 'Timothée Chalamet', 'Paul Atreides', 1),
(5, 'Zendaya',      'Chani',        2);

-- =============================================================================
-- THEATRES (3 in Mumbai)
-- =============================================================================
INSERT INTO theatres (theatre_id, theatre_name, address, city, state, pincode, latitude, longitude, facilities, is_active) VALUES
(
  1, 'PVR Cinemas Phoenix',
  'Phoenix Palladium Mall, Lower Parel, Mumbai',
  'Mumbai', 'Maharashtra', '400013',
  18.9933000, 72.8265000,
  '{"parking": true, "food": true, "wheelchair": true, "atm": true}'::jsonb,
  TRUE
),
(
  2, 'INOX Nariman Point',
  'Marine Lines, Nariman Point, Mumbai',
  'Mumbai', 'Maharashtra', '400020',
  18.9254000, 72.8238000,
  '{"parking": false, "food": true, "wheelchair": false, "atm": false}'::jsonb,
  TRUE
),
(
  3, 'Cinepolis Andheri',
  'Infinity Mall, New Link Road, Andheri West, Mumbai',
  'Mumbai', 'Maharashtra', '400058',
  19.1363000, 72.8362000,
  '{"parking": true, "food": true, "wheelchair": true, "atm": true}'::jsonb,
  TRUE
)
ON CONFLICT (theatre_id) DO NOTHING;

-- =============================================================================
-- SCREENS
-- =============================================================================
INSERT INTO screens (screen_id, theatre_id, screen_name, total_seats, screen_type) VALUES
(1, 1, 'Screen 1 - IMAX', 200, 'IMAX'),
(2, 1, 'Screen 2 - 3D',   150, '3D'),
(3, 1, 'Screen 3 - 2D',   120, '2D'),
(4, 2, 'Audi 1 - 4DX',    100, '4DX'),
(5, 2, 'Audi 2 - 2D',     130, '2D'),
(6, 3, 'Hall 1 - IMAX',   180, 'IMAX'),
(7, 3, 'Hall 2 - 3D',     140, '3D'),
(8, 3, 'Hall 3 - 2D',     110, '2D')
ON CONFLICT (theatre_id, screen_name) DO NOTHING;

-- =============================================================================
-- SEATS (Screens 1-5)
-- =============================================================================
INSERT INTO seats (screen_id, row_label, seat_number, seat_category, is_active) VALUES
(1,'A',1,'SILVER',TRUE),(1,'A',2,'SILVER',TRUE),(1,'A',3,'SILVER',TRUE),(1,'A',4,'SILVER',TRUE),(1,'A',5,'SILVER',TRUE),
(1,'A',6,'SILVER',TRUE),(1,'A',7,'SILVER',TRUE),(1,'A',8,'SILVER',TRUE),(1,'A',9,'SILVER',TRUE),(1,'A',10,'SILVER',TRUE),
(1,'B',1,'SILVER',TRUE),(1,'B',2,'SILVER',TRUE),(1,'B',3,'SILVER',TRUE),(1,'B',4,'SILVER',TRUE),(1,'B',5,'SILVER',TRUE),
(1,'B',6,'SILVER',TRUE),(1,'B',7,'SILVER',TRUE),(1,'B',8,'SILVER',TRUE),(1,'B',9,'SILVER',TRUE),(1,'B',10,'SILVER',TRUE),
(1,'C',1,'GOLD',TRUE),(1,'C',2,'GOLD',TRUE),(1,'C',3,'GOLD',TRUE),(1,'C',4,'GOLD',TRUE),(1,'C',5,'GOLD',TRUE),
(1,'C',6,'GOLD',TRUE),(1,'C',7,'GOLD',TRUE),(1,'C',8,'GOLD',TRUE),(1,'C',9,'GOLD',TRUE),(1,'C',10,'GOLD',TRUE),
(1,'D',1,'GOLD',TRUE),(1,'D',2,'GOLD',TRUE),(1,'D',3,'GOLD',TRUE),(1,'D',4,'GOLD',TRUE),(1,'D',5,'GOLD',TRUE),
(1,'D',6,'GOLD',TRUE),(1,'D',7,'GOLD',TRUE),(1,'D',8,'GOLD',TRUE),(1,'D',9,'GOLD',TRUE),(1,'D',10,'GOLD',TRUE),
(1,'E',1,'PLATINUM',TRUE),(1,'E',2,'PLATINUM',TRUE),(1,'E',3,'PLATINUM',TRUE),(1,'E',4,'PLATINUM',TRUE),(1,'E',5,'PLATINUM',TRUE),
(1,'E',6,'PLATINUM',TRUE),(1,'E',7,'PLATINUM',TRUE),(1,'E',8,'PLATINUM',TRUE),(1,'E',9,'PLATINUM',TRUE),(1,'E',10,'PLATINUM',TRUE),
(1,'F',1,'RECLINER',TRUE),(1,'F',2,'RECLINER',TRUE),(1,'F',3,'RECLINER',TRUE),(1,'F',4,'RECLINER',TRUE),(1,'F',5,'RECLINER',TRUE),
(1,'F',6,'RECLINER',TRUE),(1,'F',7,'RECLINER',TRUE),(1,'F',8,'RECLINER',TRUE),(1,'F',9,'RECLINER',TRUE),(1,'F',10,'RECLINER',TRUE),
(2,'A',1,'SILVER',TRUE),(2,'A',2,'SILVER',TRUE),(2,'A',3,'SILVER',TRUE),(2,'A',4,'SILVER',TRUE),(2,'A',5,'SILVER',TRUE),
(2,'A',6,'SILVER',TRUE),(2,'A',7,'SILVER',TRUE),(2,'A',8,'SILVER',TRUE),(2,'A',9,'SILVER',TRUE),(2,'A',10,'SILVER',TRUE),
(2,'B',1,'SILVER',TRUE),(2,'B',2,'SILVER',TRUE),(2,'B',3,'SILVER',TRUE),(2,'B',4,'SILVER',TRUE),(2,'B',5,'SILVER',TRUE),
(2,'B',6,'SILVER',TRUE),(2,'B',7,'SILVER',TRUE),(2,'B',8,'SILVER',TRUE),(2,'B',9,'SILVER',TRUE),(2,'B',10,'SILVER',TRUE),
(2,'C',1,'GOLD',TRUE),(2,'C',2,'GOLD',TRUE),(2,'C',3,'GOLD',TRUE),(2,'C',4,'GOLD',TRUE),(2,'C',5,'GOLD',TRUE),
(2,'C',6,'GOLD',TRUE),(2,'C',7,'GOLD',TRUE),(2,'C',8,'GOLD',TRUE),(2,'C',9,'GOLD',TRUE),(2,'C',10,'GOLD',TRUE),
(2,'D',1,'PLATINUM',TRUE),(2,'D',2,'PLATINUM',TRUE),(2,'D',3,'PLATINUM',TRUE),(2,'D',4,'PLATINUM',TRUE),(2,'D',5,'PLATINUM',TRUE),
(2,'D',6,'PLATINUM',TRUE),(2,'D',7,'PLATINUM',TRUE),(2,'D',8,'PLATINUM',TRUE),(2,'D',9,'PLATINUM',TRUE),(2,'D',10,'PLATINUM',TRUE),
(3,'A',1,'SILVER',TRUE),(3,'A',2,'SILVER',TRUE),(3,'A',3,'SILVER',TRUE),(3,'A',4,'SILVER',TRUE),(3,'A',5,'SILVER',TRUE),
(3,'A',6,'SILVER',TRUE),(3,'A',7,'SILVER',TRUE),(3,'A',8,'SILVER',TRUE),(3,'A',9,'SILVER',TRUE),(3,'A',10,'SILVER',TRUE),
(3,'B',1,'SILVER',TRUE),(3,'B',2,'SILVER',TRUE),(3,'B',3,'SILVER',TRUE),(3,'B',4,'SILVER',TRUE),(3,'B',5,'SILVER',TRUE),
(3,'B',6,'SILVER',TRUE),(3,'B',7,'SILVER',TRUE),(3,'B',8,'SILVER',TRUE),(3,'B',9,'SILVER',TRUE),(3,'B',10,'SILVER',TRUE),
(3,'C',1,'GOLD',TRUE),(3,'C',2,'GOLD',TRUE),(3,'C',3,'GOLD',TRUE),(3,'C',4,'GOLD',TRUE),(3,'C',5,'GOLD',TRUE),
(3,'C',6,'GOLD',TRUE),(3,'C',7,'GOLD',TRUE),(3,'C',8,'GOLD',TRUE),(3,'C',9,'GOLD',TRUE),(3,'C',10,'GOLD',TRUE),
(3,'D',1,'GOLD',TRUE),(3,'D',2,'GOLD',TRUE),(3,'D',3,'GOLD',TRUE),(3,'D',4,'GOLD',TRUE),(3,'D',5,'GOLD',TRUE),
(3,'D',6,'GOLD',TRUE),(3,'D',7,'GOLD',TRUE),(3,'D',8,'GOLD',TRUE),(3,'D',9,'GOLD',TRUE),(3,'D',10,'GOLD',TRUE),
(4,'A',1,'SILVER',TRUE),(4,'A',2,'SILVER',TRUE),(4,'A',3,'SILVER',TRUE),(4,'A',4,'SILVER',TRUE),(4,'A',5,'SILVER',TRUE),
(4,'A',6,'SILVER',TRUE),(4,'A',7,'SILVER',TRUE),(4,'A',8,'SILVER',TRUE),(4,'A',9,'SILVER',TRUE),(4,'A',10,'SILVER',TRUE),
(4,'B',1,'GOLD',TRUE),(4,'B',2,'GOLD',TRUE),(4,'B',3,'GOLD',TRUE),(4,'B',4,'GOLD',TRUE),(4,'B',5,'GOLD',TRUE),
(4,'B',6,'GOLD',TRUE),(4,'B',7,'GOLD',TRUE),(4,'B',8,'GOLD',TRUE),(4,'B',9,'GOLD',TRUE),(4,'B',10,'GOLD',TRUE),
(4,'C',1,'PLATINUM',TRUE),(4,'C',2,'PLATINUM',TRUE),(4,'C',3,'PLATINUM',TRUE),(4,'C',4,'PLATINUM',TRUE),(4,'C',5,'PLATINUM',TRUE),
(4,'C',6,'PLATINUM',TRUE),(4,'C',7,'PLATINUM',TRUE),(4,'C',8,'PLATINUM',TRUE),(4,'C',9,'PLATINUM',TRUE),(4,'C',10,'PLATINUM',TRUE),
(4,'D',1,'RECLINER',TRUE),(4,'D',2,'RECLINER',TRUE),(4,'D',3,'RECLINER',TRUE),(4,'D',4,'RECLINER',TRUE),(4,'D',5,'RECLINER',TRUE),
(4,'D',6,'RECLINER',TRUE),(4,'D',7,'RECLINER',TRUE),(4,'D',8,'RECLINER',TRUE),(4,'D',9,'RECLINER',TRUE),(4,'D',10,'RECLINER',TRUE),
(5,'A',1,'SILVER',TRUE),(5,'A',2,'SILVER',TRUE),(5,'A',3,'SILVER',TRUE),(5,'A',4,'SILVER',TRUE),(5,'A',5,'SILVER',TRUE),
(5,'A',6,'SILVER',TRUE),(5,'A',7,'SILVER',TRUE),(5,'A',8,'SILVER',TRUE),(5,'A',9,'SILVER',TRUE),(5,'A',10,'SILVER',TRUE),
(5,'B',1,'SILVER',TRUE),(5,'B',2,'SILVER',TRUE),(5,'B',3,'SILVER',TRUE),(5,'B',4,'SILVER',TRUE),(5,'B',5,'SILVER',TRUE),
(5,'B',6,'SILVER',TRUE),(5,'B',7,'SILVER',TRUE),(5,'B',8,'SILVER',TRUE),(5,'B',9,'SILVER',TRUE),(5,'B',10,'SILVER',TRUE),
(5,'C',1,'GOLD',TRUE),(5,'C',2,'GOLD',TRUE),(5,'C',3,'GOLD',TRUE),(5,'C',4,'GOLD',TRUE),(5,'C',5,'GOLD',TRUE),
(5,'C',6,'GOLD',TRUE),(5,'C',7,'GOLD',TRUE),(5,'C',8,'GOLD',TRUE),(5,'C',9,'GOLD',TRUE),(5,'C',10,'GOLD',TRUE),
(5,'D',1,'GOLD',TRUE),(5,'D',2,'GOLD',TRUE),(5,'D',3,'GOLD',TRUE),(5,'D',4,'GOLD',TRUE),(5,'D',5,'GOLD',TRUE),
(5,'D',6,'GOLD',TRUE),(5,'D',7,'GOLD',TRUE),(5,'D',8,'GOLD',TRUE),(5,'D',9,'GOLD',TRUE),(5,'D',10,'GOLD',TRUE)
ON CONFLICT (screen_id, row_label, seat_number) DO NOTHING;

-- =============================================================================
-- SHOWS (rolling 2 days from CURRENT_DATE so seeded shows are always upcoming)
-- =============================================================================
INSERT INTO shows (show_id, movie_id, screen_id, starts_at, ends_at, show_status, language, format) VALUES
(1, 1, 1, (CURRENT_DATE + INTERVAL '10 hours')::timestamptz, (CURRENT_DATE + INTERVAL '13 hours 1 minute')::timestamptz, 'SCHEDULED', 'Hindi', 'IMAX'),
(2, 1, 1, (CURRENT_DATE + INTERVAL '14 hours 30 minutes')::timestamptz, (CURRENT_DATE + INTERVAL '17 hours 31 minutes')::timestamptz, 'SCHEDULED', 'Hindi', 'IMAX'),
(3, 1, 1, (CURRENT_DATE + INTERVAL '1 day 10 hours')::timestamptz, (CURRENT_DATE + INTERVAL '1 day 13 hours 1 minute')::timestamptz, 'SCHEDULED', 'Hindi', 'IMAX'),
(4, 2, 2, (CURRENT_DATE + INTERVAL '11 hours')::timestamptz, (CURRENT_DATE + INTERVAL '13 hours 45 minutes')::timestamptz, 'SCHEDULED', 'Hindi', '3D'),
(5, 2, 2, (CURRENT_DATE + INTERVAL '15 hours')::timestamptz, (CURRENT_DATE + INTERVAL '17 hours 45 minutes')::timestamptz, 'SCHEDULED', 'Hindi', '3D'),
(6, 2, 2, (CURRENT_DATE + INTERVAL '1 day 11 hours')::timestamptz, (CURRENT_DATE + INTERVAL '1 day 13 hours 45 minutes')::timestamptz, 'SCHEDULED', 'Hindi', '3D'),
(7, 3, 4, (CURRENT_DATE + INTERVAL '9 hours')::timestamptz, (CURRENT_DATE + INTERVAL '12 hours 40 minutes')::timestamptz, 'SCHEDULED', 'Telugu', '4DX'),
(8, 3, 4, (CURRENT_DATE + INTERVAL '13 hours 30 minutes')::timestamptz, (CURRENT_DATE + INTERVAL '17 hours 10 minutes')::timestamptz, 'SCHEDULED', 'Hindi', '4DX'),
(9, 4, 7, (CURRENT_DATE + INTERVAL '10 hours 30 minutes')::timestamptz, (CURRENT_DATE + INTERVAL '13 hours 5 minutes')::timestamptz, 'SCHEDULED', 'Hindi', '3D'),
(10, 4, 7, (CURRENT_DATE + INTERVAL '1 day 10 hours 30 minutes')::timestamptz, (CURRENT_DATE + INTERVAL '1 day 13 hours 5 minutes')::timestamptz, 'SCHEDULED', 'Hindi', '3D')
ON CONFLICT (show_id) DO NOTHING;

-- =============================================================================
-- SHOW SEATS (auto-generated for seeded shows 1..6 from their screen seats)
-- =============================================================================
INSERT INTO show_seats (show_id, seat_id, price, seat_status)
SELECT s.show_id, st.seat_id,
  CASE st.seat_category
    WHEN 'SILVER'   THEN 150.00
    WHEN 'GOLD'     THEN 200.00
    WHEN 'PLATINUM' THEN 300.00
    WHEN 'RECLINER' THEN 450.00
    ELSE 150.00
  END,
  'AVAILABLE'
FROM shows s
JOIN seats st ON st.screen_id = s.screen_id
WHERE s.show_id IN (1, 2, 3, 4, 5, 6)
ON CONFLICT (show_id, seat_id) DO NOTHING;

-- =============================================================================
-- EVENTS (3 events)
-- =============================================================================
INSERT INTO events
  (event_id, event_name, category, description, banner_url, venue_id, venue_name, venue_address,
   event_date, entry_instructions, age_restriction, event_status)
VALUES
(
  1, 'Arijit Singh Live in Mumbai', 'CONCERT',
  'An unforgettable evening with the voice of a generation. Arijit Singh performing his greatest hits live.',
  'https://assets.cinebook.in/events/arijit_concert.jpg',
  NULL, 'MMRDA Grounds', 'BKC, Bandra Kurla Complex, Mumbai 400051',
  (CURRENT_DATE + INTERVAL '5 days 19 hours')::timestamptz,
  'Entry gates open at 6:00 PM. Carry a valid government ID. No outside food allowed.',
  '12+', 'UPCOMING'
),
(
  2, 'Mumbai Indians vs Chennai Super Kings - Friendly', 'SPORTS',
  'An exhibition cricket match between Mumbai Indians and Chennai Super Kings at Wankhede Stadium.',
  'https://assets.cinebook.in/events/mi_vs_csk.jpg',
  NULL, 'Wankhede Stadium', 'D Rd, Churchgate, Mumbai 400020',
  (CURRENT_DATE + INTERVAL '10 days 14 hours')::timestamptz,
  'Carry your e-ticket and ID. No professional cameras allowed. Stadium gates open at 12:30 PM.',
  'All ages', 'UPCOMING'
),
(
  3, 'Kapil Sharma Comedy Night', 'COMEDY',
  'An evening of laughter with India''s favourite comedian Kapil Sharma and special guests.',
  'https://assets.cinebook.in/events/kapil_comedy.jpg',
  NULL, 'NSCI Dome', 'Worli, Mumbai 400018',
  (CURRENT_DATE + INTERVAL '14 days 20 hours')::timestamptz,
  'Gates open at 7:00 PM. Strictly 18+ event. Valid ID mandatory.',
  '18+', 'UPCOMING'
)
ON CONFLICT (event_id) DO NOTHING;

INSERT INTO event_ticket_types (event_id, type_name, price, total_quantity, available_quantity) VALUES
(1, 'General Standing', 1500.00, 2000, 2000),
(1, 'Premium Seated',   3500.00, 500,  500),
(1, 'VIP Lounge',       8000.00, 100,  100),
(2, 'General Stand',    800.00,  5000, 5000),
(2, 'Members Pavilion', 2000.00, 1000, 1000),
(2, 'Corporate Box',    5000.00, 200,  200),
(3, 'Standard',         999.00,  800,  800),
(3, 'Premium',          1999.00, 200,  200);

-- =============================================================================
-- OFFERS / PROMO CODES
-- =============================================================================
INSERT INTO offers
  (promo_code, discount_type, discount_value, max_discount, min_order_value,
   valid_from, valid_until, usage_limit, times_used, is_active, description)
VALUES
(
  'CINEBOOK50', 'PERCENTAGE', 50.00, 150.00, 300.00,
  '2024-12-01 00:00:00+00', '2030-12-31 23:59:59+00',
  1000, 0, TRUE,
  'Get 50% off up to ₹150 on your booking. Min order ₹300.'
),
(
  'NEWUSER200', 'FLAT', 200.00, NULL, 500.00,
  '2024-12-01 00:00:00+00', '2030-12-31 23:59:59+00',
  NULL, 0, TRUE,
  'New user exclusive: Flat ₹200 off on first booking above ₹500.'
),
(
  'WEEKEND20', 'PERCENTAGE', 20.00, 100.00, 400.00,
  '2024-12-01 00:00:00+00', '2030-12-31 23:59:59+00',
  500, 0, TRUE,
  'Weekend special: 20% off up to ₹100. Valid on Saturday & Sunday shows.'
)
ON CONFLICT (promo_code) DO NOTHING;

-- =============================================================================
-- SYNC IDENTITY SEQUENCES AFTER EXPLICIT ID INSERTS
-- =============================================================================
SELECT setval(pg_get_serial_sequence('users', 'user_id'), COALESCE((SELECT MAX(user_id) FROM users), 1), TRUE);
SELECT setval(pg_get_serial_sequence('movies', 'movie_id'), COALESCE((SELECT MAX(movie_id) FROM movies), 1), TRUE);
SELECT setval(pg_get_serial_sequence('theatres', 'theatre_id'), COALESCE((SELECT MAX(theatre_id) FROM theatres), 1), TRUE);
SELECT setval(pg_get_serial_sequence('screens', 'screen_id'), COALESCE((SELECT MAX(screen_id) FROM screens), 1), TRUE);
SELECT setval(pg_get_serial_sequence('shows', 'show_id'), COALESCE((SELECT MAX(show_id) FROM shows), 1), TRUE);
SELECT setval(pg_get_serial_sequence('events', 'event_id'), COALESCE((SELECT MAX(event_id) FROM events), 1), TRUE);

-- =============================================================================
-- END OF SEED DATA
-- =============================================================================
