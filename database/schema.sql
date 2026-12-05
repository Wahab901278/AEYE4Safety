-- =====================================================================
--  A-Eye Safety4U  -  MySQL schema
--  Tables: users, health_profiles, ingredients, medicines, scans,
--          scan_ingredients (join table scans <-> ingredients)
-- =====================================================================

DROP DATABASE IF EXISTS aisafety4u;
CREATE DATABASE aisafety4u CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE aisafety4u;

-- ---------------------------------------------------------------------
-- 1. users : application accounts
-- ---------------------------------------------------------------------
CREATE TABLE users (
    id             BIGINT       NOT NULL AUTO_INCREMENT,
    username       VARCHAR(80)  NOT NULL,
    email          VARCHAR(120) NOT NULL,
    password_hash  VARCHAR(255) NOT NULL,
    role           VARCHAR(20)  NOT NULL DEFAULT 'USER',      -- USER | ADMIN
    is_active      BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at     DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_users_username (username),
    UNIQUE KEY uk_users_email (email)
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 2. health_profiles : one per user (1:1). List fields are comma separated.
-- ---------------------------------------------------------------------
CREATE TABLE health_profiles (
    id                    BIGINT      NOT NULL AUTO_INCREMENT,
    user_id               BIGINT      NOT NULL,
    age                   INT         NULL,
    gender                VARCHAR(10) NULL,
    weight                DOUBLE      NULL,   -- kg
    height                DOUBLE      NULL,   -- cm
    allergies             TEXT        NULL,
    medical_conditions    TEXT        NULL,
    medications           TEXT        NULL,
    dietary_restrictions  TEXT        NULL,
    health_goals          TEXT        NULL,
    updated_at            DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_health_profiles_user (user_id),
    CONSTRAINT fk_health_profiles_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 3. ingredients : knowledge base of food ingredients
-- ---------------------------------------------------------------------
CREATE TABLE ingredients (
    id            BIGINT       NOT NULL AUTO_INCREMENT,
    name          VARCHAR(150) NOT NULL,
    category      VARCHAR(60)  NOT NULL,                     -- e.g. Sweetener, Fat/Oil, Seasoning
    risk_level    VARCHAR(10)  NOT NULL DEFAULT 'LOW',       -- LOW | MEDIUM | HIGH
    is_allergen   BOOLEAN      NOT NULL DEFAULT FALSE,
    description   VARCHAR(500) NULL,
    side_effects  TEXT         NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_ingredients_name (name),
    KEY idx_ingredients_risk (risk_level)
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 4. medicines : medicine knowledge base (side effects + substitutes)
-- ---------------------------------------------------------------------
CREATE TABLE medicines (
    id                 BIGINT       NOT NULL AUTO_INCREMENT,
    name               VARCHAR(200) NOT NULL,
    therapeutic_class  VARCHAR(120) NULL,
    action_class       VARCHAR(200) NULL,
    uses               VARCHAR(500) NULL,
    side_effects       TEXT         NULL,
    substitutes        TEXT         NULL,
    habit_forming      BOOLEAN      NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id),
    KEY idx_medicines_name (name)
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 5. scans : one food-label scan done by a user (label text read by the vision model + AI result)
-- ---------------------------------------------------------------------
CREATE TABLE scans (
    id               BIGINT       NOT NULL AUTO_INCREMENT,
    user_id          BIGINT       NULL,                      -- NULL = anonymous scan
    product_name     VARCHAR(200) NULL,
    image_path       VARCHAR(500) NULL,
    extracted_text   TEXT         NULL,
    ocr_method       VARCHAR(40)  NULL,                      -- nemotron_vl | manual | demo_fallback
    ai_analysis      TEXT         NULL,
    safety_status    VARCHAR(10)  NULL,                      -- SAFE | UNSAFE | UNKNOWN
    safety_score     INT          NULL,                      -- 0 (dangerous) .. 100 (safe)
    processing_ms    BIGINT       NULL,
    status           VARCHAR(15)  NOT NULL DEFAULT 'PENDING',-- PENDING | COMPLETED | FAILED
    created_at       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_scans_user (user_id),
    KEY idx_scans_created (created_at),
    CONSTRAINT fk_scans_user FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ---------------------------------------------------------------------
-- 6. scan_ingredients : many-to-many join (scans <-> ingredients)
-- ---------------------------------------------------------------------
CREATE TABLE scan_ingredients (
    scan_id        BIGINT NOT NULL,
    ingredient_id  BIGINT NOT NULL,
    PRIMARY KEY (scan_id, ingredient_id),
    CONSTRAINT fk_si_scan       FOREIGN KEY (scan_id)       REFERENCES scans (id)       ON DELETE CASCADE,
    CONSTRAINT fk_si_ingredient FOREIGN KEY (ingredient_id) REFERENCES ingredients (id) ON DELETE CASCADE
) ENGINE = InnoDB;
