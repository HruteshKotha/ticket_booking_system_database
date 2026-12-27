# 📊 CineBook Database Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    %% =========================================================================
    %% USER & AUTHENTICATION DOMAIN
    %% =========================================================================
    USERS ||--|| USER_PROFILES : "has"
    USERS ||--o{ USER_SESSIONS : "opens"
    USERS ||--|| USER_PREFERENCES : "configures"
    USERS ||--o{ BOOKINGS : "places"
    USERS ||--o{ WISHLISTS : "saves"
    USERS ||--o{ FAVORITE_VENUES : "favorites"
    USERS ||--|| REWARDS : "accumulates"
    USERS ||--o{ REWARD_TRANSACTIONS : "logs"
    USERS ||--o{ NOTIFICATIONS : "receives"

    USERS {
        bigint user_id PK
        varchar firebase_uid UK
        varchar phone_number UK
        varchar email UK
        varchar password_hash
        enum role "USER | ADMIN"
        enum account_status "ACTIVE | SUSPENDED | DELETION_PENDING"
        timestamp created_at
    }

    USER_PROFILES {
        bigint profile_id PK
        bigint user_id FK
        varchar full_name
        varchar profile_image_url
        date date_of_birth
        enum gender
    }

    USER_SESSIONS {
        bigint session_id PK
        bigint user_id FK
        varchar device_info
        varchar ip_address
        boolean is_revoked
        datetime expires_at
    }

    USER_PREFERENCES {
        bigint pref_id PK
        bigint user_id FK
        varchar preferred_city
        varchar preferred_language
        boolean notify_booking
        boolean notify_offers
    }

    %% =========================================================================
    %% THEATRE & VENUE DOMAIN
    %% =========================================================================
    THEATRES ||--o{ SCREENS : "contains"
    SCREENS ||--o{ SEATS : "layouts"
    SCREENS ||--o{ SHOWS : "hosts"

    THEATRES {
        bigint theatre_id PK
        varchar theatre_name
        text address
        varchar city
        decimal latitude
        decimal longitude
        json facilities
        boolean is_active
    }

    SCREENS {
        bigint screen_id PK
        bigint theatre_id FK
        varchar screen_name
        smallint total_seats
        varchar screen_type "2D | 3D | IMAX | 4DX"
    }

    SEATS {
        bigint seat_id PK
        bigint screen_id FK
        varchar row_label
        smallint seat_number
        enum seat_category "SILVER | GOLD | PLATINUM | RECLINER"
        boolean is_active
    }

    %% =========================================================================
    %% MOVIE & SHOW DOMAIN
    %% =========================================================================
    MOVIES ||--o{ SHOWS : "scheduled_in"
    MOVIES ||--o{ MOVIE_CAST : "features"
    SHOWS ||--o{ SHOW_SEATS : "allocates"
    SEATS ||--o{ SHOW_SEATS : "referenced_by"

    MOVIES {
        bigint movie_id PK
        varchar movie_name
        text description
        varchar language
        varchar genre
        smallint duration_minutes
        decimal rating
        varchar poster_url
        date release_date
        enum movie_status "NOW_SHOWING | UPCOMING | INACTIVE"
    }

    MOVIE_CAST {
        bigint cast_id PK
        bigint movie_id FK
        varchar person_name
        varchar role
        varchar character_name
    }

    SHOWS {
        bigint show_id PK
        bigint movie_id FK
        bigint screen_id FK
        datetime starts_at
        datetime ends_at
        enum show_status "SCHEDULED | CANCELLED | COMPLETED"
        varchar format
        varchar language
    }

    SHOW_SEATS {
        bigint show_seat_id PK
        bigint show_id FK
        bigint seat_id FK
        decimal price
        enum seat_status "AVAILABLE | HELD | BOOKED | UNAVAILABLE"
    }

    %% =========================================================================
    %% BOOKING & PAYMENT DOMAIN
    %% =========================================================================
    SHOWS ||--o{ BOOKINGS : "booked_for"
    BOOKINGS ||--o{ BOOKING_ITEMS : "contains"
    BOOKINGS ||--o{ PAYMENTS : "paid_by"
    PAYMENTS ||--o{ REFUNDS : "refunded_via"
    SHOW_SEATS ||--o{ SEAT_HOLDS : "temporarily_locked"
    USERS ||--o{ SEAT_HOLDS : "holds"

    BOOKINGS {
        bigint booking_id PK
        varchar booking_reference UK
        bigint user_id FK
        bigint show_id FK
        smallint total_tickets
        decimal subtotal
        decimal fees
        decimal taxes
        decimal discount
        decimal total_amount
        enum booking_status "INITIATED | SEATS_HELD | PAYMENT_PENDING | CONFIRMED | PAYMENT_FAILED | EXPIRED | CANCELLED"
        text qr_data
    }

    BOOKING_ITEMS {
        bigint item_id PK
        bigint booking_id FK
        bigint show_seat_id FK
        bigint event_ticket_type_id FK
        smallint quantity
        decimal unit_price
    }

    SEAT_HOLDS {
        bigint hold_id PK
        bigint user_id FK
        bigint show_seat_id FK
        varchar booking_reference
        datetime expires_at
    }

    PAYMENTS {
        bigint payment_id PK
        bigint booking_id FK
        varchar gateway_order_id UK
        varchar gateway_payment_id UK
        decimal amount
        varchar payment_method
        enum payment_status "CREATED | PENDING | SUCCESS | FAILED | REFUNDED"
    }

    REFUNDS {
        bigint refund_id PK
        bigint booking_id FK
        bigint payment_id FK
        decimal refund_amount
        enum refund_status "REQUESTED | PENDING | COMPLETED | FAILED"
    }

    %% =========================================================================
    %% LIVE EVENTS DOMAIN
    %% =========================================================================
    EVENTS ||--o{ EVENT_TICKET_TYPES : "offers"

    EVENTS {
        bigint event_id PK
        varchar event_name
        enum category "CONCERT | SPORTS | COMEDY | THEATRE | FESTIVAL | WORKSHOP"
        text description
        varchar venue_name
        text venue_address
        datetime event_date
        enum event_status "UPCOMING | ACTIVE | CANCELLED | COMPLETED"
    }

    EVENT_TICKET_TYPES {
        bigint ticket_type_id PK
        bigint event_id FK
        varchar type_name
        decimal price
        int total_quantity
        int available_quantity
    }
```

---

## 🔗 Key Relational Integrity Rules

1. **Double-Booking Prevention:**
   - `show_seats` has a unique key on `(show_id, seat_id)`.
   - Seat booking is executed inside a database transaction with `FOR UPDATE` row-level locking.
2. **Atomic Holds:**
   - A `seat_hold` has an expiry timestamp (default: 10 minutes).
   - If payment is not confirmed within the hold window, the backend releases the hold and restores status to `AVAILABLE`.
3. **Audit Trail:**
   - Every confirmed ticket references an unalterable `payments` record containing the Razorpay order ID and payment signature.
