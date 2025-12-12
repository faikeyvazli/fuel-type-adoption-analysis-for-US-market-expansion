SELECT *
FROM ev_adoption_data;



-- Q1
-- market share analysis, by year, by state to get the share of EV by states

SELECT
    state,
    year,
    SUM(ev_registrations) AS total_ev_registrations,
    SUM(total_vehicles) AS total_vehicle_registrations,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share
	FROM ev_adoption_data
GROUP BY state, year
ORDER BY ev_share DESC;

-- states with the largest and smallest share of EVs
SELECT
    state,
    SUM(ev_registrations) AS total_ev_registrations,
    SUM(total_vehicles) AS total_vehicle_registrations,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share
	FROM ev_adoption_data
GROUP BY state
ORDER BY ev_share DESC;


SELECT
    state,
    SUM(ev_registrations) AS total_ev_registrations,
    SUM(total_vehicles) AS total_vehicle_registrations,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share
	FROM ev_adoption_data
GROUP BY state
ORDER BY ev_share;

-- rolling averages
WITH base AS(
SELECT
    state,
    year,
    SUM(ev_registrations) AS total_ev_registrations,
    SUM(total_vehicles) AS total_vehicle_registrations,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share
	FROM ev_adoption_data
	GROUP BY state, year
)
SELECT
state,
year,
ev_share,
TRUNC(AVG(ev_share)
	OVER(PARTITION BY state ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2)
	AS rolling_3yr_average_ev_share
FROM base
ORDER BY state, year;

-- YoY
WITH base AS(
SELECT
    state,
    year,
    SUM(ev_registrations) AS total_ev_registrations,
    SUM(total_vehicles) AS total_vehicle_registrations,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share
	FROM ev_adoption_data
	GROUP BY state, year
)
SELECT
state,
year,
total_ev_registrations,
total_vehicle_registrations,
ev_share,
LAG(ev_share) OVER(PARTITION BY state ORDER BY year) AS prev_year_share,
ev_share - LAG(ev_share) OVER(PARTITION BY state ORDER BY year) AS yoy_change_percent
FROM base
ORDER BY state, year;

-- find the states with the highest and slowest YoY change (the ones that are adopting fastest and slowest)
WITH ranked AS(
SELECT
    state,
    year,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share,
	RANK() OVER (PARTITION BY year ORDER BY ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) DESC) AS rank_in_year
	FROM ev_adoption_data
	GROUP BY state, year
)
SELECT state, ev_share
FROM ranked
WHERE rank_in_year = 1;



WITH ranked AS(
SELECT
    state,
    year,
	ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share,
	RANK() OVER (PARTITION BY year ORDER BY ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2)) AS rank_in_year
	FROM ev_adoption_data
	GROUP BY state, year
)
SELECT state, ev_share
FROM ranked
WHERE rank_in_year = 1;


-- turning to hybrid, ev, ice cars
SELECT *
FROM fuel_type_data;

-- look at the data starting from 2016

-- find the market share of each drivetrain by year;
-- calculate the % that is

-- find the rolling average for the 3 year period

