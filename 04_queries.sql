-- 01 PROJECTION
-- List of instructors with contact details
SELECT FIRST_NAME, LAST_NAME, PHONE_NUMBER FROM INSTRUCTOR;

-- Students with their assigned vehicles
SELECT k.LAST_NAME, p.MAKE, p.MODEL FROM STUDENT k, BOOKING r, VEHICLE p WHERE k.PKK_NUMBER = r.PKK_NUMBER AND r.VEHICLE_ID = p.VEHICLE_ID;

-- 02 SELECTION
-- Students with more than 30 hours limit
SELECT * FROM STUDENT WHERE HOURS_LIMIT > 30;

-- Schedule for instructor INS01
SELECT g.SLOT_TIME, r.STATUS FROM SCHEDULE g JOIN BOOKING r ON g.SLOT_ID = r.SLOT_ID WHERE g.INSTRUCTOR_ID = 'INS01';

-- 03 ORDERING
-- Vehicles sorted alphabetically by make and model
SELECT * FROM VEHICLE ORDER BY MAKE ASC, MODEL ASC;

-- Lesson schedule sorted from most recent
SELECT g.SLOT_TIME, k.LAST_NAME FROM SCHEDULE g JOIN BOOKING r ON g.SLOT_ID = r.SLOT_ID JOIN STUDENT k ON r.PKK_NUMBER = k.PKK_NUMBER ORDER BY g.SLOT_TIME DESC;

-- 04 PARAMETERIZED QUERIES
-- Find student by last name
SELECT * FROM STUDENT WHERE LAST_NAME = :enter_last_name;

-- Filter schedule by date
SELECT * FROM SCHEDULE WHERE SLOT_TIME = TO_DATE(:enter_date, 'YYYY-MM-DD');

-- 05 AGGREGATION (GROUP BY)
-- Number of students per hours limit value
SELECT HOURS_LIMIT, COUNT(*) AS STUDENT_COUNT FROM STUDENT GROUP BY HOURS_LIMIT;

-- Total bookings per vehicle make
SELECT p.MAKE, COUNT(r.BOOKING_ID) FROM VEHICLE p LEFT JOIN BOOKING r ON p.VEHICLE_ID = r.VEHICLE_ID GROUP BY p.MAKE;

-- 06 AGGREGATION (HAVING)
-- Hours limits assigned to more than 5 students
SELECT HOURS_LIMIT, COUNT(*) FROM STUDENT GROUP BY HOURS_LIMIT HAVING COUNT(*) > 5;

-- Instructors with more than 3 bookings
SELECT i.LAST_NAME, COUNT(r.BOOKING_ID) FROM INSTRUCTOR i JOIN SCHEDULE g ON i.INSTRUCTOR_ID = g.INSTRUCTOR_ID JOIN BOOKING r ON g.SLOT_ID = r.SLOT_ID GROUP BY i.LAST_NAME HAVING COUNT(r.BOOKING_ID) > 3;

-- 07 FUNCTIONS
-- Last names in uppercase + days until next inspection
SELECT UPPER(LAST_NAME) AS LAST_NAME_UPPER, ROUND(NEXT_INSPECTION - SYSDATE) AS DAYS_TO_INSPECTION FROM VEHICLE;

-- Extract only the hour from a slot time
SELECT SLOT_ID, TO_CHAR(SLOT_TIME, 'HH24:MI') AS START_TIME FROM SCHEDULE;

-- 08 SUBQUERIES
-- Students who have not made any booking yet
SELECT * FROM STUDENT WHERE PKK_NUMBER NOT IN (SELECT PKK_NUMBER FROM BOOKING);

-- Vehicle with the earliest upcoming inspection
SELECT * FROM VEHICLE WHERE NEXT_INSPECTION = (SELECT MIN(NEXT_INSPECTION) FROM VEHICLE);

-- 09 UPDATE
-- Update phone number for a specific student
UPDATE STUDENT SET PHONE_NUMBER = '999888777' WHERE PKK_NUMBER = 'PKK001';

-- Extend inspection date by 1 year for all Toyotas
UPDATE VEHICLE SET NEXT_INSPECTION = NEXT_INSPECTION + 365 WHERE MAKE = 'Toyota';

-- 10 DELETE
-- Remove a specific booking
DELETE FROM BOOKING WHERE BOOKING_ID = 'R01';

-- Remove schedule slots older than 2025
DELETE FROM SCHEDULE WHERE SLOT_TIME < TO_DATE('2025-01-01', 'YYYY-MM-DD');

-- 11 DROP
-- Remove the entire Booking table
DROP TABLE BOOKING;

-- Remove the entire Instructor table
DROP TABLE INSTRUCTOR;