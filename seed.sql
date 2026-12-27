-- =============================================================================
-- CineBook - Seed Data
-- Database: movie_booking
-- Run AFTER schema.sql
-- =============================================================================

USE `movie_booking`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- =============================================================================
-- LOCATIONS (5 cities)
-- =============================================================================
INSERT IGNORE INTO `locations` (`city`, `state`, `country`, `latitude`, `longitude`, `is_active`) VALUES
('Mumbai',    'Maharashtra', 'India', 19.0760000, 72.8777000, 1),
('Delhi',     'Delhi',       'India', 28.7041000, 77.1025000, 1),
('Bangalore', 'Karnataka',   'India', 12.9716000, 77.5946000, 1),
('Hyderabad', 'Telangana',   'India', 17.3850000, 78.4867000, 1),
('Chennai',   'Tamil Nadu',  'India', 13.0827000, 80.2707000, 1);

-- =============================================================================
-- ADMIN USER (firebase_uid placeholder — update when Firebase is configured)
-- =============================================================================
INSERT IGNORE INTO `users` (`firebase_uid`, `phone_number`, `email`, `password_hash`, `role`, `account_status`) VALUES
('FIREBASE_UID_ADMIN_PLACEHOLDER', '+919000000000', 'admin@cinebook.com', '$2a$10$1s6dfT71lNiEJdrUzU11BuALzm3COIVVopmmSlmxDRIRa8Kne0lYu', 'ADMIN', 'ACTIVE');

INSERT IGNORE INTO `user_profiles` (`user_id`, `full_name`, `gender`) VALUES
(1, 'CineBook Admin', 'PREFER_NOT_TO_SAY');

INSERT IGNORE INTO `user_preferences` (`user_id`, `preferred_city`, `preferred_language`) VALUES
(1, 'Mumbai', 'Hindi');

INSERT IGNORE INTO `rewards` (`user_id`, `balance_points`) VALUES (1, 0);

-- =============================================================================
-- MOVIES (5 movies — mix of NOW_SHOWING and UPCOMING)
-- =============================================================================
INSERT IGNORE INTO `movies`
  (`movie_name`, `description`, `language`, `genre`, `duration_minutes`, `rating`,
   `poster_url`, `banner_url`, `trailer_url`, `release_date`, `movie_status`, `director`, `certificate`)
VALUES
(
  'Kalki 2898 AD',
  'A futuristic saga set in the mythological city of Kashi 2898 AD. The last avatar of Vishnu must rise to defeat the ultimate evil.',
  'Hindi', 'Action, Sci-Fi, Mythology', 181, 8.4,
  'https://image.tmdb.org/t/p/w500/rstcAnBeCkxNQjNp3YXrF6IP1tW.jpg',
  'https://image.tmdb.org/t/p/w500/rstcAnBeCkxNQjNp3YXrF6IP1tW.jpg',
  'https://youtube.com/watch?v=kalki_trailer',
  '2024-06-27', 'NOW_SHOWING', 'Nag Ashwin', 'UA'
),
(
  'Stree 2',
  'The spirit of Stree returns to Chanderi. This time the men must confront something far more terrifying.',
  'Hindi', 'Horror, Comedy', 165, 8.9,
  'https://image.tmdb.org/t/p/w500/3ew3uTW9qlzHHafyXDWLHoXoqyX.jpg',
  'https://image.tmdb.org/t/p/w500/3ew3uTW9qlzHHafyXDWLHoXoqyX.jpg',
  'https://youtube.com/watch?v=stree2_trailer',
  '2024-08-15', 'NOW_SHOWING', 'Amar Kaushik', 'UA'
),
(
  'Pushpa 2: The Rule',
  'Pushpa Raj''s red sandalwood smuggling empire faces new threats as enemies conspire to bring him down.',
  'Telugu', 'Action, Thriller', 220, 8.7,
  'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500',
  'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=500',
  'https://youtube.com/watch?v=pushpa2_trailer',
  '2024-12-05', 'NOW_SHOWING', 'Sukumar', 'A'
),
(
  'Singham Again',
  'ACP Bajirao Singham leads a daring mission deep into enemy territory to rescue his wife.',
  'Hindi', 'Action', 155, NULL,
  'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500',
  'https://images.unsplash.com/photo-1489599849927-2ee91cede3ba?w=500',
  'https://youtube.com/watch?v=singham_again_trailer',
  '2024-11-01', 'NOW_SHOWING', 'Rohit Shetty', 'UA'
),
(
  'Dune: Part Three',
  'Paul Atreides continues his legendary journey as the messianic figure on Arrakis.',
  'English', 'Sci-Fi, Adventure', 170, NULL,
  'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
  'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
  'https://youtube.com/watch?v=dune3_trailer',
  '2025-05-23', 'UPCOMING', 'Denis Villeneuve', 'UA'
);

-- Movie cast
INSERT IGNORE INTO `movie_cast` (`movie_id`, `actor_name`, `role_name`, `sort_order`) VALUES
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
INSERT IGNORE INTO `theatres` (`theatre_name`, `address`, `city`, `state`, `pincode`, `latitude`, `longitude`, `facilities`, `is_active`) VALUES
(
  'PVR Cinemas Phoenix',
  'Phoenix Palladium Mall, Lower Parel, Mumbai',
  'Mumbai', 'Maharashtra', '400013',
  18.9933000, 72.8265000,
  '{"parking": true, "food": true, "wheelchair": true, "atm": true}',
  1
),
(
  'INOX Nariman Point',
  'Marine Lines, Nariman Point, Mumbai',
  'Mumbai', 'Maharashtra', '400020',
  18.9254000, 72.8238000,
  '{"parking": false, "food": true, "wheelchair": false, "atm": false}',
  1
),
(
  'Cinepolis Andheri',
  'Infinity Mall, New Link Road, Andheri West, Mumbai',
  'Mumbai', 'Maharashtra', '400058',
  19.1363000, 72.8362000,
  '{"parking": true, "food": true, "wheelchair": true, "atm": true}',
  1
);

-- =============================================================================
-- SCREENS (2-3 per theatre)
-- =============================================================================
-- PVR Phoenix (theatre_id=1)
INSERT IGNORE INTO `screens` (`theatre_id`, `screen_name`, `total_seats`, `screen_type`) VALUES
(1, 'Screen 1 - IMAX',   200, 'IMAX'),
(1, 'Screen 2 - 3D',     150, '3D'),
(1, 'Screen 3 - 2D',     120, '2D');

-- INOX Nariman (theatre_id=2)
INSERT IGNORE INTO `screens` (`theatre_id`, `screen_name`, `total_seats`, `screen_type`) VALUES
(2, 'Audi 1 - 4DX',      100, '4DX'),
(2, 'Audi 2 - 2D',       130, '2D');

-- Cinepolis Andheri (theatre_id=3)
INSERT IGNORE INTO `screens` (`theatre_id`, `screen_name`, `total_seats`, `screen_type`) VALUES
(3, 'Hall 1 - IMAX',     180, 'IMAX'),
(3, 'Hall 2 - 3D',       140, '3D'),
(3, 'Hall 3 - 2D',       110, '2D');

-- =============================================================================
-- SEATS
-- Rows A-B: SILVER (10 seats each)
-- Rows C-D: GOLD   (10 seats each)
-- Row  E:   PLATINUM (10 seats)
-- Row  F:   RECLINER (10 seats)
-- Applied to screen_id 1 only for brevity; use same pattern for others.
-- For screens 2-8 we insert A-D rows (40 seats each) with categories.
-- =============================================================================

-- Helper: generate seats for screen_id 1 (IMAX - all categories)
INSERT IGNORE INTO `seats` (`screen_id`, `row_label`, `seat_number`, `seat_category`, `is_active`) VALUES
-- Row A - SILVER
(1,'A',1,'SILVER',1),(1,'A',2,'SILVER',1),(1,'A',3,'SILVER',1),(1,'A',4,'SILVER',1),(1,'A',5,'SILVER',1),
(1,'A',6,'SILVER',1),(1,'A',7,'SILVER',1),(1,'A',8,'SILVER',1),(1,'A',9,'SILVER',1),(1,'A',10,'SILVER',1),
-- Row B - SILVER
(1,'B',1,'SILVER',1),(1,'B',2,'SILVER',1),(1,'B',3,'SILVER',1),(1,'B',4,'SILVER',1),(1,'B',5,'SILVER',1),
(1,'B',6,'SILVER',1),(1,'B',7,'SILVER',1),(1,'B',8,'SILVER',1),(1,'B',9,'SILVER',1),(1,'B',10,'SILVER',1),
-- Row C - GOLD
(1,'C',1,'GOLD',1),(1,'C',2,'GOLD',1),(1,'C',3,'GOLD',1),(1,'C',4,'GOLD',1),(1,'C',5,'GOLD',1),
(1,'C',6,'GOLD',1),(1,'C',7,'GOLD',1),(1,'C',8,'GOLD',1),(1,'C',9,'GOLD',1),(1,'C',10,'GOLD',1),
-- Row D - GOLD
(1,'D',1,'GOLD',1),(1,'D',2,'GOLD',1),(1,'D',3,'GOLD',1),(1,'D',4,'GOLD',1),(1,'D',5,'GOLD',1),
(1,'D',6,'GOLD',1),(1,'D',7,'GOLD',1),(1,'D',8,'GOLD',1),(1,'D',9,'GOLD',1),(1,'D',10,'GOLD',1),
-- Row E - PLATINUM
(1,'E',1,'PLATINUM',1),(1,'E',2,'PLATINUM',1),(1,'E',3,'PLATINUM',1),(1,'E',4,'PLATINUM',1),(1,'E',5,'PLATINUM',1),
(1,'E',6,'PLATINUM',1),(1,'E',7,'PLATINUM',1),(1,'E',8,'PLATINUM',1),(1,'E',9,'PLATINUM',1),(1,'E',10,'PLATINUM',1),
-- Row F - RECLINER
(1,'F',1,'RECLINER',1),(1,'F',2,'RECLINER',1),(1,'F',3,'RECLINER',1),(1,'F',4,'RECLINER',1),(1,'F',5,'RECLINER',1),
(1,'F',6,'RECLINER',1),(1,'F',7,'RECLINER',1),(1,'F',8,'RECLINER',1),(1,'F',9,'RECLINER',1),(1,'F',10,'RECLINER',1);

-- Screen 2 (3D) — A-D rows
INSERT IGNORE INTO `seats` (`screen_id`, `row_label`, `seat_number`, `seat_category`, `is_active`) VALUES
(2,'A',1,'SILVER',1),(2,'A',2,'SILVER',1),(2,'A',3,'SILVER',1),(2,'A',4,'SILVER',1),(2,'A',5,'SILVER',1),
(2,'A',6,'SILVER',1),(2,'A',7,'SILVER',1),(2,'A',8,'SILVER',1),(2,'A',9,'SILVER',1),(2,'A',10,'SILVER',1),
(2,'B',1,'SILVER',1),(2,'B',2,'SILVER',1),(2,'B',3,'SILVER',1),(2,'B',4,'SILVER',1),(2,'B',5,'SILVER',1),
(2,'B',6,'SILVER',1),(2,'B',7,'SILVER',1),(2,'B',8,'SILVER',1),(2,'B',9,'SILVER',1),(2,'B',10,'SILVER',1),
(2,'C',1,'GOLD',1),(2,'C',2,'GOLD',1),(2,'C',3,'GOLD',1),(2,'C',4,'GOLD',1),(2,'C',5,'GOLD',1),
(2,'C',6,'GOLD',1),(2,'C',7,'GOLD',1),(2,'C',8,'GOLD',1),(2,'C',9,'GOLD',1),(2,'C',10,'GOLD',1),
(2,'D',1,'PLATINUM',1),(2,'D',2,'PLATINUM',1),(2,'D',3,'PLATINUM',1),(2,'D',4,'PLATINUM',1),(2,'D',5,'PLATINUM',1),
(2,'D',6,'PLATINUM',1),(2,'D',7,'PLATINUM',1),(2,'D',8,'PLATINUM',1),(2,'D',9,'PLATINUM',1),(2,'D',10,'PLATINUM',1);

-- Screen 3 (2D) — A-D rows
INSERT IGNORE INTO `seats` (`screen_id`, `row_label`, `seat_number`, `seat_category`, `is_active`) VALUES
(3,'A',1,'SILVER',1),(3,'A',2,'SILVER',1),(3,'A',3,'SILVER',1),(3,'A',4,'SILVER',1),(3,'A',5,'SILVER',1),
(3,'A',6,'SILVER',1),(3,'A',7,'SILVER',1),(3,'A',8,'SILVER',1),(3,'A',9,'SILVER',1),(3,'A',10,'SILVER',1),
(3,'B',1,'SILVER',1),(3,'B',2,'SILVER',1),(3,'B',3,'SILVER',1),(3,'B',4,'SILVER',1),(3,'B',5,'SILVER',1),
(3,'B',6,'SILVER',1),(3,'B',7,'SILVER',1),(3,'B',8,'SILVER',1),(3,'B',9,'SILVER',1),(3,'B',10,'SILVER',1),
(3,'C',1,'GOLD',1),(3,'C',2,'GOLD',1),(3,'C',3,'GOLD',1),(3,'C',4,'GOLD',1),(3,'C',5,'GOLD',1),
(3,'C',6,'GOLD',1),(3,'C',7,'GOLD',1),(3,'C',8,'GOLD',1),(3,'C',9,'GOLD',1),(3,'C',10,'GOLD',1),
(3,'D',1,'GOLD',1),(3,'D',2,'GOLD',1),(3,'D',3,'GOLD',1),(3,'D',4,'GOLD',1),(3,'D',5,'GOLD',1),
(3,'D',6,'GOLD',1),(3,'D',7,'GOLD',1),(3,'D',8,'GOLD',1),(3,'D',9,'GOLD',1),(3,'D',10,'GOLD',1);

-- Screen 4 (4DX) — A-D rows
INSERT IGNORE INTO `seats` (`screen_id`, `row_label`, `seat_number`, `seat_category`, `is_active`) VALUES
(4,'A',1,'SILVER',1),(4,'A',2,'SILVER',1),(4,'A',3,'SILVER',1),(4,'A',4,'SILVER',1),(4,'A',5,'SILVER',1),
(4,'A',6,'SILVER',1),(4,'A',7,'SILVER',1),(4,'A',8,'SILVER',1),(4,'A',9,'SILVER',1),(4,'A',10,'SILVER',1),
(4,'B',1,'GOLD',1),(4,'B',2,'GOLD',1),(4,'B',3,'GOLD',1),(4,'B',4,'GOLD',1),(4,'B',5,'GOLD',1),
(4,'B',6,'GOLD',1),(4,'B',7,'GOLD',1),(4,'B',8,'GOLD',1),(4,'B',9,'GOLD',1),(4,'B',10,'GOLD',1),
(4,'C',1,'PLATINUM',1),(4,'C',2,'PLATINUM',1),(4,'C',3,'PLATINUM',1),(4,'C',4,'PLATINUM',1),(4,'C',5,'PLATINUM',1),
(4,'C',6,'PLATINUM',1),(4,'C',7,'PLATINUM',1),(4,'C',8,'PLATINUM',1),(4,'C',9,'PLATINUM',1),(4,'C',10,'PLATINUM',1),
(4,'D',1,'RECLINER',1),(4,'D',2,'RECLINER',1),(4,'D',3,'RECLINER',1),(4,'D',4,'RECLINER',1),(4,'D',5,'RECLINER',1),
(4,'D',6,'RECLINER',1),(4,'D',7,'RECLINER',1),(4,'D',8,'RECLINER',1),(4,'D',9,'RECLINER',1),(4,'D',10,'RECLINER',1);

-- Screen 5 (2D INOX) — A-D rows
INSERT IGNORE INTO `seats` (`screen_id`, `row_label`, `seat_number`, `seat_category`, `is_active`) VALUES
(5,'A',1,'SILVER',1),(5,'A',2,'SILVER',1),(5,'A',3,'SILVER',1),(5,'A',4,'SILVER',1),(5,'A',5,'SILVER',1),
(5,'A',6,'SILVER',1),(5,'A',7,'SILVER',1),(5,'A',8,'SILVER',1),(5,'A',9,'SILVER',1),(5,'A',10,'SILVER',1),
(5,'B',1,'SILVER',1),(5,'B',2,'SILVER',1),(5,'B',3,'SILVER',1),(5,'B',4,'SILVER',1),(5,'B',5,'SILVER',1),
(5,'B',6,'SILVER',1),(5,'B',7,'SILVER',1),(5,'B',8,'SILVER',1),(5,'B',9,'SILVER',1),(5,'B',10,'SILVER',1),
(5,'C',1,'GOLD',1),(5,'C',2,'GOLD',1),(5,'C',3,'GOLD',1),(5,'C',4,'GOLD',1),(5,'C',5,'GOLD',1),
(5,'C',6,'GOLD',1),(5,'C',7,'GOLD',1),(5,'C',8,'GOLD',1),(5,'C',9,'GOLD',1),(5,'C',10,'GOLD',1),
(5,'D',1,'GOLD',1),(5,'D',2,'GOLD',1),(5,'D',3,'GOLD',1),(5,'D',4,'GOLD',1),(5,'D',5,'GOLD',1),
(5,'D',6,'GOLD',1),(5,'D',7,'GOLD',1),(5,'D',8,'GOLD',1),(5,'D',9,'GOLD',1),(5,'D',10,'GOLD',1);

-- =============================================================================
-- SHOWS (movies 1-4 across screens, next 7 days from 2024-12-10)
-- show_id 1-9 for quick reference
-- =============================================================================
INSERT IGNORE INTO `shows` (`movie_id`, `screen_id`, `starts_at`, `ends_at`, `show_status`, `language`, `format`) VALUES
-- Kalki 2898 AD at PVR Screen 1 (IMAX)
(1, 1, '2024-12-10 10:00:00', '2024-12-10 13:01:00', 'SCHEDULED', 'Hindi', 'IMAX'),
(1, 1, '2024-12-10 14:30:00', '2024-12-10 17:31:00', 'SCHEDULED', 'Hindi', 'IMAX'),
(1, 1, '2024-12-11 10:00:00', '2024-12-11 13:01:00', 'SCHEDULED', 'Hindi', 'IMAX'),
-- Stree 2 at PVR Screen 2 (3D)
(2, 2, '2024-12-10 11:00:00', '2024-12-10 13:45:00', 'SCHEDULED', 'Hindi', '3D'),
(2, 2, '2024-12-10 15:00:00', '2024-12-10 17:45:00', 'SCHEDULED', 'Hindi', '3D'),
(2, 2, '2024-12-11 11:00:00', '2024-12-11 13:45:00', 'SCHEDULED', 'Hindi', '3D'),
-- Pushpa 2 at INOX 4DX (screen 4)
(3, 4, '2024-12-10 09:00:00', '2024-12-10 12:40:00', 'SCHEDULED', 'Telugu', '4DX'),
(3, 4, '2024-12-10 13:30:00', '2024-12-10 17:10:00', 'SCHEDULED', 'Hindi',  '4DX'),
-- Singham at Cinepolis Hall 2 (screen 7)
(4, 7, '2024-12-10 10:30:00', '2024-12-10 13:05:00', 'SCHEDULED', 'Hindi', '3D'),
(4, 7, '2024-12-11 10:30:00', '2024-12-11 13:05:00', 'SCHEDULED', 'Hindi', '3D');

-- =============================================================================
-- SHOW SEATS (prices: SILVER=150, GOLD=200, PLATINUM=300, RECLINER=450)
-- For show_id=1 (Kalki IMAX, screen 1 — 60 seats: rows A-F)
-- =============================================================================

-- Show 1 - Kalki IMAX (60 seats on screen 1, seat_ids 1-60)
INSERT IGNORE INTO `show_seats` (`show_id`, `seat_id`, `price`, `seat_status`) VALUES
-- A row (SILVER) seat_ids 1-10
(1,1,150.00,'AVAILABLE'),(1,2,150.00,'AVAILABLE'),(1,3,150.00,'AVAILABLE'),(1,4,150.00,'AVAILABLE'),(1,5,150.00,'AVAILABLE'),
(1,6,150.00,'AVAILABLE'),(1,7,150.00,'AVAILABLE'),(1,8,150.00,'AVAILABLE'),(1,9,150.00,'AVAILABLE'),(1,10,150.00,'AVAILABLE'),
-- B row (SILVER) seat_ids 11-20
(1,11,150.00,'AVAILABLE'),(1,12,150.00,'AVAILABLE'),(1,13,150.00,'AVAILABLE'),(1,14,150.00,'AVAILABLE'),(1,15,150.00,'AVAILABLE'),
(1,16,150.00,'AVAILABLE'),(1,17,150.00,'AVAILABLE'),(1,18,150.00,'AVAILABLE'),(1,19,150.00,'AVAILABLE'),(1,20,150.00,'AVAILABLE'),
-- C row (GOLD) seat_ids 21-30
(1,21,200.00,'AVAILABLE'),(1,22,200.00,'AVAILABLE'),(1,23,200.00,'AVAILABLE'),(1,24,200.00,'AVAILABLE'),(1,25,200.00,'AVAILABLE'),
(1,26,200.00,'AVAILABLE'),(1,27,200.00,'AVAILABLE'),(1,28,200.00,'AVAILABLE'),(1,29,200.00,'AVAILABLE'),(1,30,200.00,'AVAILABLE'),
-- D row (GOLD) seat_ids 31-40
(1,31,200.00,'AVAILABLE'),(1,32,200.00,'AVAILABLE'),(1,33,200.00,'AVAILABLE'),(1,34,200.00,'AVAILABLE'),(1,35,200.00,'AVAILABLE'),
(1,36,200.00,'AVAILABLE'),(1,37,200.00,'AVAILABLE'),(1,38,200.00,'AVAILABLE'),(1,39,200.00,'AVAILABLE'),(1,40,200.00,'AVAILABLE'),
-- E row (PLATINUM) seat_ids 41-50
(1,41,300.00,'AVAILABLE'),(1,42,300.00,'AVAILABLE'),(1,43,300.00,'AVAILABLE'),(1,44,300.00,'AVAILABLE'),(1,45,300.00,'AVAILABLE'),
(1,46,300.00,'AVAILABLE'),(1,47,300.00,'AVAILABLE'),(1,48,300.00,'AVAILABLE'),(1,49,300.00,'AVAILABLE'),(1,50,300.00,'AVAILABLE'),
-- F row (RECLINER) seat_ids 51-60
(1,51,450.00,'AVAILABLE'),(1,52,450.00,'AVAILABLE'),(1,53,450.00,'AVAILABLE'),(1,54,450.00,'AVAILABLE'),(1,55,450.00,'AVAILABLE'),
(1,56,450.00,'AVAILABLE'),(1,57,450.00,'AVAILABLE'),(1,58,450.00,'AVAILABLE'),(1,59,450.00,'AVAILABLE'),(1,60,450.00,'AVAILABLE');

-- Show 4 - Stree 2 (3D screen 2 — seat_ids 61-100 for rows A-D)
INSERT IGNORE INTO `show_seats` (`show_id`, `seat_id`, `price`, `seat_status`) VALUES
(4,61,150.00,'AVAILABLE'),(4,62,150.00,'AVAILABLE'),(4,63,150.00,'AVAILABLE'),(4,64,150.00,'AVAILABLE'),(4,65,150.00,'AVAILABLE'),
(4,66,150.00,'AVAILABLE'),(4,67,150.00,'AVAILABLE'),(4,68,150.00,'AVAILABLE'),(4,69,150.00,'AVAILABLE'),(4,70,150.00,'AVAILABLE'),
(4,71,150.00,'AVAILABLE'),(4,72,150.00,'AVAILABLE'),(4,73,150.00,'AVAILABLE'),(4,74,150.00,'AVAILABLE'),(4,75,150.00,'AVAILABLE'),
(4,76,150.00,'AVAILABLE'),(4,77,150.00,'AVAILABLE'),(4,78,150.00,'AVAILABLE'),(4,79,150.00,'AVAILABLE'),(4,80,150.00,'AVAILABLE'),
(4,81,200.00,'AVAILABLE'),(4,82,200.00,'AVAILABLE'),(4,83,200.00,'AVAILABLE'),(4,84,200.00,'AVAILABLE'),(4,85,200.00,'AVAILABLE'),
(4,86,200.00,'AVAILABLE'),(4,87,200.00,'AVAILABLE'),(4,88,200.00,'AVAILABLE'),(4,89,200.00,'AVAILABLE'),(4,90,200.00,'AVAILABLE'),
(4,91,300.00,'AVAILABLE'),(4,92,300.00,'AVAILABLE'),(4,93,300.00,'AVAILABLE'),(4,94,300.00,'AVAILABLE'),(4,95,300.00,'AVAILABLE'),
(4,96,300.00,'AVAILABLE'),(4,97,300.00,'AVAILABLE'),(4,98,300.00,'AVAILABLE'),(4,99,300.00,'AVAILABLE'),(4,100,300.00,'AVAILABLE');

-- =============================================================================
-- EVENTS (3 events)
-- =============================================================================
INSERT IGNORE INTO `events`
  (`event_name`, `category`, `description`, `banner_url`, `venue_id`, `venue_name`, `venue_address`,
   `event_date`, `entry_instructions`, `age_restriction`, `event_status`)
VALUES
(
  'Arijit Singh Live in Mumbai',
  'CONCERT',
  'An unforgettable evening with the voice of a generation. Arijit Singh performing his greatest hits live.',
  'https://assets.cinebook.in/events/arijit_concert.jpg',
  NULL, 'MMRDA Grounds', 'BKC, Bandra Kurla Complex, Mumbai 400051',
  '2024-12-20 19:00:00',
  'Entry gates open at 6:00 PM. Carry a valid government ID. No outside food allowed.',
  '12+', 'UPCOMING'
),
(
  'Mumbai Indians vs Chennai Super Kings - Friendly',
  'SPORTS',
  'An exhibition cricket match between Mumbai Indians and Chennai Super Kings at Wankhede Stadium.',
  'https://assets.cinebook.in/events/mi_vs_csk.jpg',
  NULL, 'Wankhede Stadium', 'D Rd, Churchgate, Mumbai 400020',
  '2024-12-25 14:00:00',
  'Carry your e-ticket and ID. No professional cameras allowed. Stadium gates open at 12:30 PM.',
  'All ages', 'UPCOMING'
),
(
  'Kapil Sharma Comedy Night',
  'COMEDY',
  'An evening of laughter with India''s favourite comedian Kapil Sharma and special guests.',
  'https://assets.cinebook.in/events/kapil_comedy.jpg',
  NULL, 'NSCI Dome', 'Worli, Mumbai 400018',
  '2024-12-28 20:00:00',
  'Gates open at 7:00 PM. Strictly 18+ event. Valid ID mandatory.',
  '18+', 'UPCOMING'
);

-- Event Ticket Types
INSERT IGNORE INTO `event_ticket_types` (`event_id`, `type_name`, `price`, `total_quantity`, `available_quantity`) VALUES
-- Arijit Concert (event_id=1)
(1, 'General Standing', 1500.00, 2000, 2000),
(1, 'Premium Seated',   3500.00, 500,  500),
(1, 'VIP Lounge',       8000.00, 100,  100),
-- MI vs CSK (event_id=2)
(2, 'General Stand',    800.00,  5000, 5000),
(2, 'Members Pavilion', 2000.00, 1000, 1000),
(2, 'Corporate Box',    5000.00, 200,  200),
-- Kapil Sharma (event_id=3)
(3, 'Standard',         999.00,  800,  800),
(3, 'Premium',          1999.00, 200,  200);

-- =============================================================================
-- OFFERS / PROMO CODES (3)
-- =============================================================================
INSERT IGNORE INTO `offers`
  (`promo_code`, `discount_type`, `discount_value`, `max_discount`, `min_order_value`,
   `valid_from`, `valid_until`, `usage_limit`, `times_used`, `is_active`, `description`)
VALUES
(
  'CINEBOOK50',
  'PERCENTAGE', 50.00, 150.00, 300.00,
  '2024-12-01 00:00:00', '2030-12-31 23:59:59',
  1000, 0, 1,
  'Get 50% off up to ₹150 on your booking. Min order ₹300.'
),
(
  'NEWUSER200',
  'FLAT', 200.00, NULL, 500.00,
  '2024-12-01 00:00:00', '2030-12-31 23:59:59',
  NULL, 0, 1,
  'New user exclusive: Flat ₹200 off on first booking above ₹500.'
),
(
  'WEEKEND20',
  'PERCENTAGE', 20.00, 100.00, 400.00,
  '2024-12-01 00:00:00', '2030-12-31 23:59:59',
  500, 0, 1,
  'Weekend special: 20% off up to ₹100. Valid on Saturday & Sunday shows.'
);

SET FOREIGN_KEY_CHECKS = 1;

-- =============================================================================
-- END OF SEED DATA
-- =============================================================================
