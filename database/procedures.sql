-- =====================================================================
--  A-Eye Safety4U  -  Stored procedures (MySQL 5.7+ / 8.x compatible)
-- =====================================================================
USE aisafety4u;

DROP PROCEDURE IF EXISTS sp_user_scan_history;
DROP PROCEDURE IF EXISTS sp_risky_ingredients_for_user;
DROP PROCEDURE IF EXISTS sp_scan_statistics;
DROP PROCEDURE IF EXISTS sp_top_ingredients;

DELIMITER $$

-- ---------------------------------------------------------------------
-- SP 1: Scan history of one user, newest first, with the number of
--       ingredients detected and how many of them are HIGH risk.
-- ---------------------------------------------------------------------
CREATE PROCEDURE sp_user_scan_history(IN p_user_id BIGINT)
BEGIN
    SELECT  s.id                                             AS scan_id,
            s.product_name                                   AS product_name,
            s.safety_status                                  AS safety_status,
            s.safety_score                                   AS safety_score,
            s.status                                         AS status,
            s.created_at                                     AS created_at,
            COUNT(si.ingredient_id)                          AS ingredient_count,
            COALESCE(SUM(i.risk_level = 'HIGH'), 0)          AS high_risk_count
    FROM scans s
    LEFT JOIN scan_ingredients si ON si.scan_id = s.id
    LEFT JOIN ingredients i       ON i.id = si.ingredient_id
    WHERE s.user_id = p_user_id
    GROUP BY s.id, s.product_name, s.safety_status, s.safety_score, s.status, s.created_at
    ORDER BY s.created_at DESC;
END$$

-- ---------------------------------------------------------------------
-- SP 2: Ingredients the user has been exposed to (through their scans)
--       that are HIGH risk or match one of the user's declared allergies.
--       The comma separated allergy list is split with a numbers table.
-- ---------------------------------------------------------------------
CREATE PROCEDURE sp_risky_ingredients_for_user(IN p_user_id BIGINT)
BEGIN
    SELECT  i.id                                   AS ingredient_id,
            i.name                                 AS ingredient_name,
            i.category                             AS category,
            i.risk_level                           AS risk_level,
            CASE WHEN MAX(a.allergy IS NOT NULL) = 1 THEN 'ALLERGY_MATCH' ELSE 'HIGH_RISK' END AS reason,
            COUNT(DISTINCT si.scan_id)             AS times_scanned
    FROM scans s
    JOIN scan_ingredients si ON si.scan_id = s.id
    JOIN ingredients i       ON i.id = si.ingredient_id
    LEFT JOIN (
        SELECT TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(hp.allergies, ',', n.n), ',', -1)) AS allergy
        FROM health_profiles hp
        JOIN (SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
              UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10) n
          ON n.n <= 1 + LENGTH(hp.allergies) - LENGTH(REPLACE(hp.allergies, ',', ''))
        WHERE hp.user_id = p_user_id AND hp.allergies IS NOT NULL AND hp.allergies <> ''
    ) a ON a.allergy <> '' AND (i.name LIKE CONCAT('%', a.allergy, '%')
                                OR a.allergy LIKE CONCAT('%', i.name, '%'))
    WHERE s.user_id = p_user_id
      AND (i.risk_level = 'HIGH' OR a.allergy IS NOT NULL)
    GROUP BY i.id, i.name, i.category, i.risk_level
    ORDER BY times_scanned DESC, i.name;
END$$

-- ---------------------------------------------------------------------
-- SP 3: Aggregate scan statistics for a date range (admin dashboard).
-- ---------------------------------------------------------------------
CREATE PROCEDURE sp_scan_statistics(IN p_from DATE, IN p_to DATE)
BEGIN
    SELECT  COUNT(*)                                            AS total_scans,
            COUNT(DISTINCT user_id)                             AS distinct_users,
            COALESCE(SUM(status = 'COMPLETED'), 0)              AS completed_scans,
            COALESCE(SUM(status = 'FAILED'), 0)                 AS failed_scans,
            COALESCE(SUM(safety_status = 'SAFE'), 0)            AS safe_products,
            COALESCE(SUM(safety_status = 'UNSAFE'), 0)          AS unsafe_products,
            ROUND(COALESCE(AVG(safety_score), 0), 2)            AS avg_safety_score,
            ROUND(COALESCE(AVG(processing_ms), 0), 0)           AS avg_processing_ms
    FROM scans
    WHERE DATE(created_at) BETWEEN p_from AND p_to;
END$$

-- ---------------------------------------------------------------------
-- SP 4: Most frequently detected ingredients across all scans.
-- ---------------------------------------------------------------------
CREATE PROCEDURE sp_top_ingredients(IN p_limit INT)
BEGIN
    SELECT  i.id                       AS ingredient_id,
            i.name                     AS ingredient_name,
            i.risk_level               AS risk_level,
            i.is_allergen              AS is_allergen,
            COUNT(si.scan_id)          AS scan_count
    FROM ingredients i
    JOIN scan_ingredients si ON si.ingredient_id = i.id
    GROUP BY i.id, i.name, i.risk_level, i.is_allergen
    ORDER BY scan_count DESC, i.name
    LIMIT p_limit;
END$$

DELIMITER ;
