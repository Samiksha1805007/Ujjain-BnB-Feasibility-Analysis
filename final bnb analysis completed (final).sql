-- =====================================================================
-- UJJAIN BNB ANALYSIS PROJECT --
-- SQL DATA ANLYSIS-- 
-- Analysis was perfomed using real records only --
-- =====================================================================


-- =====================================================================
-- SECTION 1 : BNB ANALYSIS
-- =====================================================================

SELECT * FROM bnb LIMIT 5;                        -- result 1: Retrieved the first five records for data inspection --

DESCRIBE bnb;                                     -- result 2: Examined the structure of the BnB table --

SELECT                                            -- result 3: Calculated the average nightly price according to the number of bedrooms --
 bedrooms,
 COUNT(*) AS total_listings,
 ROUND(AVG(price_per_night)) AS average_price   
FROM bnb
WHERE data_type = 'real'
GROUP BY bedrooms
ORDER BY bedrooms ASC;

SELECT                                             -- result 4: 	Checked for duplicate BnB names --
    COUNT(*) AS duplicate_names                   
FROM (
    SELECT name
    FROM bnb 
    WHERE data_type = 'real'
    AND name IS NOT NULL
    GROUP BY name
    HAVING COUNT(*) > 1
    ORDER BY name DESC
) AS duplicates;

SELECT name                                       -- result 5: Retrieved BnB names in ascending order to examine naming patterns --
FROM bnb
WHERE data_type = 'real'
AND name IS NOT NULL
ORDER BY name;

SELECT                                            -- result 6: Counted total real BnBs and those within 1 km and 3 km of the temple --
  COUNT(*) AS total_bnbs,
  SUM(CASE WHEN distance_km <= 3 THEN 1 ELSE 0 END) AS bnbs_within_3km,
  SUM(CASE WHEN distance_km <= 1 THEN 1 ELSE 0 END) AS bnbs_within_1km
FROM bnb
WHERE data_type = 'real';

SELECT 'AC' AS facility, ac AS availability, COUNT(*) AS total_bnbs        -- result 7: 	Counted BnBs according to the availability of different facilities --
FROM bnb
WHERE data_type = 'real'
GROUP BY ac

UNION ALL

SELECT 'geyser', geyser, COUNT(*)
FROM bnb
WHERE data_type = 'real'
GROUP BY geyser

UNION ALL 

SELECT 'flat_or_rooms' , flat_or_rooms, COUNT(*)
FROM bnb
WHERE data_type = 'real'
GROUP BY flat_or_rooms

UNION ALL

SELECT 'kitchen' , kitchen, COUNT(*)
FROM bnb
WHERE data_type = 'real'
GROUP BY kitchen

UNION ALL

SELECT 'parking', parking, COUNT(*)
FROM bnb
WHERE data_type = 'real'
GROUP BY parking

ORDER BY  facility, availability;

SELECT                                                 -- result 8: Calculated minimum, maximum and average nightly prices --
    COUNT(*) AS total_bnb,
    MIN(price_per_night) AS minimum_price, 
    MAX(price_per_night) AS maximum_price,
    AVG(price_per_night) AS average_price
FROM bnb
WHERE data_type = 'real';

SELECT AVG(price_per_night) AS median_price            -- result 9: Calculated the median nightly price --
FROM (
    SELECT 
        price_per_night,
        ROW_NUMBER() OVER (ORDER BY price_per_night) AS rn ,
        COUNT(*) OVER () AS total_count
    FROM bnb
    WHERE data_type = 'real'
) AS ranked
WHERE rn IN (
    FLOOR((total_count + 1)/ 2.0),
    CEIL((total_count + 1)/ 2.0)
);


-- ===================================================================
-- SECTION 2: LAND ANALYSIS
-- ===================================================================


SELECT                                              -- result 10: Counted total real land plots and those available within 3 km of the temple --
    COUNT(*) AS total_plots,
    SUM(CASE WHEN distance_km <= 3 THEN 1 ELSE 0 END) AS plots_within_3km
FROM land
WHERE data_type = 'real';

SELECT * ,                                           -- result 11: 	Retrieved complete details of the closest available land plot and converted its area into acres -- 
   ROUND(sqft / 43560.0 , 4) AS area_in_acres
FROM land
WHERE data_type = 'real'
AND distance_km = 5.9;

SELECT                                              -- result 12: Calculated the total land area in square feet and acres and counted plots up to 1,000 sqft --
   COUNT(*) AS total_plots,
   SUM(sqft) AS total_area_sqft,
   ROUND(SUM(sqft)/ 43560, 2) AS total_area_acres,
   SUM(CASE 
          WHEN sqft <= 1000 
          THEN 1 
          ELSE 0 
          END) AS plots_upto_1000_sqft
    FROM land
    WHERE data_type = 'real';
 

SELECT                                               -- result 13: 	Calculated minimum, maximum, average and median land prices along with price per square foot statistics --
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price,
    (SELECT AVG(price) AS median_price                    
       FROM (
        SELECT price,
        ROW_NUMBER() OVER (ORDER BY price) AS rn ,
        COUNT(*) OVER () AS total_count
       FROM land
       WHERE data_type = 'real'
    ) AS ranked
    WHERE rn IN(
        FLOOR((total_count + 1) / 2.0),
        CEIL((total_count + 1) / 2.0)
      ) 
    ) AS median_price,
    MIN(price_per_sqft) AS minimum_price_per_sqft,
    MAX(price_per_sqft) AS maximum_price_per_sqft,
    ROUND(AVG(price_per_sqft)) AS average_price_per_sqft
FROM land
WHERE data_type = 'real';

SELECT                                                -- result 14: Calculated minimum, maximum and average land area --
    MIN(sqft) AS minimun_sqft,
    MAX(sqft) AS maximum_sqft,
    ROUND(AVG(sqft), 2) AS average_sqft 
FROM land
WHERE data_type = 'real';


SELECT price, sqft, price_per_sqft, distance_km       -- result 15: Retrieved land details in ascending order of price --
FROM land
WHERE data_type = 'real'
ORDER BY price;



-- =================================================================
-- SECTION 3: RENT ANALYSIS 
-- =================================================================


DESCRIBE rent;                                        -- result 16: Examined the structure of the rent table --

SELECT                                                -- result 17: Calculated minimum, maximum and average monthly rent and average security deposit. --  
    COUNT(*) AS total_properties,
    MIN(rent_per_month) AS minimun_rent,
    MAX(rent_per_month) AS maximum_rent,
    AVG(rent_per_month) AS average_rent,
    AVG(security_deposit) AS average_deposit
FROM rent
WHERE data_type = 'real';

SELECT AVG(rent_per_month) AS median_rent             -- result 18: Calculated the median monthly rent --
FROM(
    SELECT 
        rent_per_month,
        ROW_NUMBER() OVER(ORDER BY rent_per_month) AS rn ,
        COUNT(*) OVER () AS total_count
    FROM rent
    WHERE data_type = 'real'
) AS ranked
WHERE rn IN (
    FLOOR((total_count + 1 )/ 2.0),
    CEIL((total_count + 1 )/ 2.0)
);    

SELECT location, sqft, rent_per_month, bedrooms, security_deposit       -- result 19: 	Retrieved rental property details in ascending order of monthly rent --
FROM rent
WHERE data_type = 'real'
ORDER BY rent_per_month;


-- ===========================================================================================
-- SECTION 4: DECISION SUMMARY
-- ===========================================================================================

SELECT                                                      -- result 20:
  CASE
    WHEN distance_km < 6  THEN 'Under 6 km'
    WHEN distance_km < 8  THEN '6 to under 8 km'
    WHEN distance_km < 10 THEN '8 to under 10 km'
    ELSE '10 km and above'
  END AS distance_band,
  COUNT(*) AS plots,
  SUM(sqft) AS total_sqft,
  ROUND(AVG(price_per_sqft)) AS avg_price_per_sqft
FROM land
WHERE data_type = 'real'
GROUP BY distance_band
ORDER BY MIN(distance_km);

WITH land_r AS (                                            -- result 21:
  SELECT 
    price, 
    ROW_NUMBER() OVER (ORDER BY price) AS rn, 
    COUNT(*) OVER () AS n
  FROM land 
  WHERE data_type = 'real'
),
rent_r AS (
  SELECT 
    rent_per_month AS p, 
    ROW_NUMBER() OVER (ORDER BY rent_per_month) AS rn, 
    COUNT(*) OVER () AS n
  FROM rent 
  WHERE data_type = 'real'
),
bnb_r AS (
  SELECT 
    price_per_night AS p, 
    ROW_NUMBER() OVER (ORDER BY price_per_night) AS rn, 
    COUNT(*) OVER () AS n
  FROM bnb 
  WHERE data_type = 'real'
),
land_med AS (SELECT AVG(price) AS v 
    FROM land_r 
    WHERE rn 
    IN (FLOOR((n+1)/2.0),
        CEIL((n+1)/2.0))),
rent_med AS (SELECT AVG(p) AS v 
    FROM rent_r 
    WHERE rn 
    IN (FLOOR((n+1)/2.0), 
        CEIL((n+1)/2.0))),
bnb_med  AS (SELECT AVG(p) AS v 
    FROM bnb_r  
    WHERE rn 
    IN (FLOOR((n+1)/2.0), 
        CEIL((n+1)/2.0)))
SELECT
  land_med.v AS median_land_price,
  rent_med.v AS median_rent,
  bnb_med.v  AS median_nightly_price,
  ROUND(land_med.v / rent_med.v) AS months_of_rent
FROM land_med, rent_med, bnb_med;




















-- =====================================================================================================================================================================