CREATE DATABASE zomato_etl;
USE zomato_etl;
SHOW DATABASES;

USE zomato_etl;

CREATE TABLE restaurants (
    Restaurant_ID INT AUTO_INCREMENT PRIMARY KEY,
    Restaurant_Name VARCHAR(255),
    City VARCHAR(100),
    Locality VARCHAR(255),
    Rating FLOAT,
    Votes FLOAT,
    Average_Cost FLOAT,
    Cuisine TEXT,
    Online_Order VARCHAR(20),
    Table_Booking VARCHAR(20),
    Price_Per_Person FLOAT,
    Pricing_Tier VARCHAR(50)
);

DESCRIBE restaurants;

USE zomato_etl;

#1. Count total restaurants.
SELECT COUNT(*) AS Total_Restaurants
FROM restaurants;


#2. Count restaurants city-wise.
SELECT City, COUNT(*) AS Total_Restaurants
FROM restaurants
GROUP BY City;


#3. Find average restaurant rating in each city.
SELECT City, ROUND(AVG(Rating), 2) AS Average_Rating
FROM restaurants
WHERE Rating IS NOT NULL
GROUP BY City;


#4. Find average price per person in each city.
SELECT City, ROUND(AVG(Price_Per_Person), 2) AS Average_Price
FROM restaurants
WHERE Price_Per_Person IS NOT NULL
GROUP BY City;


#5. Find the top 10 restaurants with the highest votes.
SELECT Restaurant_Name, City, Locality, Rating, Votes
FROM restaurants
ORDER BY Votes DESC
LIMIT 10;


#6. Count pricing tiers city-wise.
SELECT City, Pricing_Tier, COUNT(*) AS Total_Restaurants
FROM restaurants
GROUP BY City, Pricing_Tier
ORDER BY City;


#7. Find the 10 most expensive restaurants.
SELECT Restaurant_Name, City, Price_Per_Person
FROM restaurants
WHERE Price_Per_Person IS NOT NULL
ORDER BY Price_Per_Person DESC
LIMIT 10;


#8. Find the 10 cheapest restaurants.
SELECT Restaurant_Name, City, Price_Per_Person
FROM restaurants
WHERE Price_Per_Person IS NOT NULL
ORDER BY Price_Per_Person ASC
LIMIT 10;


#9. Find restaurants with ratings above 4 and prices below ₹500.
SELECT Restaurant_Name, City, Rating, Price_Per_Person
FROM restaurants
WHERE Rating >= 4
AND Price_Per_Person <= 500
ORDER BY Rating DESC;


#10. Find average price for each pricing tier.
SELECT Pricing_Tier,
       ROUND(AVG(Price_Per_Person), 2) AS Average_Price
FROM restaurants
WHERE Price_Per_Person IS NOT NULL
GROUP BY Pricing_Tier;


#11. Find the city with the highest average restaurant price.
SELECT City,
       ROUND(AVG(Price_Per_Person), 2) AS Average_Price
FROM restaurants
WHERE Price_Per_Person IS NOT NULL
GROUP BY City
ORDER BY Average_Price DESC
LIMIT 1;


#12. Find the top 10 highest-rated restaurants.
SELECT Restaurant_Name, City, Rating
FROM restaurants
WHERE Rating IS NOT NULL
ORDER BY Rating DESC
LIMIT 10;


#13. Find restaurants with ratings below 3.
SELECT Restaurant_Name, City, Rating
FROM restaurants
WHERE Rating < 3
ORDER BY Rating ASC;


#14. Count restaurants rating-wise.
SELECT Rating, COUNT(*) AS Total_Restaurants
FROM restaurants
WHERE Rating IS NOT NULL
GROUP BY Rating
ORDER BY Rating DESC;


#15. Find the average rating of Budget restaurants.
SELECT ROUND(AVG(Rating), 2) AS Average_Rating
FROM restaurants
WHERE Pricing_Tier = 'Budget'
AND Rating IS NOT NULL;


#16. Find restaurants with ratings above 4.5 and at least 100 votes.
SELECT Restaurant_Name, City, Rating, Votes
FROM restaurants
WHERE Rating > 4.5
AND Votes >= 100
ORDER BY Rating DESC, Votes DESC;


#17. Find the top 10 localities with the highest number of restaurants.
SELECT City, Locality,
       COUNT(*) AS Total_Restaurants
FROM restaurants
GROUP BY City, Locality
ORDER BY Total_Restaurants DESC
LIMIT 10;


#18. Find the average rating of restaurants in each locality.
SELECT City, Locality,
       ROUND(AVG(Rating), 2) AS Average_Rating
FROM restaurants
WHERE Rating IS NOT NULL
GROUP BY City, Locality
ORDER BY Average_Rating DESC;


#19. Find localities with more than 50 restaurants.
SELECT City, Locality,
       COUNT(*) AS Total_Restaurants
FROM restaurants
GROUP BY City, Locality
HAVING COUNT(*) > 50
ORDER BY Total_Restaurants DESC;


#20. Find the most expensive locality in each city.
SELECT City, Locality,
       ROUND(AVG(Price_Per_Person), 2) AS Average_Price
FROM restaurants
WHERE Price_Per_Person IS NOT NULL
GROUP BY City, Locality
ORDER BY City, Average_Price DESC;
