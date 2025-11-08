-- 1. Create Table:
drop table restaurants;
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

-- 2. Insert Values:
INSERT INTO Restaurants (RestaurantID, RestaurantName, CountryCode, City, Address, Locality, LocalityVerbose, Cuisines, Currency, Has_Table_booking, Has_Online_delivery, Is_delivering_now, Switch_to_order_menu, Price_range, Votes, Average_Cost_for_two, Rating)
VALUES
  (6317637, 'Le Petit Souffle', 162, 'Makati City', 'Third Floor| Century City Mall| Kalayaan Avenue| Poblacion| Makati City', 'Poblacion', 'Makati City,Century City Mall| Poblacion| Makati City,Century City Mall| Poblacion| Makati City', 'French| Japanese| Desserts', 'Botswana Pula(P)', 'Yes', 'No', 'No', 'No', 3, 314, 1100, 4.8),
  (6304287, 'Izakaya Kikufuji', 162, 'Makati City', 'Little Tokyo| 2277 Chino Roces Avenue| Legaspi Village| Makati City', 'Legaspi Village', 'Makati City,Little Tokyo| Legaspi Village| Makati City,Little Tokyo| Legaspi Village| Makati City', 'Japanese', 'Botswana Pula(P)', 'Yes', 'No', 'No', 'No', 3, 591, 1200, 4.5),
  (6300002, 'Heat - Edsa Shangri-La', 162, 'Mandaluyong City', 'Edsa Shangri-La| 1 Garden Way| Ortigas| Mandaluyong City', 'Ortigas', 'Edsa Shangri-La| Ortigas| Mandaluyong City', 'Multi-Cuisine', 'Botswana Pula(P)', 'Yes', 'No', 'No', 'No', 3, 123, 2500, 4.6);

-- Query 1: Select All Columns from Restaurants

SELECT * FROM Restaurants;

-- Query 2: Rolling/Moving Count of Restaurants in Indian Cities (Modified)
-- There's no date column provided, so a true rolling/moving count cannot be achieved. 
-- We can provide a count of restaurants per city instead.

SELECT CountryCode, City, COUNT(*) AS TotalRestaurants
FROM Restaurants
WHERE CountryCode = 162  -- Assuming 162 is the CountryCode for India
GROUP BY CountryCode, City
ORDER BY TotalRestaurants DESC;

-- Query 3: View Creation (TOTAL_COUNT):

CREATE VIEW TOTAL_COUNT AS
SELECT CountryCode, COUNT(*) AS TotalRestaurants
FROM Restaurants
GROUP BY CountryCode;
drop view total_count;

-- Explanation of View Creation: 
-- This view stores the total count of restaurants for each country code.

-- Query for Percentage Calculation:

SELECT R.CountryCode, R.City, R.TotalRestaurants, TC.TotalRestaurants AS TotalRestaurantsInCountry,
       ROUND(CAST(R.TotalRestaurants AS DECIMAL) / CAST(TC.TotalRestaurants AS DECIMAL) * 100, 2) AS Percentage
FROM (
    SELECT CountryCode, City, COUNT(*) AS TotalRestaurants
    FROM Restaurants
    GROUP BY CountryCode, City
) AS R
JOIN TOTAL_COUNT TC ON R.CountryCode = TC.CountryCode;