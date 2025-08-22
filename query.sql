-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for technical_test_v1
CREATE DATABASE IF NOT EXISTS `technical_test_v1` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `technical_test_v1`;

-- Dumping structure for table technical_test_v1.cards
CREATE TABLE IF NOT EXISTS `cards` (
  `id` int DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `card_brand` varchar(50) DEFAULT NULL,
  `card_type` varchar(50) DEFAULT NULL,
  `card_number` varchar(50) DEFAULT NULL,
  `expires` varchar(10) DEFAULT NULL,
  `cvv` varchar(10) DEFAULT NULL,
  `has_chip` varchar(10) DEFAULT NULL,
  `num_cards_issued` int DEFAULT NULL,
  `credit_limit` varchar(20) DEFAULT NULL,
  `acct_open_date` varchar(10) DEFAULT NULL,
  `year_pin_last_changed` int DEFAULT NULL,
  `card_on_dark_web` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table technical_test_v1.cards_dim
CREATE TABLE IF NOT EXISTS `cards_dim` (
  `card_id` int DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `card_brand` varchar(50) DEFAULT NULL,
  `card_type` varchar(50) DEFAULT NULL,
  `num_cards_issued` int DEFAULT NULL,
  `credit_limit_num` decimal(12,2) DEFAULT NULL,
  `acct_open_date` varchar(10) DEFAULT NULL,
  `year_pin_last_changed` int DEFAULT NULL,
  `on_dark_web` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table technical_test_v1.transactions
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` int DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `card_id` int DEFAULT NULL,
  `amount` varchar(20) DEFAULT NULL,
  `use_chip` varchar(50) DEFAULT NULL,
  `merchant_id` int DEFAULT NULL,
  `merchant_city` varchar(100) DEFAULT NULL,
  `merchant_state` varchar(50) DEFAULT NULL,
  `zip` varchar(20) DEFAULT NULL,
  `mcc` int DEFAULT NULL,
  `errors` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table technical_test_v1.tx_abt
CREATE TABLE IF NOT EXISTS `tx_abt` (
  `tx_id` int DEFAULT NULL,
  `tx_ts` datetime DEFAULT NULL,
  `tx_date` date DEFAULT NULL,
  `tx_month` varchar(7) DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `card_id` int DEFAULT NULL,
  `amount_num` decimal(12,2) DEFAULT NULL,
  `is_chip` int NOT NULL DEFAULT '0',
  `use_chip_raw` varchar(50) DEFAULT NULL,
  `use_chip` varchar(5) NOT NULL DEFAULT '',
  `merchant_id` int DEFAULT NULL,
  `merchant_city` varchar(100) DEFAULT NULL,
  `merchant_state` varchar(50) DEFAULT NULL,
  `zip` varchar(20) DEFAULT NULL,
  `mcc` int DEFAULT NULL,
  `error_reason` varchar(100) DEFAULT NULL,
  `transaction_type` varchar(10) NOT NULL DEFAULT '',
  `card_brand` varchar(50) DEFAULT NULL,
  `card_type` varchar(50) DEFAULT NULL,
  `num_cards_issued` int DEFAULT NULL,
  `credit_limit_num` decimal(12,2) DEFAULT NULL,
  `acct_open_date` varchar(10) DEFAULT NULL,
  `year_pin_last_changed` int DEFAULT NULL,
  `on_dark_web` varchar(10) DEFAULT NULL,
  `current_age` int DEFAULT NULL,
  `retirement_age` int DEFAULT NULL,
  `birth_ym` varchar(14) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `per_capita_income_num` decimal(12,2) DEFAULT NULL,
  `yearly_income_num` decimal(12,2) DEFAULT NULL,
  `total_debt_num` decimal(12,2) DEFAULT NULL,
  `credit_score` int DEFAULT NULL,
  `user_num_cards` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table technical_test_v1.tx_clean
CREATE TABLE IF NOT EXISTS `tx_clean` (
  `tx_id` int DEFAULT NULL,
  `tx_ts` datetime DEFAULT NULL,
  `tx_date` date DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `card_id` int DEFAULT NULL,
  `use_chip_raw` varchar(50) DEFAULT NULL,
  `use_chip` varchar(5) NOT NULL DEFAULT '',
  `is_chip` int NOT NULL DEFAULT '0',
  `amount_num` decimal(12,2) DEFAULT NULL,
  `transaction_type` varchar(10) NOT NULL DEFAULT '',
  `merchant_id` int DEFAULT NULL,
  `merchant_city` varchar(100) DEFAULT NULL,
  `merchant_state` varchar(50) DEFAULT NULL,
  `zip` varchar(20) DEFAULT NULL,
  `mcc` int DEFAULT NULL,
  `error_reason` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table technical_test_v1.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int DEFAULT NULL,
  `current_age` int DEFAULT NULL,
  `retirement_age` int DEFAULT NULL,
  `birth_year` int DEFAULT NULL,
  `birth_month` int DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `latitude` decimal(9,6) DEFAULT NULL,
  `longitude` decimal(9,6) DEFAULT NULL,
  `per_capita_income` varchar(20) DEFAULT NULL,
  `yearly_income` varchar(20) DEFAULT NULL,
  `total_debt` varchar(20) DEFAULT NULL,
  `credit_score` int DEFAULT NULL,
  `num_credit_cards` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

-- Dumping structure for table technical_test_v1.users_dim
CREATE TABLE IF NOT EXISTS `users_dim` (
  `client_id` int DEFAULT NULL,
  `current_age` int DEFAULT NULL,
  `retirement_age` int DEFAULT NULL,
  `birth_ym` varchar(14) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `per_capita_income_num` decimal(12,2) DEFAULT NULL,
  `yearly_income_num` decimal(12,2) DEFAULT NULL,
  `total_debt_num` decimal(12,2) DEFAULT NULL,
  `credit_score` int DEFAULT NULL,
  `num_credit_cards` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Data exporting was unselected.

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;



-- ======================
-- Analysis Queries
-- ======================
-- ===== PRE-CLEAN: buang objek lama =====
DROP TABLE IF EXISTS tx_abt;
DROP TABLE IF EXISTS tx_clean;
DROP TABLE IF EXISTS users_dim;
DROP TABLE IF EXISTS cards_dim;

-- =========================
-- Tabel fisik: tx_clean
-- =========================
CREATE TABLE tx_clean AS
SELECT
  t.id  AS tx_id,
  t.date AS tx_ts,
  DATE(t.date) AS tx_date,
  t.client_id,
  t.card_id,
  t.use_chip AS use_chip_raw,
  CASE WHEN t.use_chip LIKE 'Chip%' THEN 'Chip'
       WHEN t.use_chip LIKE 'Swipe%' THEN 'Swipe'
       ELSE 'Other'
  END AS use_chip,
  CASE WHEN t.use_chip LIKE 'Chip%' THEN 1 ELSE 0 END AS is_chip,
  CAST(REPLACE(REPLACE(t.amount, '$',''), ',', '') AS DECIMAL(12,2)) AS amount_num,

  -- Kolom tambahan
  CASE 
    WHEN CAST(REPLACE(REPLACE(t.amount, '$',''), ',', '') AS DECIMAL(12,2)) < 0 
      THEN 'Chargeback'
    ELSE 'Normal'
  END AS transaction_type,

  t.merchant_id, 
  t.merchant_city, 
  t.merchant_state,
  t.zip,
  t.mcc,
  CASE
    WHEN t.errors IS NULL OR TRIM(t.errors) = '' THEN 'None'
    ELSE
      TRIM(
        CASE
          WHEN instr(t.errors, ',') > 0
            THEN substr(t.errors, 1, instr(t.errors, ',') - 1)
          ELSE t.errors
        END
      )
  END AS error_reason
FROM transactions t;


-- =========================
-- Tabel fisik: cards_dim
-- =========================
CREATE TABLE cards_dim AS
SELECT
  c.id AS card_id,
  c.client_id,
  c.card_brand,
  c.card_type,
  c.num_cards_issued,
  CAST(REPLACE(REPLACE(c.credit_limit, '$',''), ',', '') AS DECIMAL(12,2)) AS credit_limit_num,
  c.acct_open_date,
  c.year_pin_last_changed,
  c.card_on_dark_web AS on_dark_web
FROM cards c;


-- =========================
-- Tabel fisik: users_dim
-- =========================
CREATE TABLE users_dim AS
SELECT
  u.id AS client_id,
  u.current_age,
  u.retirement_age,
  CONCAT(u.birth_year, '-', LPAD(u.birth_month, 2, '0')) AS birth_ym,
  u.gender,
  u.address,
  CAST(REPLACE(REPLACE(u.per_capita_income, '$',''), ',', '') AS DECIMAL(12,2)) AS per_capita_income_num,
  CAST(REPLACE(REPLACE(u.yearly_income,     '$',''), ',', '') AS DECIMAL(12,2)) AS yearly_income_num,
  CAST(REPLACE(REPLACE(u.total_debt,        '$',''), ',', '') AS DECIMAL(12,2)) AS total_debt_num,
  u.credit_score,
  u.num_credit_cards
FROM users u;


-- ===== PRE-CLEAN: buang objek lama =====
DROP TABLE IF EXISTS tx_abt;
DROP TABLE IF EXISTS tx_clean;
DROP TABLE IF EXISTS users_dim;
DROP TABLE IF EXISTS cards_dim;

-- =========================
-- Tabel fisik: tx_clean
-- =========================
CREATE TABLE tx_clean AS
SELECT
  t.id  AS tx_id,
  t.date AS tx_ts,
  DATE(t.date) AS tx_date,
  t.client_id,
  t.card_id,
  t.use_chip AS use_chip_raw,
  CASE WHEN t.use_chip LIKE 'Chip%' THEN 'Chip'
       WHEN t.use_chip LIKE 'Swipe%' THEN 'Swipe'
       ELSE 'Other'
  END AS use_chip,
  CASE WHEN t.use_chip LIKE 'Chip%' THEN 1 ELSE 0 END AS is_chip,
  CAST(REPLACE(REPLACE(t.amount, '$',''), ',', '') AS DECIMAL(12,2)) AS amount_num,

  -- Kolom tambahan
  CASE 
    WHEN CAST(REPLACE(REPLACE(t.amount, '$',''), ',', '') AS DECIMAL(12,2)) < 0 
      THEN 'Chargeback'
    ELSE 'Normal'
  END AS transaction_type,

  t.merchant_id, 
  t.merchant_city, 
  t.merchant_state,
  t.zip,
  t.mcc,
  CASE
    WHEN t.errors IS NULL OR TRIM(t.errors) = '' THEN 'None'
    ELSE
      TRIM(
        CASE
          WHEN instr(t.errors, ',') > 0
            THEN substr(t.errors, 1, instr(t.errors, ',') - 1)
          ELSE t.errors
        END
      )
  END AS error_reason
FROM transactions t;


-- =========================
-- Tabel fisik: cards_dim
-- =========================
CREATE TABLE cards_dim AS
SELECT
  c.id AS card_id,
  c.client_id,
  c.card_brand,
  c.card_type,
  c.num_cards_issued,
  CAST(REPLACE(REPLACE(c.credit_limit, '$',''), ',', '') AS DECIMAL(12,2)) AS credit_limit_num,
  c.acct_open_date,
  c.year_pin_last_changed,
  c.card_on_dark_web AS on_dark_web
FROM cards c;


-- =========================
-- Tabel fisik: users_dim
-- =========================
CREATE TABLE users_dim AS
SELECT
  u.id AS client_id,
  u.current_age,
  u.retirement_age,
  CONCAT(u.birth_year, '-', LPAD(u.birth_month, 2, '0')) AS birth_ym,
  u.gender,
  u.address,
  CAST(REPLACE(REPLACE(u.per_capita_income, '$',''), ',', '') AS DECIMAL(12,2)) AS per_capita_income_num,
  CAST(REPLACE(REPLACE(u.yearly_income,     '$',''), ',', '') AS DECIMAL(12,2)) AS yearly_income_num,
  CAST(REPLACE(REPLACE(u.total_debt,        '$',''), ',', '') AS DECIMAL(12,2)) AS total_debt_num,
  u.credit_score,
  u.num_credit_cards
FROM users u;


-- =========================
-- Tabel fisik: tx_abt (Analytical Base Table)
-- =========================
CREATE TABLE tx_abt AS
SELECT
  t.tx_id, 
  t.tx_ts, 
  t.tx_date,
  DATE_FORMAT(t.tx_date, '%Y-%m') AS tx_month,   -- ganti strftime ke DATE_FORMAT di MySQL
  t.client_id, 
  t.card_id,
  t.amount_num, 
  t.is_chip, 
  t.use_chip_raw, 
  t.use_chip,
  t.merchant_id, 
  t.merchant_city, 
  t.merchant_state, 
  t.zip,
  t.mcc, 
  t.error_reason, 
  t.transaction_type,
  cd.card_brand, 
  cd.card_type, 
  cd.num_cards_issued, 
  cd.credit_limit_num,
  cd.acct_open_date, 
  cd.year_pin_last_changed, 
  cd.on_dark_web,
  ud.current_age, 
  ud.retirement_age, 
  ud.birth_ym, 
  ud.gender, 
  ud.address,
  ud.per_capita_income_num, 
  ud.yearly_income_num, 
  ud.total_debt_num,
  ud.credit_score, 
  ud.num_credit_cards AS user_num_cards
FROM tx_clean t
LEFT JOIN cards_dim cd ON cd.card_id = t.card_id
LEFT JOIN users_dim ud ON ud.client_id = t.client_id;

SELECT * FROM tx_abt LIMIT 5;

-- Update merchant_state jadi 'Unknown' kalau NULL / kosong
UPDATE tx_abt
SET merchant_state = 'Unknown'
WHERE merchant_state IS NULL OR TRIM(merchant_state) = '';

-- Update zip jadi '0' kalau NULL / kosong
UPDATE tx_abt
SET zip = '0'
WHERE zip IS NULL OR TRIM(zip) = '';

SELECT * FROM tx_abt LIMIT 5;



-- ❓ Pertanyaan Analisis (Ask)
------------------------------------------------------------
-- ##### User-level
------------------------------------------------------------
-- 1. Jumlah active users unik tiap bulan
SELECT
    tx_month AS month,
    COUNT(DISTINCT client_id) AS active_users
FROM tx_abt
GROUP BY tx_month
ORDER BY tx_month;

-- 2. Rata-rata jumlah kartu per user
SELECT 
    ROUND(AVG(user_num_cards), 2) AS avg_cards_per_user
FROM tx_abt;

-- 3. Distribusi jumlah kartu per user
SELECT 
    CASE 
        WHEN user_num_cards = 1 THEN '1 card'
        WHEN user_num_cards = 2 THEN '2 cards'
        ELSE '>2 cards'
    END AS card_bucket,
    COUNT(DISTINCT client_id) AS num_users,
    ROUND(100.0 * COUNT(DISTINCT client_id) / 
                 (SELECT COUNT(DISTINCT client_id) FROM tx_abt), 2) AS pct_users
FROM tx_abt
GROUP BY card_bucket
ORDER BY card_bucket;

-- 4. Perbedaan rata-rata credit score antara pria & wanita
SELECT
    gender,
    ROUND(AVG(credit_score), 2) AS avg_credit_score,
    COUNT(DISTINCT client_id) AS num_users
FROM tx_abt
GROUP BY gender;



------------------------------------------------------------
-- ##### Card-level
------------------------------------------------------------
-- 5. Distribusi tipe kartu (Debit, Prepaid, Credit)
SELECT
    card_type,
    COUNT(DISTINCT card_id) AS num_cards,
    ROUND(100.0 * COUNT(DISTINCT card_id) / 
                 (SELECT COUNT(DISTINCT card_id) FROM tx_abt), 2) AS pct_cards
FROM tx_abt
GROUP BY card_type
ORDER BY num_cards DESC;

-- 6. Proporsi transaksi Chip vs Swipe
SELECT
    use_chip,
    COUNT(*) AS num_tx,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM tx_abt), 2) AS pct_tx
FROM tx_abt
GROUP BY use_chip
ORDER BY num_tx DESC;

-- 7. % kartu yang tercatat di dark web
SELECT
    ROUND(100.0 * COUNT(DISTINCT CASE WHEN on_dark_web = 'Yes' THEN card_id END) 
                / COUNT(DISTINCT card_id), 2) AS pct_darkweb_cards
FROM tx_abt;



------------------------------------------------------------
-- ##### Transaction-level
------------------------------------------------------------
-- 8. Total transaksi (count & value) per bulan
SELECT
    tx_month AS month,
    COUNT(*) AS total_tx,
    ROUND(SUM(amount_num), 2) AS total_value
FROM tx_abt
GROUP BY tx_month
ORDER BY month;

-- 9. Rata-rata nilai transaksi (ATV) dan maksimum per bulan
SELECT
    tx_month AS month,
    ROUND(AVG(amount_num), 2) AS avg_tx_value,
    MAX(amount_num) AS max_tx_value
FROM tx_abt
GROUP BY tx_month
ORDER BY month;

-- 10. Top 10 merchant terbesar (by GTV)
SELECT
    merchant_id,
    ROUND(SUM(amount_num), 2) AS gtv,
    COUNT(*) AS num_tx
FROM tx_abt
GROUP BY merchant_id
ORDER BY gtv DESC
LIMIT 10;

-- 11. Error rate (% transaksi gagal/error)
SELECT
    CASE 
        WHEN error_reason = 'None' THEN 'No Error'
        ELSE error_reason
    END AS error_type,
    COUNT(*) AS num_tx,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM tx_abt), 2) AS pct_tx
FROM tx_abt
GROUP BY error_reason
ORDER BY num_tx DESC;

-- 12. Jumlah chargeback (anggap sebagai sistem failure)
SELECT
    COUNT(*) AS num_system_failures,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM tx_abt), 2) AS pct_system_failures
FROM tx_abt
WHERE transaction_type = 'Chargeback';



------------------------------------------------------------
-- ##### Geo & Time Analysis
------------------------------------------------------------
-- 13. Top 10 kota dengan volume transaksi terbesar
SELECT
    merchant_city,
    ROUND(SUM(amount_num), 2) AS total_value,
    COUNT(*) AS num_tx,
    ROUND(100.0 * SUM(amount_num) / (SELECT SUM(amount_num) FROM tx_abt), 2) AS pct_of_total
FROM tx_abt
GROUP BY merchant_city
ORDER BY total_value DESC
LIMIT 10;

-- 14. Negara bagian dengan GTV rata-rata tertinggi
SELECT
    merchant_state,
    ROUND(AVG(amount_num), 2) AS avg_tx_value,
    COUNT(*) AS num_tx,
    ROUND(SUM(amount_num), 2) AS total_value,
    ROUND(100.0 * SUM(amount_num) / (SELECT SUM(amount_num) FROM tx_abt), 2) AS pct_of_total
FROM tx_abt
GROUP BY merchant_state
ORDER BY avg_tx_value DESC
LIMIT 10;

-- 15. Distribusi transaksi per minggu
SELECT
    CASE
        WHEN DAY(tx_date) BETWEEN 1 AND 10 THEN 'Early Month'
        WHEN DAY(tx_date) BETWEEN 11 AND 20 THEN 'Mid Month'
        ELSE 'Last Month'
    END AS week_category,
    COUNT(*) AS num_tx,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM tx_abt), 2) AS pct_tx
FROM tx_abt
GROUP BY week_category
ORDER BY FIELD(week_category, 'Early Month','Mid Month','Last Month');

-- 16. Distribusi rata-rata transaksi per jam (avg_tx_per_hour)
WITH hourly_tx AS (
    SELECT 
        DATE(tx_ts) AS tx_day,
        CASE 
            WHEN HOUR(tx_ts) BETWEEN 0 AND 5 THEN 'Dini Hari'
            WHEN HOUR(tx_ts) BETWEEN 6 AND 11 THEN 'Pagi Hari'
            WHEN HOUR(tx_ts) BETWEEN 12 AND 17 THEN 'Siang Hari'
            ELSE 'Malam Hari'
        END AS time_category,
        COUNT(*) AS num_tx
    FROM tx_abt
    GROUP BY DATE(tx_ts), 
             CASE 
                WHEN HOUR(tx_ts) BETWEEN 0 AND 5 THEN 'Dini Hari'
                WHEN HOUR(tx_ts) BETWEEN 6 AND 11 THEN 'Pagi Hari'
                WHEN HOUR(tx_ts) BETWEEN 12 AND 17 THEN 'Siang Hari'
                ELSE 'Malam Hari'
             END
)
SELECT
    time_category,
    ROUND(AVG(num_tx), 2) AS avg_tx_per_day
FROM hourly_tx
GROUP BY time_category
ORDER BY FIELD(time_category, 'Dini Hari','Pagi Hari','Siang Hari','Malam Hari');



-- Warning ANOMALI DATA
-- Cek rata-rata nilai transaksi di seluruh dataset
SELECT AVG(amount_num)
FROM tx_abt;



-- 1. Identifikasi hari dengan rata-rata nilai transaksi (avg_tx_value) tinggi
--    → Ambil tanggal transaksi, hitung rata-rata amount, dan jumlah transaksi per hari
--    → Filter hanya hari dengan rata-rata > 100 (potensi anomali high-value transaction)
SELECT 
    DATE(tx_date) AS tx_day,
    AVG(amount_num) AS avg_tx_value,
    COUNT(*) AS num_tx
FROM tx_abt
GROUP BY DATE(tx_date)
HAVING AVG(amount_num) > 100
ORDER BY tx_day;



-- 2. Hitung rata-rata jumlah pengguna aktif harian
--    → Active users = jumlah client_id unik per hari
--    → Bungkus query harian jadi subquery, lalu ambil rata-rata
SELECT 
    ROUND(AVG(active_users), 2) AS avg_daily_active_users
FROM (
    SELECT 
        DATE(tx_date) AS tx_day,
        COUNT(DISTINCT client_id) AS active_users
    FROM tx_abt
    GROUP BY DATE(tx_date)
) t;



-- 3. Identifikasi hari dengan jumlah active users rendah
--    → Hitung active users unik per hari
--    → Filter hari dengan active_users < 500 (anomali low activity day)
SELECT 
    DATE(tx_date) AS tx_day,
    COUNT(DISTINCT client_id) AS active_users
FROM tx_abt
GROUP BY DATE(tx_date)
HAVING COUNT(DISTINCT client_id) < 500
ORDER BY tx_day;




