-- CREATING A DATABASE Space_Mission_Telemetry_Log

CREATE DATABASE Space_Mission_Telemetry_Log;

USE  Space_Mission_Telemetry_Log;

-- CREATING A TABLE Missions

CREATE TABLE Missions (
mission_id INT PRIMARY KEY AUTO_INCREMENT,
mission_name VARCHAR(100) NOT NULL UNIQUE,
launch_date DATE NOT NULL,
status VARCHAR(30) CHECK (status IN ('Planned', 'Active', 'Completed', 'Failed'))
);

-- To see the structure of the table 
DESC Missions;

-- DDL QUERIES ON TABLE Missions 
-- ALTER COMMANDS 

-- 1. Adding a column 
ALTER TABLE Missions
ADD mission_duration_days INT;
DESC Missions;
 
 -- 2. Modifying a column (New datatype)
 ALTER TABLE Missions
 MODIFY mission_duration_days TINYINT;
 DESC Missions;
 
 -- 3. Renameing a column
 ALTER TABLE Missions
 RENAME COLUMN mission_duration_days TO duration_days;
 DESC Missions;
 
-- INSERTING VALUES IN TABLE MISSIONS 

INSERT INTO Missions (mission_name, launch_date, status) VALUES 
('Chandrayaan-3', '2023-07-14', 'Completed'),
('Mangalyaan', '2013-11-05', 'Completed'),
('Artemis I', '2022-11-16', 'Completed'),
('Voyager 1', '1977-09-05', 'Active'),
('James Webb Telescope', '2021-12-25', 'Active'),
('Apollo 11', '1969-07-16', 'Completed'),
('Hubble Telescope', '1990-04-24', 'Active'),
('Parker Solar Probe', '2018-08-12', 'Active'),
('New Horizons', '2006-01-19', 'Active'),
('Tiangong Station', '2021-04-29', 'Active');

-- To see the data/rows in the table
SELECT * FROM Missions;

-- DML QUERIES ON Mssion Table 

-- UPDATE COMMANDS 
 
 -- 1. Update the status of the mission 'Voyager 1' to 'Completed'.
 
 UPDATE Missions
 SET status = 'Completed'
 WHERE mission_name = 'Voyager 1';
 
 -- 2. Update the status of all missions launched before the year 2000 to 'Completed'.
 
 UPDATE Missions
 SET status = 'Completed'
 WHERE launch_date < '2002-01-01';
 
 -- OFF THE SAFE MODE
SET SQL_SAFE_UPDATES = 0;

-- 3. Change launch_date AND status for 'Artemis I'. (using 2 SET conditions and 1 where)

UPDATE Missions 
SET launch_date = '2022-12-16', status = 'Active'
WHERE mission_name = 'Artemis I';

-- 4. Change the status of 'Tiangong Station' to 'Completed' only if its current status is 'Active'.(using 1 SET condition and 2 WHERE)

UPDATE Missions
SET status = 'Completed'
WHERE mission_name = 'Tiangong Station' AND status = 'Active';

-- DELETE COMMAND USING WHERE

DELETE FROM Missions
WHERE mission_name = 'Apollo 11';

-- CREATING A TABLE Spacecrafts

CREATE TABLE Spacecrafts (
spacecraft_id INT PRIMARY KEY,
spacecraft_name VARCHAR(100) NOT NULL,
manufacturer VARCHAR(100),
launch_mass_kg INT CHECK (launch_mass_kg > 0),
power_source VARCHAR(50),
mission_id INT,
CONSTRAINT fk_mission_id FOREIGN KEY (mission_id) REFERENCES Missions(mission_id)
);

-- To see the structure of the table 
DESC spacecrafts;

-- INSERTING VALUES IN TABLE Spacecrafts 

INSERT INTO Spacecrafts VALUES
(1,'Vikram Lander','ISRO',3900,'Solar',1),
(2,'Pragyan Rover','ISRO',27,'Solar',1),
(3,'Mangalyaan Orbiter','ISRO',1337,'Solar',2),
(4,'Orion Capsule','NASA',26000,'Fuel Cell',3),
(5,'Voyager Probe','NASA',825,'RTG',4),
(6,'JWST Telescope','NASA',6200,'Solar',5),
(7,'Apollo Command Module','NASA',28800,'Fuel',6),
(8,'Hubble Telescope','NASA',11110,'Solar',7),
(9,'Parker Probe','NASA',685,'Solar',8),
(10,'Tiangong Core Module','CNSA',22500,'Solar',10);

-- SELECT QUERIES 

-- 1. To see all reocrds/data/rows in the table
SELECT * FROM Spacecrafts;

-- 2. Display only Spacecraft name and manufacturer of spacecrafts
SELECT spacecraft_name,manufacturer FROM spacecrafts;

-- SELECT WITH COMPARISION OPERATOR

-- 1. Select spacecrafts with launch mass greater than 500 kg

SELECT * FROM Spacecrafts
WHERE launch_mass_kg < 500;

-- 2. Display all spacecrafts which are above 6000 kg

SELECT * FROM spacecrafts
WHERE launch_mass_kg > 6000;

-- 3. Select spacecrafts whose manufacturer is ISRO

SELECT spacecraft_name
FROM Spacecrafts
WHERE manufacturer = 'ISRO';

-- 4. Select spacecrafts with mass not equal to 825 kg

SELECT * FROM Spacecrafts
WHERE launch_mass_kg <> 825;

-- SELECT WITH LOGICAL OPERATOR 

-- 1. Display Spacecrafts powered by Solar AND manufactured by NASA(satisfy both conditions)

SELECT spacecraft_name, manufacturer, power_source FROM Spacecrafts
WHERE power_source = 'Solar' AND manufacturer = 'NASA';

-- 2. Display Spacecrafts manufactured by ISRO OR CNSA (if any condition is right row is selected)

SELECT spacecraft_name, manufacturer FROM Spacecrafts
WHERE manufacturer = 'ISRO' OR manufacturer = 'CNSA';

-- 3. Display Spacecrafts manufactured by ISRO OR CNSA Using IN operator 

 SELECT spacecraft_name, manufacturer FROM Spacecrafts
WHERE manufacturer IN ('ISRO','CNSA');

-- 4. Retrive Spacecrafts with mass BETWEEN 5000 and 20000 kg

SELECT spacecraft_name, launch_mass_kg FROM Spacecrafts
WHERE launch_mass_kg BETWEEN 5000 AND 20000;

-- 5. Retrive Spacecrafts with mass NOT BETWEEN 1000 and 10000 kg

SELECT spacecraft_name, launch_mass_kg FROM Spacecrafts
WHERE launch_mass_kg NOT BETWEEN 1000 AND 10000;

-- 6. Display Spacecrafts where mission_id NOT IN (1, 2, 3)

SELECT spacecraft_name, mission_id FROM Spacecrafts
WHERE mission_id NOT IN (1, 2, 3);

--  CREATING A TABLE Sensors

CREATE TABLE Sensors (
    sensor_id INT PRIMARY KEY,
    sensor_name VARCHAR(100),
    sensor_type VARCHAR(50),
    spacecraft_id INT,
   CONSTRAINT fk_spacecraft_id FOREIGN KEY (spacecraft_id) REFERENCES Spacecrafts(spacecraft_id)
);

-- INSERTING VALUES IN TABLE Sensors 

INSERT INTO Sensors VALUES 
(1,'Thermal Sensor','Temperature',1),
(2,'Motion Sensor','Motion',2),
(3,'Fuel Pressure Sensor','Pressure',3),
(4,'Cabin Temp Sensor','Temperature',4),
(5,'Radiation Sensor','Radiation',5),
(6,'Mirror Alignment Sensor','Optical',6),
(7,'Oxygen Level Sensor','Gas',7),
(8,'Star Tracker','Navigation',8),
(9,'Heat Shield Sensor','Temperature',9),
(10,'Power Output Sensor','Electrical',10);

-- LIKE OPERATORS (WILDCARD OPERATORS)

-- 1. Find sensors whose names start with the letter 'T'.

SELECT * FROM Sensors
WHERE sensor_name LIKE 'T%';

-- 2. Find sensors with names ending in 'Sensor'.

SELECT * FROM Sensors
WHERE sensor_name LIKE '%Sensor';

-- 3. Find sensors whose names contain the word 'Level'.

SELECT * FROM Sensors
WHERE sensor_name LIKE '%Level%';
 
 -- 4. Find sensors whose names have 'a' as the second character.
 
SELECT * FROM Sensors
WHERE sensor_name LIKE '_a%';

-- ORDER BY CLAUSE 

-- 1. Sort sensors by spacecraft_id Ascending order.

SELECT * FROM Sensors
ORDER BY spacecraft_id;

-- 2. Order sensors by spacecraft_id descending.

SELECT * FROM Sensors
ORDER BY spacecraft_id DESC;

-- 3.Show sensors ordered by sensor_type descending.

SELECT * FROM Sensors
ORDER BY sensor_type DESC;

-- 4. Order sensors by length of the sensor_name (shortest to longest).

SELECT * FROM Sensors
ORDER BY LENGTH(sensor_name) ASC;

-- DISTINCT KEYWORD

-- 1. Get all unique sensor types
-- What are the distinct sensor types used in all spacecrafts?

SELECT DISTINCT sensor_type 
FROM Sensors;

-- 2. Get all distinct sensor names
-- List all unique sensor names without repetition.

SELECT DISTINCT sensor_name 
FROM Sensors;

-- 	LIMIT KEYWORD

-- Get first 5 sensor records

SELECT * FROM Sensors
LIMIT 5;

-- LIMIT WITH ORDER BY 

-- 1. Show top 3 sensors alphabetically by name

SELECT * FROM Sensors
ORDER BY sensor_name ASC LIMIT 3;

-- 2. Get the last 5 sensors by ID

SELECT * FROM Sensors
ORDER BY sensor_id DESC LIMIT 5;

-- ORDER BY WITH LIMIT AND OFFSET

-- 1. Get sensors ranked 6–10 by sensor_id

SELECT * FROM Sensors
ORDER BY sensor_id ASC
LIMIT 5 OFFSET 5;

-- 2. Skip 3 sensors and show next 4 ordered by sensor_type

SELECT * FROM Sensors
ORDER BY sensor_type ASC
LIMIT 4 OFFSET 3;

-- CREATING A TABLE Telemetry_Readings

CREATE TABLE Telemetry_Readings (
    reading_id INT PRIMARY KEY,
    sensor_id INT,
    reading_value DECIMAL(10,2),
    reading_time DATETIME,
    CONSTRAINT fk_sensor_id FOREIGN KEY (sensor_id) REFERENCES sensors(sensor_id)
);

-- INSERTING VALUES IN TABLE Telementry_Readings 

INSERT INTO Telemetry_Readings VALUES
(1,1,34.5,'2025-01-01 10:00:00'),
(2,2,12.4,'2025-01-01 10:05:00'),
(3,3,78.9,'2025-01-01 10:10:00'),
(4,4,25.6,'2025-01-01 10:15:00'),
(5,5,5.8,'2025-01-01 10:20:00'),
(6,6,98.1,'2025-01-01 10:25:00'),
(7,7,21.2,'2025-01-01 10:30:00'),
(8,8,0.98,'2025-01-01 10:35:00'),
(9,9,450.0,'2025-01-01 10:40:00'),
(10,10,89.5,'2025-01-01 10:45:00');

-- AGGREGATE FUNCTIONS 

-- 1. Find the minimum sensor reading

SELECT MIN(reading_value) AS minimum_reading FROM Telemetry_Readings;

-- 2. Find the maximum sensor reading

SELECT MAX(reading_value) AS maximum_reading FROM Telemetry_Readings;

-- 3. Calculate total of all sensor readings

SELECT SUM(reading_value) AS total_readings FROM Telemetry_Readings;

-- 4. Find the average sensor reading

SELECT AVG(reading_value) AS average_reading FROM Telemetry_Readings;

-- 5. Count total number of readings

SELECT COUNT(*) AS total_readings_count FROM Telemetry_Readings;

-- GROUP BY CLAUSE 

-- 1. Find the average reading value recorded by each sensor.

SELECT sensor_id, AVG(reading_value) AS average_reading
FROM Telemetry_Readings
GROUP BY sensor_id;

-- 2. Display the minimum and maximum reading value for each sensor.

SELECT sensor_id, MIN(reading_value) AS minimum_reading, MAX(reading_value) AS maximum_reading
FROM Telemetry_Readings
GROUP BY sensor_id;

-- GROUP BY WITH HAVING 

-- 1. Find sensors that have recorded more than one reading.

SELECT sensor_id, COUNT(*) AS reading_count
FROM Telemetry_Readings
GROUP BY sensor_id
HAVING COUNT(*) > 1;

-- 2. Find sensors whose minimum reading value is less than 10.

SELECT sensor_id, MIN(reading_value) AS min_reading
FROM Telemetry_Readings
GROUP BY sensor_id
HAVING MIN(reading_value) < 10;

-- 3. List sensors whose average reading lies between 20 and 80.

SELECT sensor_id, AVG(reading_value) AS average_reading
FROM Telemetry_Readings
GROUP BY sensor_id
HAVING AVG(reading_value) BETWEEN 20 AND 80;

-- CREATING A TABLE Anomalies

CREATE TABLE Anomalies (
    anomaly_id INT PRIMARY KEY AUTO_INCREMENT,
    reading_id INT,
    anomaly_type VARCHAR(100),
    severity VARCHAR(50) CHECK (severity IN ('Low','Medium','High')),
    detection_time DATETIME,
    CONSTRAINT fk_reading_id FOREIGN KEY (reading_id) REFERENCES Telemetry_Readings(reading_id)
);

-- INSERTING VALUES IN TABLE Anomalies 

INSERT INTO Anomalies VALUES
(1,1,'Overheat','Medium','2025-01-01 10:01'),
(2,2,'Wheel Slip','Low','2025-01-01 10:06'),
(3,3,'Fuel Drop','High','2025-01-01 10:11'),
(4,4,'Temp Variation','Low','2025-01-01 10:16'),
(5,5,'Radiation Spike','Medium','2025-01-01 10:21'),
(6,6,'Optical Drift','Low','2025-01-01 10:26'),
(7,7,'Oxygen Leak','High','2025-01-01 10:31'),
(8,8,'Navigation Error','Medium','2025-01-01 10:36'),
(9,9,'Heat Shield Stress','High','2025-01-01 10:41'),
(10,10,'Power Surge','Medium','2025-01-01 10:46');

-- JOIN 

-- A. CROSS JOIN 

-- Generate all combinations of readings and anomalies

SELECT tr.reading_id, a.anomaly_type 
FROM Telemetry_Readings tr
CROSS JOIN Anomalies a;

SELECT * FROM Telemetry_Readings,Anomalies;

SELECT * FROM Telemetry_Readings 
CROSS JOIN Anomalies;

-- B. INNER JOIN 

-- 1. Display all telemetry readings that have detected anomalies

SELECT tr.reading_id, tr.sensor_id, tr.reading_value, a.anomaly_type, a.severity
FROM Telemetry_Readings tr
INNER JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 2. List high severity anomalies with their reading values

SELECT tr.reading_value, a.anomaly_type, a.severity
FROM Telemetry_Readings tr
INNER JOIN Anomalies a
ON tr.reading_id = a.reading_id
WHERE a.severity = 'High';

-- LEFT JOIN 

-- 1. Display all telemetry readings and anamoly type 

SELECT tr.reading_id, tr.reading_value, a.anomaly_type
FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 2. Fetch all records from Telemrntry readings along with anomalies 

SELECT * FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 3. Show sensors with anomaly severity

SELECT tr.sensor_id, a.severity
FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id;
 
 -- 4. Show sensors with high anomaly severity
 
 SELECT tr.sensor_id, a.severity
FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id
WHERE severity = "High";

-- RIGHT JOIN 

-- 1. Display all anomalies with telemetry details

SELECT tr.sensor_id, tr.reading_value, a.anomaly_type
FROM Telemetry_Readings tr
RIGHT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 2. Display anomaly detection time with readings

SELECT tr.reading_time, a.detection_time, a.anomaly_type
FROM Telemetry_Readings tr
RIGHT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- SELF JOIN 

-- Find sensors whose reading value is higher than another sensor’s reading.

SELECT 
    t1.sensor_id AS sensor_1,
    t2.sensor_id AS sensor_2,
    t1.reading_value,
    t2.reading_value
FROM Telemetry_Readings t1
JOIN Telemetry_Readings t2
ON t1.reading_value > t2.reading_value
AND t1.reading_id <> t2.reading_id;

-- SUB QUERIES

-- A. SINGLE ROW SUBQUERY 

-- 1. Find the sensor name whose sensor_id is the maximum.

SELECT sensor_name
FROM Sensors
WHERE sensor_id = ( SELECT MAX(sensor_id) FROM Sensors);

-- 2. Find the sensor name whose spacecraft_id is 5.

SELECT sensor_name
FROM Sensors
WHERE sensor_id = (SELECT sensor_id FROM Sensors WHERE spacecraft_id = 5);

-- B. MULTIPLE ROW SUBQUERY 

-- 1. Display sensors that belong to spacecrafts having IDs greater than 5.

SELECT *
FROM Sensors
WHERE spacecraft_id IN (SELECT spacecraft_id FROM Sensors WHERE spacecraft_id > 5);

-- 2. Find sensors whose sensor_type matches any Temperature sensor.

SELECT *
FROM Sensors
WHERE sensor_type IN (SELECT sensor_type FROM Sensors WHERE sensor_type = 'Temperature');

-- WINDOWS FUNCTIONS 

-- A. ROW NUMBER 

-- Assign a unique row number to each telemetry reading based on reading time.

SELECT reading_id, sensor_id, reading_value, reading_time,
ROW_NUMBER() OVER (PARTITION BY reading_value ORDER BY reading_time) AS row_num
FROM Telemetry_Readings;

SELECT reading_id, sensor_id, reading_value, reading_time,
ROW_NUMBER() OVER (ORDER BY reading_time) AS row_num
FROM Telemetry_Readings;

--  Assign a unique serial number to each log in telemetry reading table

SELECT tr.*,
ROW_NUMBER () OVER () AS new_row
FROM Telemetry_Readings tr;

-- B. RANK 

-- 1. Rank sensors based on their reading values (highest first).

SELECT sensor_id, reading_value,
RANK() OVER (ORDER BY reading_value DESC) AS reading_rank
FROM Telemetry_Readings;

-- C. DENSE RANK 

SELECT sensor_id, reading_value,
DENSE_RANK() OVER (ORDER BY reading_value DESC) AS DENSERANK
FROM Telemetry_Readings;

-- SUM as WINDOWS FUNCTION

-- Calculate the running total of reading values ordered by time.

SELECT reading_id, reading_value, 
SUM(reading_value) OVER (ORDER BY reading_time) AS running_total
FROM Telemetry_Readings;
















 


 























-- CREATING A DATABASE Space_Mission_Telemetry_Log

CREATE DATABASE Space_Mission_Telemetry_Log;

USE  Space_Mission_Telemetry_Log;

-- CREATING A TABLE Missions

CREATE TABLE Missions (
mission_id INT PRIMARY KEY AUTO_INCREMENT,
mission_name VARCHAR(100) NOT NULL UNIQUE,
launch_date DATE NOT NULL,
status VARCHAR(30) CHECK (status IN ('Planned', 'Active', 'Completed', 'Failed'))
);

-- To see the structure of the table 
DESC Missions;

-- DDL QUERIES ON TABLE Missions 
-- ALTER COMMANDS 

-- 1. Adding a column 
ALTER TABLE Missions
ADD mission_duration_days INT;
DESC Missions;
 
 -- 2. Modifying a column (New datatype)
 ALTER TABLE Missions
 MODIFY mission_duration_days TINYINT;
 DESC Missions;
 
 -- 3. Renameing a column
 ALTER TABLE Missions
 RENAME COLUMN mission_duration_days TO duration_days;
 DESC Missions;
 
-- INSERTING VALUES IN TABLE MISSIONS 

INSERT INTO Missions (mission_name, launch_date, status) VALUES 
('Chandrayaan-3', '2023-07-14', 'Completed'),
('Mangalyaan', '2013-11-05', 'Completed'),
('Artemis I', '2022-11-16', 'Completed'),
('Voyager 1', '1977-09-05', 'Active'),
('James Webb Telescope', '2021-12-25', 'Active'),
('Apollo 11', '1969-07-16', 'Completed'),
('Hubble Telescope', '1990-04-24', 'Active'),
('Parker Solar Probe', '2018-08-12', 'Active'),
('New Horizons', '2006-01-19', 'Active'),
('Tiangong Station', '2021-04-29', 'Active');

-- To see the data/rows in the table
SELECT * FROM Missions;

-- DML QUERIES ON Mssion Table 

-- UPDATE COMMANDS 
 
 -- 1. Update the status of the mission 'Voyager 1' to 'Completed'.
 
 UPDATE Missions
 SET status = 'Completed'
 WHERE mission_name = 'Voyager 1';
 
 -- 2. Update the status of all missions launched before the year 2000 to 'Completed'.
 
 UPDATE Missions
 SET status = 'Completed'
 WHERE launch_date < '2002-01-01';
 
 -- OFF THE SAFE MODE
SET SQL_SAFE_UPDATES = 0;

-- 3. Change launch_date AND status for 'Artemis I'. (using 2 SET conditions and 1 where)

UPDATE Missions 
SET launch_date = '2022-12-16', status = 'Active'
WHERE mission_name = 'Artemis I';

-- 4. Change the status of 'Tiangong Station' to 'Completed' only if its current status is 'Active'.(using 1 SET condition and 2 WHERE)

UPDATE Missions
SET status = 'Completed'
WHERE mission_name = 'Tiangong Station' AND status = 'Active';

-- DELETE COMMAND USING WHERE

DELETE FROM Missions
WHERE mission_name = 'Apollo 11';

-- CREATING A TABLE Spacecrafts

CREATE TABLE Spacecrafts (
spacecraft_id INT PRIMARY KEY,
spacecraft_name VARCHAR(100) NOT NULL,
manufacturer VARCHAR(100),
launch_mass_kg INT CHECK (launch_mass_kg > 0),
power_source VARCHAR(50),
mission_id INT,
CONSTRAINT fk_mission_id FOREIGN KEY (mission_id) REFERENCES Missions(mission_id)
);

-- To see the structure of the table 
DESC spacecrafts;

-- INSERTING VALUES IN TABLE Spacecrafts 

INSERT INTO Spacecrafts VALUES
(1,'Vikram Lander','ISRO',3900,'Solar',1),
(2,'Pragyan Rover','ISRO',27,'Solar',1),
(3,'Mangalyaan Orbiter','ISRO',1337,'Solar',2),
(4,'Orion Capsule','NASA',26000,'Fuel Cell',3),
(5,'Voyager Probe','NASA',825,'RTG',4),
(6,'JWST Telescope','NASA',6200,'Solar',5),
(7,'Apollo Command Module','NASA',28800,'Fuel',6),
(8,'Hubble Telescope','NASA',11110,'Solar',7),
(9,'Parker Probe','NASA',685,'Solar',8),
(10,'Tiangong Core Module','CNSA',22500,'Solar',10);

-- SELECT QUERIES 

-- 1. To see all reocrds/data/rows in the table
SELECT * FROM Spacecrafts;

-- 2. Display only Spacecraft name and manufacturer of spacecrafts
SELECT spacecraft_name,manufacturer FROM spacecrafts;

-- SELECT WITH COMPARISION OPERATOR

-- 1. Select spacecrafts with launch mass greater than 500 kg

SELECT * FROM Spacecrafts
WHERE launch_mass_kg < 500;

-- 2. Display all spacecrafts which are above 6000 kg

SELECT * FROM spacecrafts
WHERE launch_mass_kg > 6000;

-- 3. Select spacecrafts whose manufacturer is ISRO

SELECT spacecraft_name
FROM Spacecrafts
WHERE manufacturer = 'ISRO';

-- 4. Select spacecrafts with mass not equal to 825 kg

SELECT * FROM Spacecrafts
WHERE launch_mass_kg <> 825;

-- SELECT WITH LOGICAL OPERATOR 

-- 1. Display Spacecrafts powered by Solar AND manufactured by NASA(satisfy both conditions)

SELECT spacecraft_name, manufacturer, power_source FROM Spacecrafts
WHERE power_source = 'Solar' AND manufacturer = 'NASA';

-- 2. Display Spacecrafts manufactured by ISRO OR CNSA (if any condition is right row is selected)

SELECT spacecraft_name, manufacturer FROM Spacecrafts
WHERE manufacturer = 'ISRO' OR manufacturer = 'CNSA';

-- 3. Display Spacecrafts manufactured by ISRO OR CNSA Using IN operator 

 SELECT spacecraft_name, manufacturer FROM Spacecrafts
WHERE manufacturer IN ('ISRO','CNSA');

-- 4. Retrive Spacecrafts with mass BETWEEN 5000 and 20000 kg

SELECT spacecraft_name, launch_mass_kg FROM Spacecrafts
WHERE launch_mass_kg BETWEEN 5000 AND 20000;

-- 5. Retrive Spacecrafts with mass NOT BETWEEN 1000 and 10000 kg

SELECT spacecraft_name, launch_mass_kg FROM Spacecrafts
WHERE launch_mass_kg NOT BETWEEN 1000 AND 10000;

-- 6. Display Spacecrafts where mission_id NOT IN (1, 2, 3)

SELECT spacecraft_name, mission_id FROM Spacecrafts
WHERE mission_id NOT IN (1, 2, 3);

--  CREATING A TABLE Sensors

CREATE TABLE Sensors (
    sensor_id INT PRIMARY KEY,
    sensor_name VARCHAR(100),
    sensor_type VARCHAR(50),
    spacecraft_id INT,
   CONSTRAINT fk_spacecraft_id FOREIGN KEY (spacecraft_id) REFERENCES Spacecrafts(spacecraft_id)
);

-- INSERTING VALUES IN TABLE Sensors 

INSERT INTO Sensors VALUES 
(1,'Thermal Sensor','Temperature',1),
(2,'Motion Sensor','Motion',2),
(3,'Fuel Pressure Sensor','Pressure',3),
(4,'Cabin Temp Sensor','Temperature',4),
(5,'Radiation Sensor','Radiation',5),
(6,'Mirror Alignment Sensor','Optical',6),
(7,'Oxygen Level Sensor','Gas',7),
(8,'Star Tracker','Navigation',8),
(9,'Heat Shield Sensor','Temperature',9),
(10,'Power Output Sensor','Electrical',10);

-- LIKE OPERATORS (WILDCARD OPERATORS)

-- 1. Find sensors whose names start with the letter 'T'.

SELECT * FROM Sensors
WHERE sensor_name LIKE 'T%';

-- 2. Find sensors with names ending in 'Sensor'.

SELECT * FROM Sensors
WHERE sensor_name LIKE '%Sensor';

-- 3. Find sensors whose names contain the word 'Level'.

SELECT * FROM Sensors
WHERE sensor_name LIKE '%Level%';
 
 -- 4. Find sensors whose names have 'a' as the second character.
 
SELECT * FROM Sensors
WHERE sensor_name LIKE '_a%';

-- ORDER BY CLAUSE 

-- 1. Sort sensors by spacecraft_id Ascending order.

SELECT * FROM Sensors
ORDER BY spacecraft_id;

-- 2. Order sensors by spacecraft_id descending.

SELECT * FROM Sensors
ORDER BY spacecraft_id DESC;

-- 3.Show sensors ordered by sensor_type descending.

SELECT * FROM Sensors
ORDER BY sensor_type DESC;

-- 4. Order sensors by length of the sensor_name (shortest to longest).

SELECT * FROM Sensors
ORDER BY LENGTH(sensor_name) ASC;

-- DISTINCT KEYWORD

-- 1. Get all unique sensor types
-- What are the distinct sensor types used in all spacecrafts?

SELECT DISTINCT sensor_type 
FROM Sensors;

-- 2. Get all distinct sensor names
-- List all unique sensor names without repetition.

SELECT DISTINCT sensor_name 
FROM Sensors;

-- 	LIMIT KEYWORD

-- Get first 5 sensor records

SELECT * FROM Sensors
LIMIT 5;

-- LIMIT WITH ORDER BY 

-- 1. Show top 3 sensors alphabetically by name

SELECT * FROM Sensors
ORDER BY sensor_name ASC LIMIT 3;

-- 2. Get the last 5 sensors by ID

SELECT * FROM Sensors
ORDER BY sensor_id DESC LIMIT 5;

-- ORDER BY WITH LIMIT AND OFFSET

-- 1. Get sensors ranked 6–10 by sensor_id

SELECT * FROM Sensors
ORDER BY sensor_id ASC
LIMIT 5 OFFSET 5;

-- 2. Skip 3 sensors and show next 4 ordered by sensor_type

SELECT * FROM Sensors
ORDER BY sensor_type ASC
LIMIT 4 OFFSET 3;

-- CREATING A TABLE Telemetry_Readings

CREATE TABLE Telemetry_Readings (
    reading_id INT PRIMARY KEY,
    sensor_id INT,
    reading_value DECIMAL(10,2),
    reading_time DATETIME,
    CONSTRAINT fk_sensor_id FOREIGN KEY (sensor_id) REFERENCES sensors(sensor_id)
);

-- INSERTING VALUES IN TABLE Telementry_Readings 

INSERT INTO Telemetry_Readings VALUES
(1,1,34.5,'2025-01-01 10:00:00'),
(2,2,12.4,'2025-01-01 10:05:00'),
(3,3,78.9,'2025-01-01 10:10:00'),
(4,4,25.6,'2025-01-01 10:15:00'),
(5,5,5.8,'2025-01-01 10:20:00'),
(6,6,98.1,'2025-01-01 10:25:00'),
(7,7,21.2,'2025-01-01 10:30:00'),
(8,8,0.98,'2025-01-01 10:35:00'),
(9,9,450.0,'2025-01-01 10:40:00'),
(10,10,89.5,'2025-01-01 10:45:00');

-- AGGREGATE FUNCTIONS 

-- 1. Find the minimum sensor reading

SELECT MIN(reading_value) AS minimum_reading FROM Telemetry_Readings;

-- 2. Find the maximum sensor reading

SELECT MAX(reading_value) AS maximum_reading FROM Telemetry_Readings;

-- 3. Calculate total of all sensor readings

SELECT SUM(reading_value) AS total_readings FROM Telemetry_Readings;

-- 4. Find the average sensor reading

SELECT AVG(reading_value) AS average_reading FROM Telemetry_Readings;

-- 5. Count total number of readings

SELECT COUNT(*) AS total_readings_count FROM Telemetry_Readings;

-- GROUP BY CLAUSE 

-- 1. Find the average reading value recorded by each sensor.

SELECT sensor_id, AVG(reading_value) AS average_reading
FROM Telemetry_Readings
GROUP BY sensor_id;

-- 2. Display the minimum and maximum reading value for each sensor.

SELECT sensor_id, MIN(reading_value) AS minimum_reading, MAX(reading_value) AS maximum_reading
FROM Telemetry_Readings
GROUP BY sensor_id;

-- GROUP BY WITH HAVING 

-- 1. Find sensors that have recorded more than one reading.

SELECT sensor_id, COUNT(*) AS reading_count
FROM Telemetry_Readings
GROUP BY sensor_id
HAVING COUNT(*) > 1;

-- 2. Find sensors whose minimum reading value is less than 10.

SELECT sensor_id, MIN(reading_value) AS min_reading
FROM Telemetry_Readings
GROUP BY sensor_id
HAVING MIN(reading_value) < 10;

-- 3. List sensors whose average reading lies between 20 and 80.

SELECT sensor_id, AVG(reading_value) AS average_reading
FROM Telemetry_Readings
GROUP BY sensor_id
HAVING AVG(reading_value) BETWEEN 20 AND 80;

-- CREATING A TABLE Anomalies

CREATE TABLE Anomalies (
    anomaly_id INT PRIMARY KEY AUTO_INCREMENT,
    reading_id INT,
    anomaly_type VARCHAR(100),
    severity VARCHAR(50) CHECK (severity IN ('Low','Medium','High')),
    detection_time DATETIME,
    CONSTRAINT fk_reading_id FOREIGN KEY (reading_id) REFERENCES Telemetry_Readings(reading_id)
);

-- INSERTING VALUES IN TABLE Anomalies 

INSERT INTO Anomalies VALUES
(1,1,'Overheat','Medium','2025-01-01 10:01'),
(2,2,'Wheel Slip','Low','2025-01-01 10:06'),
(3,3,'Fuel Drop','High','2025-01-01 10:11'),
(4,4,'Temp Variation','Low','2025-01-01 10:16'),
(5,5,'Radiation Spike','Medium','2025-01-01 10:21'),
(6,6,'Optical Drift','Low','2025-01-01 10:26'),
(7,7,'Oxygen Leak','High','2025-01-01 10:31'),
(8,8,'Navigation Error','Medium','2025-01-01 10:36'),
(9,9,'Heat Shield Stress','High','2025-01-01 10:41'),
(10,10,'Power Surge','Medium','2025-01-01 10:46');

-- JOIN 

-- A. CROSS JOIN 

-- Generate all combinations of readings and anomalies

SELECT tr.reading_id, a.anomaly_type 
FROM Telemetry_Readings tr
CROSS JOIN Anomalies a;

SELECT * FROM Telemetry_Readings,Anomalies;

SELECT * FROM Telemetry_Readings 
CROSS JOIN Anomalies;

-- B. INNER JOIN 

-- 1. Display all telemetry readings that have detected anomalies

SELECT tr.reading_id, tr.sensor_id, tr.reading_value, a.anomaly_type, a.severity
FROM Telemetry_Readings tr
INNER JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 2. List high severity anomalies with their reading values

SELECT tr.reading_value, a.anomaly_type, a.severity
FROM Telemetry_Readings tr
INNER JOIN Anomalies a
ON tr.reading_id = a.reading_id
WHERE a.severity = 'High';

-- LEFT JOIN 

-- 1. Display all telemetry readings and anamoly type 

SELECT tr.reading_id, tr.reading_value, a.anomaly_type
FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 2. Fetch all records from Telemrntry readings along with anomalies 

SELECT * FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 3. Show sensors with anomaly severity

SELECT tr.sensor_id, a.severity
FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id;
 
 -- 4. Show sensors with high anomaly severity
 
 SELECT tr.sensor_id, a.severity
FROM Telemetry_Readings tr
LEFT JOIN Anomalies a
ON tr.reading_id = a.reading_id
WHERE severity = "High";

-- RIGHT JOIN 

-- 1. Display all anomalies with telemetry details

SELECT tr.sensor_id, tr.reading_value, a.anomaly_type
FROM Telemetry_Readings tr
RIGHT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- 2. Display anomaly detection time with readings

SELECT tr.reading_time, a.detection_time, a.anomaly_type
FROM Telemetry_Readings tr
RIGHT JOIN Anomalies a
ON tr.reading_id = a.reading_id;

-- SELF JOIN 

-- Find sensors whose reading value is higher than another sensor’s reading.

SELECT 
    t1.sensor_id AS sensor_1,
    t2.sensor_id AS sensor_2,
    t1.reading_value,
    t2.reading_value
FROM Telemetry_Readings t1
JOIN Telemetry_Readings t2
ON t1.reading_value > t2.reading_value
AND t1.reading_id <> t2.reading_id;

-- SUB QUERIES

-- A. SINGLE ROW SUBQUERY 

-- 1. Find the sensor name whose sensor_id is the maximum.

SELECT sensor_name
FROM Sensors
WHERE sensor_id = ( SELECT MAX(sensor_id) FROM Sensors);

-- 2. Find the sensor name whose spacecraft_id is 5.

SELECT sensor_name
FROM Sensors
WHERE sensor_id = (SELECT sensor_id FROM Sensors WHERE spacecraft_id = 5);

-- B. MULTIPLE ROW SUBQUERY 

-- 1. Display sensors that belong to spacecrafts having IDs greater than 5.

SELECT *
FROM Sensors
WHERE spacecraft_id IN (SELECT spacecraft_id FROM Sensors WHERE spacecraft_id > 5);

-- 2. Find sensors whose sensor_type matches any Temperature sensor.

SELECT *
FROM Sensors
WHERE sensor_type IN (SELECT sensor_type FROM Sensors WHERE sensor_type = 'Temperature');

-- WINDOWS FUNCTIONS 

-- A. ROW NUMBER 

-- Assign a unique row number to each telemetry reading based on reading time.

SELECT reading_id, sensor_id, reading_value, reading_time,
ROW_NUMBER() OVER (PARTITION BY reading_value ORDER BY reading_time) AS row_num
FROM Telemetry_Readings;

SELECT reading_id, sensor_id, reading_value, reading_time,
ROW_NUMBER() OVER (ORDER BY reading_time) AS row_num
FROM Telemetry_Readings;

--  Assign a unique serial number to each log in telemetry reading table

SELECT tr.*,
ROW_NUMBER () OVER () AS new_row
FROM Telemetry_Readings tr;

-- B. RANK 

-- 1. Rank sensors based on their reading values (highest first).

SELECT sensor_id, reading_value,
RANK() OVER (ORDER BY reading_value DESC) AS reading_rank
FROM Telemetry_Readings;

-- C. DENSE RANK 

SELECT sensor_id, reading_value,
DENSE_RANK() OVER (ORDER BY reading_value DESC) AS DENSERANK
FROM Telemetry_Readings;

-- SUM as WINDOWS FUNCTION

-- Calculate the running total of reading values ordered by time.

SELECT reading_id, reading_value, 
SUM(reading_value) OVER (ORDER BY reading_time) AS running_total
FROM Telemetry_Readings;