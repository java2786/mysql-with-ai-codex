USE masala_ai_demo;

DROP TABLE IF EXISTS clean_masala_orders;
CREATE TABLE clean_masala_orders (
    `Order_ID` VARCHAR(100),
    `Date` DATE,
    `Salesperson` VARCHAR(100),
    `Customer_Name` VARCHAR(100),
    `City` VARCHAR(100),
    `State` VARCHAR(100),
    `Spice_Name` VARCHAR(100),
    `Category` VARCHAR(100),
    `Quantity_KG` INT,
    `Price_Per_KG` DECIMAL(10,2),
    `Total_Amount` DECIMAL(10,2),
    `Cost_Per_KG` DECIMAL(10,2),
    `Profit` DECIMAL(10,2)
) DEFAULT CHARACTER SET utf8mb4;

INSERT INTO clean_masala_orders (
    `Order_ID`, `Date`, `Salesperson`, `Customer_Name`, `City`, `State`, `Spice_Name`, `Category`, `Quantity_KG`, `Price_Per_KG`, `Total_Amount`, `Cost_Per_KG`, `Profit`
)
WITH normalized AS (
    SELECT
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Order_ID`, '\r', ''), '\n', ''), ' +', ' ')) AS `Order_ID`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Date`, '\r', ''), '\n', ''), ' +', ' ')) AS `Date`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Salesperson`, '\r', ''), '\n', ''), ' +', ' ')) AS `Salesperson`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Customer_Name`, '\r', ''), '\n', ''), ' +', ' ')) AS `Customer_Name`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`City`, '\r', ''), '\n', ''), ' +', ' ')) AS `City`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`State`, '\r', ''), '\n', ''), ' +', ' ')) AS `State`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Spice_Name`, '\r', ''), '\n', ''), ' +', ' ')) AS `Spice_Name`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Category`, '\r', ''), '\n', ''), ' +', ' ')) AS `Category`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Quantity_KG`, '\r', ''), '\n', ''), ' +', ' ')) AS `Quantity_KG`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Price_Per_KG`, '\r', ''), '\n', ''), ' +', ' ')) AS `Price_Per_KG`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Total_Amount`, '\r', ''), '\n', ''), ' +', ' ')) AS `Total_Amount`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Cost_Per_KG`, '\r', ''), '\n', ''), ' +', ' ')) AS `Cost_Per_KG`,
        TRIM(REGEXP_REPLACE(REPLACE(REPLACE(`Profit`, '\r', ''), '\n', ''), ' +', ' ')) AS `Profit`
    FROM stg_masala_orders
),
prepared AS (
    SELECT
        CASE WHEN UPPER(`Order_ID`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `Order_ID` END AS `Order_ID`,
        CASE WHEN UPPER(`Salesperson`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `Salesperson` END AS `Salesperson`,
        CASE WHEN UPPER(`Customer_Name`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `Customer_Name` END AS `Customer_Name`,
        CASE WHEN UPPER(`City`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `City` END AS `City`,
        CASE WHEN UPPER(`State`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `State` END AS `State`,
        CASE WHEN UPPER(`Spice_Name`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `Spice_Name` END AS `Spice_Name`,
        CASE WHEN UPPER(`Category`) IN ('', 'NULL', 'N/A') THEN NULL ELSE `Category` END AS `Category`,
        CASE
            WHEN CHAR_LENGTH(`Date`) = 10 AND REGEXP_LIKE(`Date`, '^[0-9]{2}-[0-9]{2}-[0-9]{4}$')
                THEN CONCAT(RIGHT(`Date`, 4), '-', SUBSTRING(`Date`, 4, 2), '-', LEFT(`Date`, 2))
            WHEN CHAR_LENGTH(`Date`) = 10 AND REGEXP_LIKE(`Date`, '^[0-9]{2}/[0-9]{2}/[0-9]{4}$')
                THEN CONCAT(RIGHT(`Date`, 4), '-', LEFT(`Date`, 2), '-', SUBSTRING(`Date`, 4, 2))
        END AS iso_date,
        REGEXP_REPLACE(`Quantity_KG`, '(^|^[+-])0+(?=[0-9])', '$1') AS `Quantity_KG`,
        REGEXP_REPLACE(`Price_Per_KG`, '(^|^[+-])0+(?=[0-9])', '$1') AS `Price_Per_KG`,
        REGEXP_REPLACE(`Total_Amount`, '(^|^[+-])0+(?=[0-9])', '$1') AS `Total_Amount`,
        REGEXP_REPLACE(`Cost_Per_KG`, '(^|^[+-])0+(?=[0-9])', '$1') AS `Cost_Per_KG`,
        REGEXP_REPLACE(`Profit`, '(^|^[+-])0+(?=[0-9])', '$1') AS `Profit`
    FROM normalized
),
converted AS (
    SELECT
        Order_ID, Salesperson, Customer_Name, City, State, Spice_Name, Category,
        iso_date,
        CASE
            WHEN LEFT(iso_date, 4) BETWEEN '1000' AND '9999'
             AND SUBSTRING(iso_date, 6, 2) BETWEEN '01' AND '12'
                THEN CONCAT(LEFT(iso_date, 7), '-01')
        END AS month_start,
        CASE WHEN REGEXP_LIKE(Quantity_KG, '^[+-]?[0-9]{1,10}$')
                  AND NOT REGEXP_LIKE(Quantity_KG, '[[:space:]]')
             THEN CAST(Quantity_KG AS SIGNED) END AS quantity,
        CASE WHEN REGEXP_LIKE(`Price_Per_KG`, '^[+-]?([0-9]{1,8}([.][0-9]{0,2}0*)?|[.][0-9]{1,2}0*)$')
                      AND NOT REGEXP_LIKE(`Price_Per_KG`, '[[:space:]]')
             THEN CAST(`Price_Per_KG` AS DECIMAL(10,2)) END AS `Price_Per_KG`,
        CASE WHEN REGEXP_LIKE(`Total_Amount`, '^[+-]?([0-9]{1,8}([.][0-9]{0,2}0*)?|[.][0-9]{1,2}0*)$')
                      AND NOT REGEXP_LIKE(`Total_Amount`, '[[:space:]]')
             THEN CAST(`Total_Amount` AS DECIMAL(10,2)) END AS `Total_Amount`,
        CASE WHEN REGEXP_LIKE(`Cost_Per_KG`, '^[+-]?([0-9]{1,8}([.][0-9]{0,2}0*)?|[.][0-9]{1,2}0*)$')
                      AND NOT REGEXP_LIKE(`Cost_Per_KG`, '[[:space:]]')
             THEN CAST(`Cost_Per_KG` AS DECIMAL(10,2)) END AS `Cost_Per_KG`,
        CASE WHEN REGEXP_LIKE(`Profit`, '^[+-]?([0-9]{1,8}([.][0-9]{0,2}0*)?|[.][0-9]{1,2}0*)$')
                      AND NOT REGEXP_LIKE(`Profit`, '[[:space:]]')
             THEN CAST(`Profit` AS DECIMAL(10,2)) END AS `Profit`
    FROM prepared
),
validated AS (
    SELECT
        converted.*,
        CASE WHEN quantity BETWEEN -2147483648 AND 2147483647 THEN quantity END AS valid_quantity
    FROM converted
)
SELECT
    Order_ID,
    CASE
        WHEN RIGHT(iso_date, 2) BETWEEN '01' AND RIGHT(LAST_DAY(month_start), 2)
            THEN STR_TO_DATE(iso_date, '%Y-%m-%d')
    END AS `Date`,
    Salesperson,
    Customer_Name,
    CONCAT(UPPER(LEFT(City, 1)), LOWER(SUBSTRING(City, 2))) AS City,
    State,
    Spice_Name,
    CASE WHEN LOWER(Category) = 'ground spicess' THEN 'Ground Spices' ELSE Category END AS Category,
    valid_quantity AS Quantity_KG,
    CASE
        WHEN Price_Per_KG < 0 AND Total_Amount = valid_quantity * ABS(Price_Per_KG)
            THEN ABS(Price_Per_KG)
        ELSE Price_Per_KG
    END AS Price_Per_KG,
    Total_Amount,
    Cost_Per_KG,
    Profit
FROM validated;
