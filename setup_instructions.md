# 🗄️ MySQL Database Setup Instructions for CineBook

This guide provides step-by-step instructions to establish and configure the MySQL database for the **CineBook Movie Ticket Booking System** using **MySQL Workbench** or the **MySQL Command Line Client**.

---

## 📋 Prerequisites

- **MySQL Server 8.0 or 8.x** installed and running on your system.
- **MySQL Workbench 8.0+** (or any MySQL GUI client such as DBeaver / Navicat).
- Administrative access (usually the `root` user) to MySQL.

---

## 🛠️ Step 1: Create Database and User

Open **MySQL Workbench** and connect as `root`. Open a new SQL Query tab (`Ctrl + T`) and execute the following SQL commands:

```sql
-- 1. Create the database with utf8mb4 encoding
CREATE DATABASE IF NOT EXISTS `movie_booking`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

-- 2. Verify database was created
SHOW DATABASES LIKE 'movie_booking';

-- 3. (Optional / Recommended) Create a dedicated application user
CREATE USER IF NOT EXISTS 'cinebook_user'@'localhost' IDENTIFIED BY 'CineBook@Pass123';

-- 4. Grant all privileges on movie_booking to the application user
GRANT ALL PRIVILEGES ON `movie_booking`.* TO 'cinebook_user'@'localhost';
FLUSH PRIVILEGES;
```

> [!TIP]
> If you are using the default `root` user for development, ensure you know your root password and that MySQL Server is running on port `3306`.

---

## 📜 Step 2: Execute `schema.sql` (Tables & Constraints)

In MySQL Workbench:

1. Go to the menu: **File → Open SQL Script...** (or press `Ctrl + Shift + O`).
2. Navigate to your project folder:
   ```
   d:\movie ticket booking system\database\schema.sql
   ```
3. Open the file.
4. Ensure the selected schema in the top dropdown is set to `movie_booking`, or verify the script starts with `USE movie_booking;`.
5. Click the **Execute (Lightning Icon)** button or press `Ctrl + Shift + Enter`.
6. Review the **Action Output** panel at the bottom:
   - All 28 tables, foreign keys, and indexes should show green checkmarks ✅.

### Tables created by `schema.sql`:
| Domain | Tables Created |
|---|---|
| **Users & Auth** | `users`, `user_profiles`, `user_sessions`, `user_preferences` |
| **Locations & Theatres** | `locations`, `theatres`, `screens`, `seats` |
| **Movies & Shows** | `movies`, `movie_cast`, `shows`, `show_seats`, `seat_holds` |
| **Bookings & Payments** | `bookings`, `booking_items`, `payments`, `refunds`, `saved_payment_methods` |
| **Live Events** | `events`, `event_ticket_types` |
| **Engagement & Rewards** | `wishlists`, `favorite_venues`, `rewards`, `reward_transactions`, `offers`, `gift_cards`, `gift_card_transactions`, `notifications` |

---

## 🌱 Step 3: Execute `seed.sql` (Sample Data)

To populate initial theatres, movies, scheduled shows, seating layouts, and live events:

1. In MySQL Workbench, go to **File → Open SQL Script...**.
2. Select:
   ```
   d:\movie ticket booking system\database\seed.sql
   ```
3. Click the **Execute** button (`Ctrl + Shift + Enter`).
4. This inserts:
   - **5 Popular Indian Cities** (Mumbai, Delhi, Bengaluru, Hyderabad, Chennai)
   - **5 Feature Movies** (Kalki 2898 AD, Stree 2, Pushpa 2, Fighter, Singham Again) with cast & crew
   - **3 Major Theatres in Mumbai** (PVR ICON Juhu, INOX R-City, Cinepolis Andheri)
   - **Multiple screens & 200+ configured seats** with pricing tiers (Silver, Gold, Platinum, Recliner)
   - **Scheduled showtimes** with initialized seat inventories
   - **3 Live Events** (Arijit Singh Concert, IPL Match, Zakir Khan Comedy)
   - **3 Promotional Promo Codes** (`WEEKEND`, `WELCOME50`, `BLOCKBUSTER`)
   - **Default System Admin user** (`admin@cinebook.com`)

---

## ⚙️ Step 4: Configure Backend Environment Variables

Once your database is created, configure the backend to connect to your MySQL server:

1. Open `d:\movie ticket booking system\backend\.env` (or copy `.env.example` to `.env`).
2. Update the database credentials to match your MySQL setup:

```env
# Server Configuration
PORT=5000
NODE_ENV=development
CLIENT_URL=http://localhost:5173

# MySQL Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_NAME=movie_booking
DB_USER=root                    # or cinebook_user
DB_PASSWORD=your_mysql_password # your actual MySQL password

# JWT Secret for Admin Auth
JWT_SECRET=cinebook_super_secret_jwt_key_2026
JWT_EXPIRES_IN=7d

# Razorpay Sandbox (Test mode keys)
RAZORPAY_KEY_ID=rzp_test_your_key_id
RAZORPAY_KEY_SECRET=your_razorpay_secret
```

---

## 🧪 Step 5: Test Connection from Backend

To verify that the backend can connect to your MySQL database:

1. Open PowerShell and navigate to the backend directory:
   ```powershell
   cd "d:\movie ticket booking system\backend"
   npm install
   npm run dev
   ```
2. You should see the following console output:
   ```
   ✅ Database connected successfully
   ✅ Database synced
   🚀 Server running on http://localhost:5000
   ```
3. Test the health check endpoint in your browser or Postman:
   ```
   http://localhost:5000/health
   ```
   Expected response:
   ```json
   {
     "success": true,
     "message": "Movie Ticket Booking API is running",
     "timestamp": "2026-11-24T..."
   }
   ```

---

## 🔍 Troubleshooting Common Issues

### 1. `ER_ACCESS_DENIED_ERROR` (Authentication Failed)
- Check that `DB_USER` and `DB_PASSWORD` in `backend/.env` match your MySQL credentials.
- Test logging in from MySQL Workbench or terminal with the same credentials.

### 2. `ECONNREFUSED 127.0.0.1:3306` (MySQL Server Not Running)
- Open Windows Services (`services.msc`), find **MySQL80** (or your MySQL service name), and click **Start**.

### 3. `Client does not support authentication protocol requested by server`
- If using an older client driver with MySQL 8:
  ```sql
  ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'your_password';
  FLUSH PRIVILEGES;
  ```

### 4. Character Set Mismatch
- Always ensure `movie_booking` is created with `CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci` so emoji symbols (🎬, 🎟, 📍) in synopsis and reviews are stored properly.
