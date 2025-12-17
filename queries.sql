SELECT *
FROM ev_adoption_data;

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

-- view for export
CREATE VIEW ev_kpi AS
	WITH base AS(
	SELECT
	    state,
	    year,
	    SUM(ev_registrations) AS total_ev_registrations,
	    SUM(total_vehicles) AS total_vehicle_registrations,
	        ROUND(SUM(ev_registrations) / SUM(total_vehicles) * 100, 2) as ev_share
	        FROM ev_adoption_data
	        GROUP BY state, year
	),
	metrics AS(
	SELECT 
	state,
	year,
	ev_share,
	TRUNC(AVG(ev_share)
	        OVER(PARTITION BY state ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2)
	        AS rolling_3yr_average_ev_share,
	LAG(ev_share) OVER(PARTITION BY state ORDER BY year) AS prev_year_share,
	ev_share - LAG(ev_share) OVER(PARTITION BY state ORDER BY year) AS yoy_change_percent,
	total_ev_registrations,
	total_vehicle_registrations
	FROM base
	)
	SELECT
		year,
		state,
		'Total EV Registrations' as metric_name,
		total_ev_registrations as metric_value
	FROM metrics
	UNION ALL
	SELECT
		year,
		state,
		'EV Share (%)',
		ev_share
	FROM metrics
	UNION
	SELECT
		year,
		state,
		'YoY Change (%)',
		yoy_change_percent
	FROM metrics
	UNION ALL
	SELECT
	    year,
		state,
	    '3yr Rolling Avg EV Share (%)',
	    rolling_3yr_average_ev_share
	FROM metrics
	ORDER BY year, metric_name;

SELECT *
FROM
ev_kpi;

--in psql run: \copy (SELECT * FROM ev_kpi) TO 'ev_kpi.csv' CSV HEADER;
-- NOTE: the file will be saved in the directory where the psql command is run



-- turning to hybrid, ev, ice cars
SELECT
EXTRACT(YEAR FROM date) AS year,
bev_sales,
phev_sales,
hev_sales,
ice_sales,
total_ldv
FROM fuel_type_data;

-- look at the data starting from 2016
CREATE VIEW fuel_type_data_post_2016 (
SELECT *
FROM fuel_type_data
)

SELECT
EXTRACT(YEAR FROM date) as year,
ROUND((SUM(bev_sales) / SUM(total_ldv) * 100),2) as bev_sales_share_percent,
ROUND((SUM(phev_sales) / SUM(total_ldv) * 100),2) as phev_sales_share_percent,
ROUND((SUM(hev_sales) / SUM(total_ldv)  * 100),2)as hev_sales_share_percent,
ROUND((SUM(ice_sales) / SUM(total_ldv)  * 100),2) as ice_sales_share_percent,
SUM(total_ldv) as total_sales_ldv
FROM fuel_type_date_post_2016
GROUP BY EXTRACT(YEAR FROM date)
ORDER BY year;


-- two CTEs - one for aggregating sums and shares in percent, while another - for 3yr_average and YoY calculations
CREATE VIEW drivetrains AS
	WITH fuel_share AS(
	SELECT 
		EXTRACT(YEAR FROM date) as year,
		SUM(bev_sales) AS total_bev_sales,
		SUM(phev_sales) AS total_phev_sales,
		SUM(hev_sales) AS total_hev_sales,
		SUM(ice_sales) AS total_ice_sales,
		ROUND((SUM(bev_sales) / SUM(total_ldv) * 100),2) as bev_sales_share_percent,
		ROUND((SUM(phev_sales) / SUM(total_ldv) * 100),2) as phev_sales_share_percent,
		ROUND((SUM(hev_sales) / SUM(total_ldv)  * 100),2)as hev_sales_share_percent,
		ROUND((SUM(ice_sales) / SUM(total_ldv)  * 100),2) as ice_sales_share_percent
	FROM fuel_type_date_post_2016
	GROUP BY 1
	),
	metrics AS(
		SELECT *,
		ROUND(AVG(bev_sales_share_percent) OVER(ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS rolling_3yr_avg_bev_share,
		ROUND(AVG(phev_sales_share_percent) OVER(ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS rolling_3yr_avg_phev_share,
		ROUND(AVG(hev_sales_share_percent) OVER(ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS rolling_3yr_avg_hev_share,
		ROUND(AVG(ice_sales_share_percent) OVER(ORDER BY year ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS rolling_3yr_avg_ice_share,
	
		bev_sales_share_percent - LAG(bev_sales_share_percent) OVER(ORDER BY year) AS yoy_bev_change,
		phev_sales_share_percent - LAG(phev_sales_share_percent) OVER(ORDER BY year) AS yoy_phev_change,
		hev_sales_share_percent - LAG(hev_sales_share_percent) OVER(ORDER BY year) AS yoy_hev_change,
		ice_sales_share_percent - LAG(ice_sales_share_percent) OVER(ORDER BY year) AS yoy_ice_change
	FROM fuel_share
	),
	long_format AS(
	SELECT
	    year,
	    'BEV' AS drivetrain,
	    'Sales' AS metric_name,
	    total_bev_sales AS metric_value
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'BEV',
	    'Share (%)',
	    bev_sales_share_percent
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'BEV',
	    '3yr Rolling Avg Share (%)',
	    rolling_3yr_avg_bev_share
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'BEV',
	    'YoY Change (pp)',
	    yoy_bev_change
	FROM metrics
	
	
	UNION ALL
	SELECT
	    year,
	    'PHEV',
	    'Sales',
	    total_phev_sales
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'PHEV',
	    'Share (%)',
	    phev_sales_share_percent
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'PHEV',
	    '3yr Rolling Avg Share (%)',
	    rolling_3yr_avg_phev_share
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'PHEV',
	    'YoY Change (pp)',
	    yoy_phev_change
	FROM metrics
	
	
	UNION ALL
	SELECT
	    year,
	    'HEV',
	    'Sales',
	    total_hev_sales
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'HEV',
	    'Share (%)',
	    hev_sales_share_percent
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'HEV',
	    '3yr Rolling Avg Share (%)',
	    rolling_3yr_avg_hev_share
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'HEV',
	    'YoY Change (pp)',
	    yoy_hev_change
	FROM metrics
	
	
	UNION ALL
	SELECT
	    year,
	    'ICE',
	    'Sales',
	    total_ice_sales
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'ICE',
	    'Share (%)',
	    ice_sales_share_percent
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'ICE',
	    '3yr Rolling Avg Share (%)',
	    rolling_3yr_avg_ice_share
	FROM metrics
	
	UNION ALL
	SELECT
	    year,
	    'ICE',
	    'YoY Change (pp)',
	    yoy_ice_change
	FROM metrics
	
	
	ORDER BY
	    drivetrain,
	    metric_name,
	    year
)
SELECT *
FROM long_format;

SELECT *
FROM drivetrains;

		
