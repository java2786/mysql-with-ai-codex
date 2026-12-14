# MySQL with AI — Messy Data Auditing, Cleaning & Business Analysis (MySQL 8.4 + OpenAI Codex)

A hands-on project demonstrating how to pair **MySQL 8.4** with **OpenAI Codex** to audit messy business data, catch real SQL edge cases, build a clean analytical table, and answer core business questions—without needing a dedicated database team.

## Who This Is For
* **Working Developers & Analysts:** Automate repetitive data-quality checks, spot silent SQL traps, and speed up query drafting while keeping human review in the loop.
* **Small Business Owners & Non-DBA Teams:** Extract reliable sales, city, and product insights from raw exports without memorizing complex SQL syntax.
* **Students & Job Seekers:** Bridge the gap between textbook SQL queries and real-world dirty data.

## Dataset: Mumbai Masala Market (`masala_market.csv`)
Contains **50 wholesale spice orders** across Maharashtra with 13 columns (`Order_ID`, `Date`, `Salesperson`, `Customer_Name`, `City`, `State`, `Spice_Name`, `Category`, `Quantity_KG`, `Price_Per_KG`, `Total_Amount`, `Cost_Per_KG`, `Profit`) and intentional real-world anomalies:
* Missing/blank fields and `'NULL'` / `'N/A'` placeholders
* Extra whitespace (`'  pune '`, `'Sunita  Singh'`) and category typos (`'Ground Spicess'`)
* Non-numeric/corrupted values (`'ERR#600'`), negative pricing (`-400`), and invalid dates (`'2024-99-15'`)

## Repository Structure
* `masala_market.csv` — Raw 50-row dataset used for the walkthrough
* `mysql_runbook.md` — Step-by-step execution guide and copy-paste Codex prompts (`Prompt 1` to `Prompt 6`)
* `01_create_and_load.sql` — Creates `masala_ai_demo` and loads `stg_masala_orders` (`VARCHAR(100)` staging table)
* `02_audit_dirty_data.sql` — Flags missing values, whitespace, invalid categories, numeric issues, and bad dates
* `03_bad_query_demo.sql` — Demonstrates what goes wrong when querying uncleaned data
* `04_clean_table.sql` — Builds `clean_masala_orders` with typed columns and standardized values
* `05_business_analysis.sql` — Answers the 4 core business questions (top spices, top cities, salesperson comparison, and monthly trends)

## Quick Start (Docker MySQL 8.4 + Codex)

1. Start the MySQL 8.4 container with your project folder mounted to `/workspace`:
   ```bash
   docker rm -f mysqldb
   docker run -e MYSQL_ROOT_PASSWORD='root' \
     -p 3306:3306 \
     -v "$HOME/mysql/vol:/var/lib/mysql" \
     -v "$(pwd):/workspace" \
     --name mysqldb -d mysql:8.4
   ```

2. Open Codex in your project directory to inspect and generate/refine scripts:
   ```bash
   codex
   ```

3. Run the generated SQL scripts inside MySQL:
   ```bash
   docker exec -it mysqldb mysql -uroot -proot
   ```
   ```sql
   SOURCE /workspace/01_create_and_load.sql;
   SOURCE /workspace/02_audit_dirty_data.sql;
   SOURCE /workspace/03_bad_query_demo.sql;
   SOURCE /workspace/04_clean_table.sql;
   SOURCE /workspace/05_business_analysis.sql;
   ```

## Key Edge Cases Covered
* **Split & blank cities:** `'  pune '` and blank city rows skew naive `GROUP BY City` totals.
* **Silent coercion on dirty strings:** Non-numeric strings like `'ERR#600'` or `'NULL'` behave differently under text sorting vs. numeric aggregations.
* **Negative unit prices:** Rows like `MM045` (`Price_Per_KG = -400`) require validation and careful handling.
* **Invalid dates:** Malformed dates like `'2024-99-15'` must be caught before monthly trend grouping.

## YouTube Walkthrough & Full Playlist Feedback
Watch the full walkthrough on YouTube (Jaivik Maulik) and check `mysql_runbook.md` for the exact prompts. If you want a full step-by-step **MySQL with AI** playlist, leave a comment on the video!
