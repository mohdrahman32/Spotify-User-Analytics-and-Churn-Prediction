CREATE DATABASE spotify_analytics;
USE spotify_analytics;
SELECT COUNT(*) FROM spotify_users;        -- total rows
DESCRIBE spotify_users;                    -- column names & types
SELECT * FROM spotify_users LIMIT 5;       -- view a few rows
SELECT COUNT(DISTINCT user_id) FROM spotify_users;

-- Total users and churn counts
SELECT 
  COUNT(*) AS total_users,
  SUM(is_churned) AS total_churned,
  ROUND(AVG(is_churned)*100,2) AS churn_percent
FROM spotify_users;

-- Avg listening time by subscription
SELECT subscription_type, ROUND(AVG(listening_time),2) AS avg_listen_time, COUNT(*) AS users
FROM spotify_users
GROUP BY subscription_type
ORDER BY avg_listen_time DESC;

-- Churn rate by subscription
SELECT subscription_type, 
       COUNT(*) AS users,
       ROUND(AVG(is_churned)*100,2) AS churn_pct
FROM spotify_users
GROUP BY subscription_type
ORDER BY churn_pct DESC;

-- Churn by country (top 10)
SELECT country, COUNT(*) AS users, ROUND(AVG(is_churned)*100,2) AS churn_pct
FROM spotify_users
GROUP BY country
HAVING users >= 10
ORDER BY churn_pct DESC
LIMIT 10;

-- Device type vs skip rate
SELECT device_type, ROUND(AVG(skip_rate),2) AS avg_skip_rate, COUNT(*) AS users
FROM spotify_users
GROUP BY device_type;

-- Correlation between Ads and Churn
SELECT 
    CASE 
        WHEN ads_listened_per_week = 0 THEN 'No Ads'
        WHEN ads_listened_per_week BETWEEN 1 AND 10 THEN 'Low Ads'
        ELSE 'High Ads'
    END AS ad_level,
    ROUND(AVG(is_churned)*100,2) AS churn_rate,
    COUNT(*) AS users
FROM spotify_users
GROUP BY ad_level
ORDER BY churn_rate DESC;
