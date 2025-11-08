-- 1. Create Table:
CREATE TABLE Restaurants (
  RestaurantID int PRIMARY KEY,
  RestaurantName varchar(255) NOT NULL,
  CountryCode int,
  City varchar(255) NOT NULL,
  Address varchar(255) NOT NULL,
  Locality varchar(255),
  LocalityVerbose varchar(255),
  Cuisines varchar(255),
  Currency varchar(255) NOT NULL,
  Has_Table_booking varchar(3) NOT NULL,
  Has_Online_delivery varchar(3) NOT NULL,
  Is_delivering_now varchar(3) NOT NULL,
  Switch_to_order_menu varchar(3) NOT NULL,
  Price_range int,
  Votes int,
  Average_Cost_for_two int,
  Rating decimal(2,1)
);
--Explanation:

-- CREATE TABLE Restaurants: This line defines the creation of a new table named "Restaurants".
-- Each row within the parentheses defines a column in the table.
-- RestaurantID int PRIMARY KEY: This creates a column named "RestaurantID" of integer data type and sets it as the primary key (ensuring unique values).
-- RestaurantName varchar(255) NOT NULL: This creates a column named "RestaurantName" of string data type with a maximum length of 255 characters and makes it not nullable (cannot be empty).
-- Similar definitions are set for the remaining columns based on their data types and constraints.

-- 2. Insert Values:

INSERT INTO Restaurants (RestaurantID, RestaurantName, CountryCode, City, Address, Locality, LocalityVerbose, Cuisines, Currency, Has_Table_booking, Has_Online_delivery, Is_delivering_now, Switch_to_order_menu, Price_range, Votes, Average_Cost_for_two, Rating)
VALUES
  (6317637, 'Le Petit Souffle', 162, 'Makati City', 'Third Floor| Century City Mall| Kalayaan Avenue| Poblacion| Makati City', 'Poblacion', 'Makati City,Century City Mall| Poblacion| Makati City,Century City Mall| Poblacion| Makati City', 'French| Japanese| Desserts', 'Botswana Pula(P)', 'Yes', 'No', 'No', 'No', 3, 314, 1100, 4.8),
  (6304287, 'Izakaya Kikufuji', 162, 'Makati City', 'Little Tokyo| 2277 Chino Roces Avenue| Legaspi Village| Makati City', 'Legaspi Village', 'Makati City,Little Tokyo| Legaspi Village| Makati City,Little Tokyo| Legaspi Village| Makati City', 'Japanese', 'Botswana Pula(P)', 'Yes', 'No', 'No', 'No', 3, 591, 1200, 4.5),
  (6300002, 'Heat - Edsa Shangri-La', 162, 'Mandaluyong City', 'Edsa Shangri-La| 1 Garden Way| Ortigas| Mandaluyong City', 'Ortigas', 'Edsa Shangri-La| Ortigas| Mandaluyong City,

-- Explanation: 
-- INSERT INTO Restaurants: This initiates the insertion process, targeting the "Restaurants" table. (RestaurantID, RestaurantName, City): This part (optional) defines the specific columns we're inserting values into. 
-- VALUES (12345, 'New Restaurant', 'New York City'): Here, we provide the actual data to be inserted. The first value (12345) goes into the "RestaurantID" column. The second value ('New Restaurant') goes into the "RestaurantName" column. The third value ('New York City') goes into the "City" column.

-- Query 1: Select All Columns from ZomatoData1

-- This query remains unchanged as it retrieves all columns from the table ZomatoData1.

SELECT * FROM [dbo].[ZomatoData1];

-- Query 2: Rolling/Moving Count of Restaurants in Indian Cities (Modified)
-- The original query calculates a cumulative sum of restaurant counts within each city, ordered by locality in descending order. However, a rolling/moving count typically refers to a windowed calculation over a specific timeframe (e.g., past week, month). Unfortunately, the provided data doesn't seem to have a date or timeframe column.
-- Here are two options depending on your intended use:

-- Option 1: Window Function with ROWS Clause (if applicable)

-- If your ZomatoData1 table has a column representing a timeframe (e.g., date of listing), you can modify the query to use the ROWS clause within the window function. This allows you to specify a window size for the moving count.
SELECT [COUNTRY_NAME],
       [City],
       [Locality],
       COUNT([Locality]) AS TOTAL_REST,
       SUM(COUNT([Locality])) OVER (PARTITION BY [City] ORDER BY [Date_Column] DESC ROWS n PRECEDING) AS ROLLING_COUNT
FROM [dbo].[ZomatoData1]
WHERE [COUNTRY_NAME] = 'INDIA'
GROUP BY [COUNTRY_NAME], [City], [Locality], [Date_Column];  -- Add Date_Column to GROUP BY

-- Replace 'n' with the desired window size (e.g., 1 for previous row, 2 for previous 2 rows)
-- Replace 'Date_Column' with the actual column name representing timeframe.

-- Option 2: Simple Rank-based Count (if no timeframe column)

-- If there's no timeframe column, you can achieve a basic order-dependent count by assigning a rank to each locality within a city.
SELECT [COUNTRY_NAME],
       [City],
       [Locality],
       COUNT([Locality]) AS TOTAL_REST,
       DENSE_RANK() OVER (PARTITION BY [City] ORDER BY [Locality] DESC) AS RANK_COUNT
FROM [dbo].[ZomatoData1]
WHERE [COUNTRY_NAME] = 'INDIA'
GROUP BY [COUNTRY_NAME], [City], [Locality];

-- This query uses the DENSE_RANK function, which assigns a unique rank to each locality within a city, starting from 1 and continuing without gaps. This provides a basic order-based count, but it's not a true rolling/moving count in the absence of a timeframe.

-- Query 3: View Creation (TOTAL_COUNT):

WITH CT1 AS (
  SELECT [COUNTRY_NAME], COUNT(CAST([RestaurantID] AS NUMERIC)) REST_COUNT
  FROM [dbo].[ZomatoData1]
  GROUP BY [COUNTRY_NAME]
)
SELECT A.[COUNTRY_NAME], A.[REST_COUNT],
       ROUND(CAST(A.[REST_COUNT] AS DECIMAL) / CAST(B.[TOTAL_REST] AS DECIMAL) * 100, 2) AS PERCENTAGE
FROM CT1 A
JOIN TOTAL_COUNT B ON A.[COUNTRY_NAME] = B.[COUNTRY_NAME]
ORDER BY 3 DESC;

--Explanation of CTE:
-- WITH CT1 AS: This clause defines the creation of the CTE named CT1. 
--SELECT [COUNTRY_NAME], COUNT(CAST([RestaurantID] AS NUMERIC)) REST_COUNT: This statement retrieves two columns from the ZomatoData1 table: [COUNTRY_NAME]: This column is directly selected. COUNT(CAST([RestaurantID] AS NUMERIC)): This expression calculates the count of restaurants for each country. CAST([RestaurantID] AS NUMERIC) ensures the RestaurantID (which might be a string) is converted to a numerical value before counting. The result of this SELECT statement is given the alias REST_COUNT.
 --FROM [dbo].[ZomatoData1]: This clause specifies the source table, which is ZomatoData1. 
--GROUP BY [COUNTRY_NAME]: This clause groups the results by the COUNTRY_NAME column. This ensures that the REST_COUNT is calculated for each unique country.

--What the CTE accomplishes: This CTE essentially pre-calculates the number of restaurants for each country in the ZomatoData1 table. It stores this information in a temporary result set named CT1.
--Explanation of Main Query: 
--SELECT A.[COUNTRY_NAME], A.[REST_COUNT], ...: This clause defines the columns to be retrieved in the final result set. A.[COUNTRY_NAME]: Selects the country name from the CTE (CT1, aliased as A). A.[REST_COUNT]: Selects the pre-calculated restaurant count for each country from the CTE. The third column (PERCENTAGE) is calculated within the expression (...). 
--FROM CT1 A: This clause specifies the first table in the join operation, which is the CTE CT1 aliased as A. 
--JOIN TOTAL_COUNT B ON A.[COUNTRY_NAME] = B.[COUNTRY_NAME]: This clause performs a join between CT1 (aliased as A) and the pre-created view TOTAL_COUNT (aliased as B). The join condition ensures that rows are matched based on the COUNTRY_NAME column existing in both tables. 
--ROUND(CAST(A.[REST_COUNT] AS DECIMAL) / CAST(B.[TOTAL_REST] AS DECIMAL) * 100, 2) AS PERCENTAGE: This expression calculates the percentage of restaurants for each country. Let's break it down: CAST(A.[REST_COUNT] AS DECIMAL): Converts the restaurant count from CT1 (which might be an integer) to a decimal value for accurate division. CAST(B.[TOTAL_REST] AS DECIMAL): Converts the total restaurant count from the TOTAL_COUNT view (which might be an integer) to a decimal value. The division (/) calculates the portion of restaurants in each country relative to the total number of restaurants. Multiplication by 100 (* 100) converts the result to a percentage. ROUND(..., 2) rounds the final percentage value to two decimal places. The entire expression is assigned the alias PERCENTAGE. 
--ORDER BY 3 DESC: This clause sorts the final result set by the calculated PERCENTAGE in descending order (highest percentage first).


