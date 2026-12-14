CREATE DATABASE IF NOT EXISTS masala_ai_demo CHARACTER SET utf8mb4;
USE masala_ai_demo;

DROP TABLE IF EXISTS stg_masala_orders;
CREATE TABLE stg_masala_orders (
    `Order_ID` VARCHAR(100),
    `Date` VARCHAR(100),
    `Salesperson` VARCHAR(100),
    `Customer_Name` VARCHAR(100),
    `City` VARCHAR(100),
    `State` VARCHAR(100),
    `Spice_Name` VARCHAR(100),
    `Category` VARCHAR(100),
    `Quantity_KG` VARCHAR(100),
    `Price_Per_KG` VARCHAR(100),
    `Total_Amount` VARCHAR(100),
    `Cost_Per_KG` VARCHAR(100),
    `Profit` VARCHAR(100)
);

INSERT INTO stg_masala_orders VALUES ('MM001', '15-01-2024', 'Priya Patel', 'Taj Restaurant', 'Mumbai', 'Maharashtra', 'Turmeric Powder', 'Ground Spices', '25', '180', '4500', '120', '1500');
INSERT INTO stg_masala_orders VALUES ('MM002', '16-01-2024', 'Amit Kumar', 'Spice Garden Cafe', 'Pune', 'Maharashtra', 'Red Chili Powder', 'Ground Spices', '15', '220', '3300', '150', '1050');
INSERT INTO stg_masala_orders VALUES ('MM003', '18-01-2024', 'Sunita Singh', 'Royal Kitchen', 'Mumbai', 'Maharashtra', 'Garam Masala', 'Spice Blends', '10', '450', '4500', '300', '1500');
INSERT INTO stg_masala_orders VALUES ('MM004', '20-01-2024', 'Priya Patel', 'Maharaja Dhaba', 'Nashik', 'Maharashtra', 'Cumin Seeds', 'Whole Spices', '30', '160', '4800', '110', '1500');
INSERT INTO stg_masala_orders VALUES ('MM005', '22-01-2024', 'Ramesh Gupta', 'Bombay Bites', 'Mumbai', 'Maharashtra', 'Coriander Powder', 'Ground Spices', '20', '140', '2800', '95', '900');
INSERT INTO stg_masala_orders VALUES ('MM006', '25-01-2024', 'Amit Kumar', '', 'Pune', 'Maharashtra', 'Black Pepper', 'Whole Spices', '5', '800', '4000', '600', '1000');
INSERT INTO stg_masala_orders VALUES ('MM007', '28-01-2024', 'Sunita Singh', 'Krishna Cafe', 'Nagpur', 'Maharashtra', 'Cardamom', 'Whole Spices', '2', '2500', '5000', '2000', '1000');
INSERT INTO stg_masala_orders VALUES ('MM008', '02-02-2024', 'Priya Patel', 'Golden Spoon', 'Mumbai', 'Maharashtra', 'Turmeric Powder', 'Ground Spices', '35', '180', '6300', '120', '2100');
INSERT INTO stg_masala_orders VALUES ('MM009', '05-02-2024', 'Ramesh Gupta', 'Pune Palace', 'Pune', 'NULL', 'Biryani Masala', 'Spice Blends', '12', '380', '4560', '250', '1560');
INSERT INTO stg_masala_orders VALUES ('MM010', '08-02-2024', 'Amit Kumar', 'Marathi Mandir', 'Pune', 'Maharashtra', 'Red Chili Powder', 'Ground Spices', '28', '220', '6160', '150', '1960');
INSERT INTO stg_masala_orders VALUES ('MM011', '12-02-2024', 'Sunita Singh', 'Deccan Delights', '  pune ', 'Maharashtra', 'Mustard Seeds', 'Whole Spices', '18', '120', '2160', '80', '720');
INSERT INTO stg_masala_orders VALUES ('MM012', '15-02-2024', 'Priya Patel', 'Mumbai Masala', 'Mumbai', 'Maharashtra', 'Garam Masala', 'Spice Blends', '8', '450', '3600', '300', '1200');
INSERT INTO stg_masala_orders VALUES ('MM013', '18-02-2024', 'Ramesh Gupta', 'Nashik Nosh', 'Nashik', 'Maharashtra', 'Cumin Seeds', 'Whole Spices', '25', '160', '4000', '110', '1250');
INSERT INTO stg_masala_orders VALUES ('MM014', '22-02-2024', 'Amit Kumar', 'Spicy Affairs', '', 'Maharashtra', 'Black Pepper', 'Whole Spices', '7', '800', '5600', '600', '1400');
INSERT INTO stg_masala_orders VALUES ('MM015', '25-02-2024', 'Sunita Singh', 'Royal Kitchen', 'Mumbai', 'Maharashtra', 'Cinnamon Sticks', 'Whole Spices', '3', '1200', '3600', '900', '900');
INSERT INTO stg_masala_orders VALUES ('MM016', '01-03-2024', 'Priya Patel', 'Aurangabad Eats', 'Aurangabad', 'Maharashtra', 'Turmeric Powder', 'Ground Spices', '40', '180', '7200', '120', '2400');
INSERT INTO stg_masala_orders VALUES ('MM017', '05-03-2024', 'Ramesh Gupta', 'Kolhapur Kitchen', 'Kolhapur', 'Maharashtra', 'Kolhapuri Masala', 'Spice Blends', '15', '350', '5250', '220', '1950');
INSERT INTO stg_masala_orders VALUES ('MM018', '08-03-2024', 'Amit Kumar', 'Solapur Spices', 'Solapur', 'Maharashtra', 'Red Chili Powder', 'Ground Spices', '22', '220', '4840', '150', '1540');
INSERT INTO stg_masala_orders VALUES ('MM019', '12-03-2024', 'Sunita Singh', 'Nagpur Nights', 'Nagpur', 'Maharashtra', 'Orange Peel Powder', 'Ground Spicess', '8', '300', '2400', '200', '800');
INSERT INTO stg_masala_orders VALUES ('MM020', '15-03-2024', 'Priya Patel', 'Mumbai Central', 'Mumbai', 'Maharashtra', 'Chat Masala', 'Spice Blends', '20', '280', '5600', '180', '2000');
INSERT INTO stg_masala_orders VALUES ('MM021', '18-03-2024', 'Ramesh Gupta', 'Dhule Dining', 'Dhule', 'Maharashtra', 'Coriander Seeds', 'Whole Spices', '32', '130', '4160', '90', '1280');
INSERT INTO stg_masala_orders VALUES ('MM022', '22-03-2024', 'Amit Kumar', 'Pune Express', 'Pune', 'Maharashtra', 'Fennel Seeds', 'Whole Spices', '14', '200', '2800', '', '840');
INSERT INTO stg_masala_orders VALUES ('MM023', '25-03-2024', 'Sunita Singh', 'Latur Lunch', 'Latur', 'Maharashtra', 'Fenugreek Seeds', 'Whole Spices', '10', '180', '1800', '120', '600');
INSERT INTO stg_masala_orders VALUES ('MM024', '28-03-2024', 'Priya Patel', 'Thane Tiffin', 'Thane', 'Maharashtra', 'Sambhar Masala', 'Spice Blends', '18', '320', '5760', '200', '2160');
INSERT INTO stg_masala_orders VALUES ('MM025', '02-04-2024', 'Ramesh Gupta', 'Sangli Sweets', 'Sangli', 'Maharashtra', 'Turmeric Powder', 'Ground Spices', '30', '180', '5400', '120', '1800');
INSERT INTO stg_masala_orders VALUES ('MM026', '05-04-2024', 'Amit Kumar', 'Satara Snacks', 'Satara', 'Maharashtra', 'Red Chili Powder', 'Ground Spices', '26', '220', '5720', '150', '1820');
INSERT INTO stg_masala_orders VALUES ('MM027', '08-04-2024', 'Sunita  Singh', 'Ahmednagar Appetite', 'Ahmednagar', 'Maharashtra', 'Cumin Seeds', 'Whole Spices', '35', '160', '5600', '110', '1750');
INSERT INTO stg_masala_orders VALUES ('MM028', '12-04-2024', 'Priya Patel', 'Beed Bites', 'Beed', 'Maharashtra', 'Black Mustard Seeds', 'Whole Spices', '12', '150', '1800', '100', '600');
INSERT INTO stg_masala_orders VALUES ('MM029', '15-04-2024', 'Ramesh Gupta', 'N/A', 'Jalgaon', 'Maharashtra', 'Banana Powder', 'Ground Spices', '6', '400', '2400', '280', '720');
INSERT INTO stg_masala_orders VALUES ('MM030', '18-04-2024', 'Amit Kumar', 'Akola Appetite', 'Akola', 'Maharashtra', 'Garam Masala', 'Spice Blends', '14', '450', '6300', '300', '2100');
INSERT INTO stg_masala_orders VALUES ('MM031', '22-04-2024', 'Sunita Singh', 'Wardha Wonders', 'Wardha', 'Maharashtra', 'Bay Leaves', 'Whole Spices', '4', '600', '2400', '450', 'ERR#600');
INSERT INTO stg_masala_orders VALUES ('MM032', '25-04-2024', 'Priya Patel', 'Yavatmal Yummy', 'Yavatmal', 'Maharashtra', 'Star Anise', 'Whole Spices', '2', '1000', '2000', '750', '500');
INSERT INTO stg_masala_orders VALUES ('MM033', '28-04-2024', 'Ramesh Gupta', 'Buldhana Bites', 'Buldhana', 'Maharashtra', 'Asafoetida', '', '1', '3000', '3000', '2200', '800');
INSERT INTO stg_masala_orders VALUES ('MM034', '02-05-2024', 'Amit Kumar', 'Washim Wok', 'Washim', 'Maharashtra', 'Turmeric Powder', 'Ground Spices', '28', '180', '5040', '120', '1680');
INSERT INTO stg_masala_orders VALUES ('MM035', '05-05-2024', 'Sunita Singh', 'Hingoli Kitchen', 'Hingoli', 'Maharashtra', 'Red Chili Powder', 'Ground Spices', '24', '220', '5280', '150', '1680');
INSERT INTO stg_masala_orders VALUES ('MM036', '08-05-2024', 'Priya Patel', 'Nanded Nosh', 'Nanded', 'Maharashtra', 'Pav Bhaji Masala', 'Spice Blends', '16', '300', '4800', '190', '1760');
INSERT INTO stg_masala_orders VALUES ('MM037', '12-05-2024', 'Ramesh Gupta', 'Parbhani Palace', 'Parbhani', 'Maharashtra', 'Coriander Powder', 'Ground Spices', '22', '140', '3080', '95', '990');
INSERT INTO stg_masala_orders VALUES ('MM038', '15-05-2024', 'Amit Kumar', 'Jalna Journey', 'Jalna', 'Maharashtra', 'Cumin Powder', 'Ground Spices', '19', '190', 'NULL', '130', '1140');
INSERT INTO stg_masala_orders VALUES ('MM039', '18-05-2024', 'Sunita Singh', 'Osmanabad Organic', 'Osmanabad', 'Maharashtra', 'Black Pepper', 'Whole Spices', '6', '800', '4800', '600', '1200');
INSERT INTO stg_masala_orders VALUES ('MM040', '22-05-2024', 'Priya Patel', 'Solapur Supreme', 'Solapur', 'Maharashtra', 'Cloves', 'Whole Spices', '3', '1500', '4500', '1200', '900');
INSERT INTO stg_masala_orders VALUES ('MM041', '25-05-2024', 'Ramesh Gupta', 'Pune Premium', 'Pune', 'Maharashtra', 'Nutmeg', 'Whole Spices', '1', '2000', '2000', '1500', '500');
INSERT INTO stg_masala_orders VALUES ('MM042', '28-05-2024', 'Amit Kumar', 'Mumbai Magic', 'Mumbai', 'Maharashtra', 'Mace', 'Whole Spices', '', '2500', '2500', '2000', '500');
INSERT INTO stg_masala_orders VALUES ('MM043', '02-06-2024', 'Sunita Singh', 'Nashik Natural', 'Nashik', 'Maharashtra', 'Curry Leaves Powder', 'Ground Spices', '10', '250', '2500', '180', '700');
INSERT INTO stg_masala_orders VALUES ('MM044', '05-06-2024', 'Priya Patel', 'Aurangabad Aroma', 'Aurangabad', 'Maharashtra', 'Rajma Masala', 'Spice Blends', '13', '280', '3640', '180', '1300');
INSERT INTO stg_masala_orders VALUES ('MM045', '08-06-2024', 'Ramesh Gupta', 'Kolhapur Kraft', 'Kolhapur', 'Maharashtra', 'Meat Masala', 'Spice Blends', '11', '-400', '4400', '260', '1540');
INSERT INTO stg_masala_orders VALUES ('MM046', '12-06-2024', 'Amit Kumar', 'Nagpur Nouvelle', 'Nagpur', 'Maharashtra', 'Fish Masala', 'Spice Blends', '9', '380', '3420', '240', '1260');
INSERT INTO stg_masala_orders VALUES ('MM047', '2024-99-15', 'Sunita Singh', 'Thane Taste', 'Thane', 'Maharashtra', 'Chicken Masala', 'Spice Blends', '17', '360', '6120', '230', '2210');
INSERT INTO stg_masala_orders VALUES ('MM048', '18-06-2024', 'Priya Patel', 'Mumbai Modern', 'Mumbai', 'Maharashtra', 'Kitchen King Masala', 'Spice Blends', '21', '320', '6720', '200', '2520');
INSERT INTO stg_masala_orders VALUES ('MM049', '22-06-2024', 'Ramesh Gupta', 'Pune Perfect', 'Pune', 'Maharashtra', 'Chana Masala', 'Spice Blends', '14', '290', '4060', '185', '1470');
INSERT INTO stg_masala_orders VALUES ('MM050', '25-06-2024', 'Amit Kumar', 'Final Order Cafe', 'Mumbai', 'Maharashtra', 'Mixed Spice Powder', 'Spice Blends', '25', '240', '6000', '160', '2000');
