-- Transportation Schedule Analysis
-- Database: Final_Project
-- Table expected: transportation_schedule
-- Expected columns:
-- trip_id, route, operator, origin, destination, bus_stop,
-- departure_time, arrival_time, trip_date
--
-- Import transportation_schedule.csv into MySQL Workbench first.
-- Ensure trip_date is stored as DATE and departure_time / arrival_time
-- are stored as TIME. The CSV dates are written as M/D/YYYY.
-- If trip_date imported as VARCHAR, convert it before running date queries:
-- UPDATE transportation_schedule
-- SET trip_date = STR_TO_DATE(trip_date, '%m/%d/%Y');
-- ALTER TABLE transportation_schedule MODIFY trip_date DATE;

CREATE DATABASE IF NOT EXISTS Final_Project;
USE Final_Project;

-- 1. Inspect the dataset.
SELECT *
FROM transportation_schedule;

-- 2. List trips operated by MetroTrans.
SELECT trip_id, origin, destination, departure_time, arrival_time
FROM transportation_schedule
WHERE operator = 'MetroTrans'
ORDER BY trip_date, departure_time;

-- 3. Count trips handled by each operator.
SELECT operator, COUNT(*) AS total_trips
FROM transportation_schedule
GROUP BY operator
ORDER BY total_trips DESC, operator;

-- 4. Identify the most frequently used route.
-- This counts trips by route, not route-and-stop combinations.
SELECT route, COUNT(*) AS total_trips
FROM transportation_schedule
GROUP BY route
ORDER BY total_trips DESC, route;

-- 5. Identify the most frequent origin-destination pairs.
SELECT origin, destination, COUNT(*) AS trip_count
FROM transportation_schedule
GROUP BY origin, destination
ORDER BY trip_count DESC, origin, destination;

-- 6. Retrieve trips from Abuja to Lagos.
SELECT trip_id, operator, route, departure_time, arrival_time, trip_date
FROM transportation_schedule
WHERE origin = 'Abuja'
  AND destination = 'Lagos'
ORDER BY trip_date, departure_time;

-- 7. Show the earliest departure and latest clock-time arrival per route.
-- These are clock-time comparisons, not elapsed journey durations.
SELECT
    route,
    MIN(departure_time) AS earliest_departure_clock_time,
    MAX(arrival_time) AS latest_arrival_clock_time
FROM transportation_schedule
GROUP BY route
ORDER BY route;

-- 8. Count trips recorded on each date.
SELECT trip_date, COUNT(*) AS total_trips
FROM transportation_schedule
GROUP BY trip_date
ORDER BY trip_date;

-- 9. Calculate the average departure clock time for each operator.
SELECT
    operator,
    SEC_TO_TIME(ROUND(AVG(TIME_TO_SEC(departure_time)))) AS average_departure_time
FROM transportation_schedule
GROUP BY operator
ORDER BY operator;

-- 10. Rank operators by number of trips.
SELECT
    operator,
    COUNT(*) AS total_trips,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS operator_rank
FROM transportation_schedule
GROUP BY operator
ORDER BY operator_rank, operator;

-- 11. Count the number of distinct route labels served by each operator.
SELECT
    operator,
    COUNT(DISTINCT route) AS distinct_routes_served
FROM transportation_schedule
GROUP BY operator
ORDER BY distinct_routes_served DESC, operator;

-- 12. Compare usage across bus stops and terminals.
SELECT bus_stop, COUNT(*) AS total_trips
FROM transportation_schedule
GROUP BY bus_stop
ORDER BY total_trips DESC, bus_stop;

-- Data limitation:
-- The supplied dataset has no verified state/region field.
-- Do not infer same-state journeys by creating a destination column
-- and assigning a constant value to every row.
