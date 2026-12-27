-- =============================================================================
-- CineBook - Movie Ticket Booking System
-- MySQL 8.x Production Schema
-- Database: movie_booking
-- Engine: InnoDB | Charset: utf8mb4 | Collation: utf8mb4_unicode_ci
-- =============================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------------------------------
-- Create & select database
-- -----------------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS `movie_booking`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `movie_booking`;

-- =============================================================================
-- DOMAIN: AUTH & USER
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: users
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `users` (
  `user_id`        BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `firebase_uid`   VARCHAR(128)    DEFAULT NULL,
  `phone_number`   VARCHAR(20)     DEFAULT NULL,
  `email`          VARCHAR(255)    DEFAULT NULL,
  `password_hash`  VARCHAR(255)    DEFAULT NULL,
  `role`           ENUM('USER','ADMIN') NOT NULL DEFAULT 'USER',
  `account_status` ENUM('ACTIVE','SUSPENDED','DELETION_PENDING')
                   NOT NULL DEFAULT 'ACTIVE',
  `created_at`     TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`     TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `uq_users_firebase_uid`  (`firebase_uid`),
  UNIQUE KEY `uq_users_phone_number`  (`phone_number`),
  UNIQUE KEY `uq_users_email`         (`email`),
  INDEX `idx_users_role`              (`role`),
  INDEX `idx_users_account_status`    (`account_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: user_profiles
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user_profiles` (
  `profile_id`        BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`           BIGINT UNSIGNED NOT NULL,
  `full_name`         VARCHAR(150)    DEFAULT NULL,
  `profile_image_url` VARCHAR(1000)   DEFAULT NULL,
  `date_of_birth`     DATE            DEFAULT NULL,
  `gender`            ENUM('MALE','FEMALE','OTHER','PREFER_NOT_TO_SAY') DEFAULT NULL,
  `created_at`        TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`        TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `uq_user_profiles_user_id` (`user_id`),
  CONSTRAINT `fk_user_profiles_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: user_sessions
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user_sessions` (
  `session_id`   BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`      BIGINT UNSIGNED NOT NULL,
  `device_token` VARCHAR(500)    DEFAULT NULL COMMENT 'FCM push token',
  `device_type`  ENUM('ANDROID','IOS','WEB') DEFAULT NULL,
  `device_name`  VARCHAR(200)    DEFAULT NULL,
  `app_version`  VARCHAR(20)     DEFAULT NULL,
  `ip_address`   VARCHAR(45)     DEFAULT NULL,
  `is_active`    TINYINT(1)      NOT NULL DEFAULT 1,
  `last_seen_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `created_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`session_id`),
  INDEX `idx_user_sessions_user_id`      (`user_id`),
  INDEX `idx_user_sessions_device_token` (`device_token`(255)),
  CONSTRAINT `fk_user_sessions_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: user_preferences
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `user_preferences` (
  `pref_id`            BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`            BIGINT UNSIGNED NOT NULL,
  `preferred_city`     VARCHAR(100)    DEFAULT NULL,
  `preferred_language` VARCHAR(50)     DEFAULT NULL,
  `notify_booking`     TINYINT(1)      NOT NULL DEFAULT 1,
  `notify_offers`      TINYINT(1)      NOT NULL DEFAULT 1,
  `notify_reminders`   TINYINT(1)      NOT NULL DEFAULT 1,
  `created_at`         TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`         TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`pref_id`),
  UNIQUE KEY `uq_user_preferences_user_id` (`user_id`),
  CONSTRAINT `fk_user_preferences_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: LOCATION & VENUE
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: locations (cities)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `locations` (
  `location_id`  BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `city`         VARCHAR(100)    NOT NULL,
  `state`        VARCHAR(100)    DEFAULT NULL,
  `country`      VARCHAR(100)    NOT NULL DEFAULT 'India',
  `latitude`     DECIMAL(10,7)   DEFAULT NULL,
  `longitude`    DECIMAL(10,7)   DEFAULT NULL,
  `is_active`    TINYINT(1)      NOT NULL DEFAULT 1,
  `created_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`location_id`),
  UNIQUE KEY `uq_locations_city_state` (`city`, `state`),
  INDEX `idx_locations_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: theatres
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `theatres` (
  `theatre_id`   BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `theatre_name` VARCHAR(200)    NOT NULL,
  `address`      TEXT            NOT NULL,
  `city`         VARCHAR(100)    NOT NULL,
  `state`        VARCHAR(100)    DEFAULT NULL,
  `pincode`      VARCHAR(10)     DEFAULT NULL,
  `latitude`     DECIMAL(10,7)   DEFAULT NULL,
  `longitude`    DECIMAL(10,7)   DEFAULT NULL,
  `facilities`   JSON            DEFAULT NULL COMMENT 'e.g. {"parking":true,"food":true,"wheelchair":false}',
  `is_active`    TINYINT(1)      NOT NULL DEFAULT 1,
  `created_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`theatre_id`),
  INDEX `idx_theatres_city`      (`city`),
  INDEX `idx_theatres_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: screens
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `screens` (
  `screen_id`   BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `theatre_id`  BIGINT UNSIGNED NOT NULL,
  `screen_name` VARCHAR(100)    NOT NULL,
  `total_seats` SMALLINT UNSIGNED DEFAULT NULL,
  `screen_type` VARCHAR(50)     DEFAULT NULL COMMENT '2D, 3D, IMAX, 4DX',
  `created_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`screen_id`),
  UNIQUE KEY `uq_screens_theatre_name` (`theatre_id`, `screen_name`),
  INDEX `idx_screens_theatre_id` (`theatre_id`),
  CONSTRAINT `fk_screens_theatre_id`
    FOREIGN KEY (`theatre_id`) REFERENCES `theatres` (`theatre_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: seats
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `seats` (
  `seat_id`       BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `screen_id`     BIGINT UNSIGNED NOT NULL,
  `row_label`     VARCHAR(10)     NOT NULL,
  `seat_number`   SMALLINT UNSIGNED NOT NULL,
  `seat_category` ENUM('SILVER','GOLD','PLATINUM','RECLINER') NOT NULL,
  `is_active`     TINYINT(1)      NOT NULL DEFAULT 1,
  `created_at`    TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`seat_id`),
  UNIQUE KEY `uq_seats_screen_row_number` (`screen_id`, `row_label`, `seat_number`),
  INDEX `idx_seats_screen_id`     (`screen_id`),
  INDEX `idx_seats_seat_category` (`seat_category`),
  CONSTRAINT `fk_seats_screen_id`
    FOREIGN KEY (`screen_id`) REFERENCES `screens` (`screen_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: MOVIES
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: movies
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `movies` (
  `movie_id`         BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `movie_name`       VARCHAR(200)     NOT NULL,
  `description`      TEXT             DEFAULT NULL,
  `language`         VARCHAR(80)      DEFAULT NULL,
  `genre`            VARCHAR(120)     DEFAULT NULL,
  `duration_minutes` SMALLINT UNSIGNED DEFAULT NULL,
  `rating`           DECIMAL(3,1)     DEFAULT NULL,
  `poster_url`       VARCHAR(1000)    DEFAULT NULL,
  `banner_url`       VARCHAR(1000)    DEFAULT NULL,
  `trailer_url`      VARCHAR(1000)    DEFAULT NULL,
  `release_date`     DATE             DEFAULT NULL,
  `movie_status`     ENUM('UPCOMING','NOW_SHOWING','INACTIVE')
                     NOT NULL DEFAULT 'UPCOMING',
  `director`         VARCHAR(200)     DEFAULT NULL,
  `certificate`      VARCHAR(10)      DEFAULT NULL COMMENT 'U, A, UA',
  `created_at`       TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`       TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`movie_id`),
  INDEX `idx_movies_movie_status`  (`movie_status`),
  INDEX `idx_movies_release_date`  (`release_date`),
  INDEX `idx_movies_movie_name`    (`movie_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: movie_cast
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `movie_cast` (
  `cast_id`    BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `movie_id`   BIGINT UNSIGNED NOT NULL,
  `actor_name` VARCHAR(200)    NOT NULL,
  `role_name`  VARCHAR(200)    DEFAULT NULL,
  `photo_url`  VARCHAR(1000)   DEFAULT NULL,
  `sort_order` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`cast_id`),
  INDEX `idx_movie_cast_movie_id` (`movie_id`),
  CONSTRAINT `fk_movie_cast_movie_id`
    FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: SHOWS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: shows
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `shows` (
  `show_id`     BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `movie_id`    BIGINT UNSIGNED NOT NULL,
  `screen_id`   BIGINT UNSIGNED NOT NULL,
  `starts_at`   DATETIME        NOT NULL,
  `ends_at`     DATETIME        DEFAULT NULL,
  `show_status` ENUM('SCHEDULED','CANCELLED','COMPLETED')
                NOT NULL DEFAULT 'SCHEDULED',
  `language`    VARCHAR(80)     DEFAULT NULL,
  `format`      VARCHAR(20)     DEFAULT NULL COMMENT '2D, 3D, IMAX',
  `created_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`show_id`),
  INDEX `idx_shows_movie_id`   (`movie_id`),
  INDEX `idx_shows_screen_id`  (`screen_id`),
  INDEX `idx_shows_starts_at`  (`starts_at`),
  INDEX `idx_shows_show_status`(`show_status`),
  CONSTRAINT `fk_shows_movie_id`
    FOREIGN KEY (`movie_id`) REFERENCES `movies` (`movie_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_shows_screen_id`
    FOREIGN KEY (`screen_id`) REFERENCES `screens` (`screen_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: show_seats
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `show_seats` (
  `show_seat_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `show_id`      BIGINT UNSIGNED NOT NULL,
  `seat_id`      BIGINT UNSIGNED NOT NULL,
  `price`        DECIMAL(10,2)   NOT NULL,
  `seat_status`  ENUM('AVAILABLE','HELD','BOOKED','UNAVAILABLE')
                 NOT NULL DEFAULT 'AVAILABLE',
  `created_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`show_seat_id`),
  UNIQUE KEY `uq_show_seats_show_seat` (`show_id`, `seat_id`),
  INDEX `idx_show_seats_show_id`     (`show_id`),
  INDEX `idx_show_seats_seat_id`     (`seat_id`),
  INDEX `idx_show_seats_seat_status` (`seat_status`),
  CONSTRAINT `fk_show_seats_show_id`
    FOREIGN KEY (`show_id`) REFERENCES `shows` (`show_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_show_seats_seat_id`
    FOREIGN KEY (`seat_id`) REFERENCES `seats` (`seat_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: seat_holds
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `seat_holds` (
  `hold_id`           BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`           BIGINT UNSIGNED NOT NULL,
  `show_seat_id`      BIGINT UNSIGNED NOT NULL,
  `booking_reference` VARCHAR(40)     DEFAULT NULL,
  `expires_at`        DATETIME        NOT NULL,
  `created_at`        TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`        TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`hold_id`),
  INDEX `idx_seat_holds_user_id`           (`user_id`),
  INDEX `idx_seat_holds_show_seat_id`      (`show_seat_id`),
  INDEX `idx_seat_holds_expires_at`        (`expires_at`),
  INDEX `idx_seat_holds_booking_reference` (`booking_reference`),
  CONSTRAINT `fk_seat_holds_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_seat_holds_show_seat_id`
    FOREIGN KEY (`show_seat_id`) REFERENCES `show_seats` (`show_seat_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: EVENTS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: events
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `events` (
  `event_id`           BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `event_name`         VARCHAR(200)    NOT NULL,
  `category`           ENUM('CONCERT','SPORTS','COMEDY','THEATRE','FESTIVAL','WORKSHOP','OTHER')
                       DEFAULT NULL,
  `description`        TEXT            DEFAULT NULL,
  `banner_url`         VARCHAR(1000)   DEFAULT NULL,
  `venue_id`           BIGINT UNSIGNED DEFAULT NULL COMMENT 'FK to theatres if held in a registered venue',
  `venue_name`         VARCHAR(200)    DEFAULT NULL,
  `venue_address`      TEXT            DEFAULT NULL,
  `event_date`         DATETIME        NOT NULL,
  `entry_instructions` TEXT            DEFAULT NULL,
  `age_restriction`    VARCHAR(100)    DEFAULT NULL,
  `event_status`       ENUM('UPCOMING','ACTIVE','CANCELLED','COMPLETED')
                       NOT NULL DEFAULT 'UPCOMING',
  `created_at`         TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`         TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`event_id`),
  INDEX `idx_events_category`     (`category`),
  INDEX `idx_events_event_status` (`event_status`),
  INDEX `idx_events_event_date`   (`event_date`),
  INDEX `idx_events_venue_id`     (`venue_id`),
  CONSTRAINT `fk_events_venue_id`
    FOREIGN KEY (`venue_id`) REFERENCES `theatres` (`theatre_id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: event_ticket_types
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `event_ticket_types` (
  `ticket_type_id`     BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `event_id`           BIGINT UNSIGNED  NOT NULL,
  `type_name`          VARCHAR(100)     NOT NULL,
  `price`              DECIMAL(10,2)    NOT NULL,
  `total_quantity`     INT UNSIGNED     NOT NULL,
  `available_quantity` INT UNSIGNED     NOT NULL,
  `created_at`         TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`         TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ticket_type_id`),
  INDEX `idx_event_ticket_types_event_id` (`event_id`),
  CONSTRAINT `fk_event_ticket_types_event_id`
    FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: BOOKINGS & PAYMENTS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: bookings
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `bookings` (
  `booking_id`          BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `booking_reference`   VARCHAR(40)     NOT NULL,
  `user_id`             BIGINT UNSIGNED NOT NULL,
  `show_id`             BIGINT UNSIGNED DEFAULT NULL,
  `event_id`            BIGINT UNSIGNED DEFAULT NULL,
  `total_tickets`       SMALLINT UNSIGNED NOT NULL,
  `subtotal`            DECIMAL(10,2)   NOT NULL,
  `fees`                DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  `taxes`               DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  `discount`            DECIMAL(10,2)   NOT NULL DEFAULT 0.00,
  `total_amount`        DECIMAL(10,2)   NOT NULL,
  `offer_code`          VARCHAR(50)     DEFAULT NULL,
  `booking_status`      ENUM('INITIATED','SEATS_HELD','PAYMENT_PENDING','CONFIRMED','PAYMENT_FAILED','EXPIRED','CANCELLED')
                        NOT NULL DEFAULT 'INITIATED',
  `qr_data`             TEXT            DEFAULT NULL,
  `cancelled_at`        DATETIME        DEFAULT NULL,
  `cancellation_reason` VARCHAR(500)    DEFAULT NULL,
  `created_at`          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `uq_bookings_booking_reference` (`booking_reference`),
  INDEX `idx_bookings_user_id`        (`user_id`),
  INDEX `idx_bookings_show_id`        (`show_id`),
  INDEX `idx_bookings_event_id`       (`event_id`),
  INDEX `idx_bookings_booking_status` (`booking_status`),
  INDEX `idx_bookings_created_at`     (`created_at`),
  CONSTRAINT `fk_bookings_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_bookings_show_id`
    FOREIGN KEY (`show_id`) REFERENCES `shows` (`show_id`)
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_bookings_event_id`
    FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: booking_items
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `booking_items` (
  `item_id`              BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `booking_id`           BIGINT UNSIGNED NOT NULL,
  `show_seat_id`         BIGINT UNSIGNED DEFAULT NULL,
  `event_ticket_type_id` BIGINT UNSIGNED DEFAULT NULL,
  `quantity`             SMALLINT UNSIGNED NOT NULL DEFAULT 1,
  `unit_price`           DECIMAL(10,2)   NOT NULL,
  `created_at`           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`           TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`item_id`),
  INDEX `idx_booking_items_booking_id`           (`booking_id`),
  INDEX `idx_booking_items_show_seat_id`         (`show_seat_id`),
  INDEX `idx_booking_items_event_ticket_type_id` (`event_ticket_type_id`),
  CONSTRAINT `fk_booking_items_booking_id`
    FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_booking_items_show_seat_id`
    FOREIGN KEY (`show_seat_id`) REFERENCES `show_seats` (`show_seat_id`)
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_booking_items_event_ticket_type_id`
    FOREIGN KEY (`event_ticket_type_id`) REFERENCES `event_ticket_types` (`ticket_type_id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: payments
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `payments` (
  `payment_id`         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `booking_id`         BIGINT UNSIGNED NOT NULL,
  `gateway_order_id`   VARCHAR(120)    DEFAULT NULL,
  `gateway_payment_id` VARCHAR(120)    DEFAULT NULL,
  `gateway_signature`  VARCHAR(500)    DEFAULT NULL,
  `amount`             DECIMAL(10,2)   NOT NULL,
  `currency`           VARCHAR(10)     NOT NULL DEFAULT 'INR',
  `payment_method`     VARCHAR(40)     DEFAULT NULL,
  `payment_status`     ENUM('CREATED','PENDING','SUCCESS','FAILED','REFUNDED')
                       NOT NULL DEFAULT 'CREATED',
  `created_at`         TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`         TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `uq_payments_gateway_order_id`   (`gateway_order_id`),
  UNIQUE KEY `uq_payments_gateway_payment_id` (`gateway_payment_id`),
  INDEX `idx_payments_booking_id`     (`booking_id`),
  INDEX `idx_payments_payment_status` (`payment_status`),
  CONSTRAINT `fk_payments_booking_id`
    FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: refunds
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `refunds` (
  `refund_id`         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `booking_id`        BIGINT UNSIGNED NOT NULL,
  `payment_id`        BIGINT UNSIGNED NOT NULL,
  `gateway_refund_id` VARCHAR(120)    DEFAULT NULL,
  `refund_amount`     DECIMAL(10,2)   NOT NULL,
  `refund_status`     ENUM('REQUESTED','PENDING','COMPLETED','FAILED')
                      NOT NULL DEFAULT 'REQUESTED',
  `reason`            VARCHAR(500)    DEFAULT NULL,
  `created_at`        TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`        TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`refund_id`),
  INDEX `idx_refunds_booking_id`     (`booking_id`),
  INDEX `idx_refunds_payment_id`     (`payment_id`),
  INDEX `idx_refunds_refund_status`  (`refund_status`),
  CONSTRAINT `fk_refunds_booking_id`
    FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_refunds_payment_id`
    FOREIGN KEY (`payment_id`) REFERENCES `payments` (`payment_id`)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: saved_payment_methods
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `saved_payment_methods` (
  `method_id`      BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`        BIGINT UNSIGNED NOT NULL,
  `method_type`    ENUM('CARD','UPI','NETBANKING','WALLET') NOT NULL,
  `display_name`   VARCHAR(200)    NOT NULL COMMENT 'e.g. HDFC **** 4242',
  `gateway_token`  VARCHAR(500)    NOT NULL COMMENT 'Tokenized reference from payment gateway',
  `is_default`     TINYINT(1)      NOT NULL DEFAULT 0,
  `expires_at`     DATE            DEFAULT NULL COMMENT 'Card expiry date',
  `created_at`     TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`     TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`method_id`),
  INDEX `idx_saved_payment_methods_user_id` (`user_id`),
  CONSTRAINT `fk_saved_payment_methods_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: USER INTERACTIONS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: wishlists
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wishlists` (
  `wishlist_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`     BIGINT UNSIGNED NOT NULL,
  `item_type`   ENUM('MOVIE','EVENT','THEATRE') NOT NULL,
  `item_id`     BIGINT UNSIGNED NOT NULL,
  `created_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`wishlist_id`),
  UNIQUE KEY `uq_wishlists_user_type_item` (`user_id`, `item_type`, `item_id`),
  INDEX `idx_wishlists_user_id` (`user_id`),
  CONSTRAINT `fk_wishlists_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: favorite_venues
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `favorite_venues` (
  `fav_id`     BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`    BIGINT UNSIGNED NOT NULL,
  `theatre_id` BIGINT UNSIGNED NOT NULL,
  `created_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`fav_id`),
  UNIQUE KEY `uq_favorite_venues_user_theatre` (`user_id`, `theatre_id`),
  INDEX `idx_favorite_venues_user_id`    (`user_id`),
  INDEX `idx_favorite_venues_theatre_id` (`theatre_id`),
  CONSTRAINT `fk_favorite_venues_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_favorite_venues_theatre_id`
    FOREIGN KEY (`theatre_id`) REFERENCES `theatres` (`theatre_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: REWARDS & OFFERS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: rewards
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `rewards` (
  `reward_id`      BIGINT UNSIGNED  NOT NULL AUTO_INCREMENT,
  `user_id`        BIGINT UNSIGNED  NOT NULL,
  `balance_points` INT UNSIGNED     NOT NULL DEFAULT 0,
  `created_at`     TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`     TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`reward_id`),
  UNIQUE KEY `uq_rewards_user_id` (`user_id`),
  CONSTRAINT `fk_rewards_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: reward_transactions
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `reward_transactions` (
  `txn_id`      BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`     BIGINT UNSIGNED NOT NULL,
  `booking_id`  BIGINT UNSIGNED DEFAULT NULL,
  `points`      INT             NOT NULL COMMENT 'Positive = earned, Negative = redeemed',
  `type`        ENUM('EARNED','REDEEMED','EXPIRED','ADJUSTED') NOT NULL,
  `description` VARCHAR(300)    DEFAULT NULL,
  `created_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`  TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`txn_id`),
  INDEX `idx_reward_transactions_user_id`    (`user_id`),
  INDEX `idx_reward_transactions_booking_id` (`booking_id`),
  CONSTRAINT `fk_reward_transactions_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reward_transactions_booking_id`
    FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: offers
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `offers` (
  `offer_id`        BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `promo_code`      VARCHAR(50)     DEFAULT NULL,
  `discount_type`   ENUM('PERCENTAGE','FLAT') NOT NULL,
  `discount_value`  DECIMAL(10,2)   NOT NULL,
  `max_discount`    DECIMAL(10,2)   DEFAULT NULL,
  `min_order_value` DECIMAL(10,2)   DEFAULT NULL,
  `valid_from`      DATETIME        DEFAULT NULL,
  `valid_until`     DATETIME        DEFAULT NULL,
  `usage_limit`     INT UNSIGNED    DEFAULT NULL,
  `times_used`      INT UNSIGNED    NOT NULL DEFAULT 0,
  `is_active`       TINYINT(1)      NOT NULL DEFAULT 1,
  `description`     TEXT            DEFAULT NULL,
  `created_at`      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`offer_id`),
  UNIQUE KEY `uq_offers_promo_code` (`promo_code`),
  INDEX `idx_offers_is_active`   (`is_active`),
  INDEX `idx_offers_valid_until` (`valid_until`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: gift_cards
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `gift_cards` (
  `card_id`       BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `card_code`     VARCHAR(50)     NOT NULL,
  `initial_value` DECIMAL(10,2)   NOT NULL,
  `balance`       DECIMAL(10,2)   NOT NULL,
  `issued_to`     BIGINT UNSIGNED DEFAULT NULL COMMENT 'FK to users',
  `is_active`     TINYINT(1)      NOT NULL DEFAULT 1,
  `expires_at`    DATE            DEFAULT NULL,
  `created_at`    TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`    TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`card_id`),
  UNIQUE KEY `uq_gift_cards_card_code` (`card_code`),
  INDEX `idx_gift_cards_issued_to` (`issued_to`),
  INDEX `idx_gift_cards_is_active` (`is_active`),
  CONSTRAINT `fk_gift_cards_issued_to`
    FOREIGN KEY (`issued_to`) REFERENCES `users` (`user_id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table: gift_card_transactions
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `gift_card_transactions` (
  `gc_txn_id`  BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `card_id`    BIGINT UNSIGNED NOT NULL,
  `booking_id` BIGINT UNSIGNED DEFAULT NULL,
  `user_id`    BIGINT UNSIGNED DEFAULT NULL,
  `amount`     DECIMAL(10,2)   NOT NULL,
  `type`       ENUM('CREDIT','DEBIT') NOT NULL,
  `note`       VARCHAR(300)    DEFAULT NULL,
  `created_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`gc_txn_id`),
  INDEX `idx_gift_card_transactions_card_id`    (`card_id`),
  INDEX `idx_gift_card_transactions_booking_id` (`booking_id`),
  INDEX `idx_gift_card_transactions_user_id`    (`user_id`),
  CONSTRAINT `fk_gift_card_transactions_card_id`
    FOREIGN KEY (`card_id`) REFERENCES `gift_cards` (`card_id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_gift_card_transactions_booking_id`
    FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`)
    ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_gift_card_transactions_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- DOMAIN: NOTIFICATIONS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: notifications
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `notifications` (
  `notification_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id`         BIGINT UNSIGNED NOT NULL,
  `title`           VARCHAR(200)    NOT NULL,
  `body`            TEXT            DEFAULT NULL,
  `type`            ENUM('BOOKING','PAYMENT','OFFER','REMINDER','GENERAL') DEFAULT NULL,
  `reference_id`    VARCHAR(100)    DEFAULT NULL,
  `is_read`         TINYINT(1)      NOT NULL DEFAULT 0,
  `created_at`      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at`      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`),
  INDEX `idx_notifications_user_id`  (`user_id`),
  INDEX `idx_notifications_is_read`  (`is_read`),
  INDEX `idx_notifications_type`     (`type`),
  INDEX `idx_notifications_created_at` (`created_at`),
  CONSTRAINT `fk_notifications_user_id`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================================================
-- Enable FK checks
-- =============================================================================
SET FOREIGN_KEY_CHECKS = 1;

-- =============================================================================
-- END OF SCHEMA
-- =============================================================================
