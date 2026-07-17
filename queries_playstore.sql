-- Query 1: Find the app with ID 1880.
SELECT * FROM analytics WHERE id = 1880;

-- Query 2: Find IDs and names for apps updated on August 1, 2018.
SELECT id, app_name FROM analytics WHERE last_updated = DATE '2018-08-01';

-- Query 3: Count apps in each category.
SELECT category, COUNT(*) AS app_count
FROM analytics
GROUP BY category;

-- Query 4: Find the five most-reviewed apps.
SELECT app_name, reviews
FROM analytics
ORDER BY reviews DESC
LIMIT 5;

-- Query 5: Find the most-reviewed app rated at least 4.8.
SELECT app_name, reviews
FROM analytics
WHERE rating >= 4.8
ORDER BY reviews DESC
LIMIT 1;

-- Query 6: Find the average rating per category, highest first.
SELECT category, AVG(rating) AS average_rating
FROM analytics
GROUP BY category
ORDER BY average_rating DESC;

-- Query 7: Find the most expensive app rated below 3.
SELECT app_name, price, rating
FROM analytics
WHERE rating < 3
ORDER BY price DESC
LIMIT 1;

-- Query 8: Find rated apps with at most 50 minimum installs, highest rated first.
SELECT *
FROM analytics
WHERE min_installs <= 50 AND rating IS NOT NULL
ORDER BY rating DESC;

-- Query 9: Find apps rated below 3 with at least 10,000 reviews.
SELECT app_name
FROM analytics
WHERE rating < 3 AND reviews >= 10000;

-- Query 10: Find the ten most-reviewed apps costing $0.10 through $1.00.
SELECT app_name, reviews
FROM analytics
WHERE price BETWEEN 0.10 AND 1.00
ORDER BY reviews DESC
LIMIT 10;

-- Query 11: Find the most out-of-date app.
SELECT *
FROM analytics
ORDER BY last_updated ASC
LIMIT 1;

-- Query 12: Find the most expensive app.
SELECT *
FROM analytics
ORDER BY price DESC
LIMIT 1;

-- Query 13: Count all reviews in the Google Play Store.
SELECT SUM(reviews) AS total_reviews
FROM analytics;

-- Query 14: Find categories with more than 300 apps.
SELECT category, COUNT(*) AS app_count
FROM analytics
GROUP BY category
HAVING COUNT(*) > 300;

-- Query 15: Find the largest minimum-installs-to-reviews proportion.
SELECT app_name, reviews, min_installs,
       min_installs::NUMERIC / reviews AS install_review_proportion
FROM analytics
WHERE min_installs >= 100000 AND reviews > 0
ORDER BY install_review_proportion DESC
LIMIT 1;
