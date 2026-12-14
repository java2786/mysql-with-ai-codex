USE masala_ai_demo;

WITH field_names AS (
    SELECT 'Order_ID' AS column_name, 'text' AS field_type
    UNION ALL SELECT 'Date', 'date'
    UNION ALL SELECT 'Salesperson', 'text'
    UNION ALL SELECT 'Customer_Name', 'text'
    UNION ALL SELECT 'City', 'text'
    UNION ALL SELECT 'State', 'text'
    UNION ALL SELECT 'Spice_Name', 'text'
    UNION ALL SELECT 'Category', 'text'
    UNION ALL SELECT 'Quantity_KG', 'numeric'
    UNION ALL SELECT 'Price_Per_KG', 'numeric'
    UNION ALL SELECT 'Total_Amount', 'numeric'
    UNION ALL SELECT 'Cost_Per_KG', 'numeric'
    UNION ALL SELECT 'Profit', 'numeric'
),
fields AS (
    SELECT
        REPLACE(s.Order_ID, '\r', '') AS Order_ID,
        f.column_name,
        f.field_type,
        REPLACE(
            CASE f.column_name
                WHEN 'Order_ID' THEN s.Order_ID
                WHEN 'Date' THEN s.`Date`
                WHEN 'Salesperson' THEN s.Salesperson
                WHEN 'Customer_Name' THEN s.Customer_Name
                WHEN 'City' THEN s.City
                WHEN 'State' THEN s.State
                WHEN 'Spice_Name' THEN s.Spice_Name
                WHEN 'Category' THEN s.Category
                WHEN 'Quantity_KG' THEN s.Quantity_KG
                WHEN 'Price_Per_KG' THEN s.Price_Per_KG
                WHEN 'Total_Amount' THEN s.Total_Amount
                WHEN 'Cost_Per_KG' THEN s.Cost_Per_KG
                WHEN 'Profit' THEN s.Profit
            END,
            '\r', ''
        ) AS column_value
    FROM stg_masala_orders AS s
    CROSS JOIN field_names AS f
),
normalized AS (
    SELECT fields.*,
           REGEXP_REPLACE(column_value, '^[[:space:]]+|[[:space:]]+$', '') AS trimmed_value
    FROM fields
),
classified AS (
    SELECT normalized.*,
           CASE
               WHEN column_value IS NULL THEN 'Missing value (SQL NULL)'
               WHEN CHAR_LENGTH(trimmed_value) = 0 THEN 'Missing value (blank or whitespace only)'
               WHEN UPPER(trimmed_value) COLLATE utf8mb4_bin IN ('NULL', 'N/A')
                   THEN 'Missing value (placeholder)'
           END AS missing_reason,
           CASE
               WHEN field_type = 'date' AND CHAR_LENGTH(column_value) = 10 THEN
                   CASE
                       WHEN REGEXP_LIKE(column_value, '^[0-9]{2}-[0-9]{2}-[0-9]{4}$') THEN 'DMY'
                       WHEN REGEXP_LIKE(column_value, '^[0-9]{2}/[0-9]{2}/[0-9]{4}$') THEN 'MDY'
                   END
           END AS date_format,
           CASE WHEN field_type = 'numeric' THEN
               REGEXP_LIKE(trimmed_value, '^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?$')
           END AS is_numeric
    FROM normalized
),
date_parts AS (
    SELECT classified.*,
           CASE WHEN date_format IS NOT NULL THEN CAST(RIGHT(column_value, 4) AS UNSIGNED) END AS date_year,
           CASE date_format
               WHEN 'DMY' THEN CAST(SUBSTRING(column_value, 4, 2) AS UNSIGNED)
               WHEN 'MDY' THEN CAST(LEFT(column_value, 2) AS UNSIGNED)
           END AS date_month,
           CASE date_format
               WHEN 'DMY' THEN CAST(LEFT(column_value, 2) AS UNSIGNED)
               WHEN 'MDY' THEN CAST(SUBSTRING(column_value, 4, 2) AS UNSIGNED)
           END AS date_day
    FROM classified
),
issues AS (
    SELECT Order_ID, column_name, column_value, missing_reason AS issue_reason
    FROM date_parts WHERE missing_reason IS NOT NULL

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Leading space'
    FROM date_parts WHERE field_type <> 'numeric' AND LEFT(column_value, 1) = ' '

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Trailing space'
    FROM date_parts WHERE field_type <> 'numeric' AND RIGHT(column_value, 1) = ' '

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Repeated spaces'
    FROM date_parts WHERE field_type <> 'numeric' AND LOCATE('  ', column_value) > 0

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Invalid category'
    FROM date_parts
    WHERE column_name = 'Category' AND missing_reason IS NULL
      AND (column_value COLLATE utf8mb4_bin NOT IN ('Ground Spices', 'Whole Spices', 'Spice Blends')
           OR CHAR_LENGTH(column_value) <> CHAR_LENGTH(RTRIM(column_value)))

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Non-numeric value'
    FROM date_parts WHERE missing_reason IS NULL AND is_numeric = 0

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Negative number'
    FROM date_parts
    WHERE is_numeric = 1 AND LEFT(trimmed_value, 1) = '-'
      AND REGEXP_LIKE(SUBSTRING_INDEX(LOWER(trimmed_value), 'e', 1), '[1-9]')

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Invalid date format (expected DD-MM-YYYY or MM/DD/YYYY)'
    FROM date_parts WHERE field_type = 'date' AND missing_reason IS NULL AND date_format IS NULL

    UNION ALL
    SELECT Order_ID, column_name, column_value, 'Invalid calendar date'
    FROM date_parts
    WHERE date_format IS NOT NULL
      AND (date_year = 0 OR date_month NOT BETWEEN 1 AND 12
           OR date_day NOT BETWEEN 1 AND
               CASE
                   WHEN date_month IN (4, 6, 9, 11) THEN 30
                   WHEN date_month = 2 THEN
                       CASE
                           WHEN MOD(date_year, 400) = 0
                             OR (MOD(date_year, 4) = 0 AND MOD(date_year, 100) <> 0) THEN 29
                           ELSE 28
                       END
                   ELSE 31
               END)
)
SELECT Order_ID, column_name, column_value, issue_reason
FROM issues
ORDER BY Order_ID, column_name, issue_reason;
