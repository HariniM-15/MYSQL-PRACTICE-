-- Create a database (safe if you’re starting fresh)
CREATE DATABASE IF NOT EXISTS practice;
USE practice;

-- Create a simple sales table
DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
  id INT PRIMARY KEY AUTO_INCREMENT,
  country VARCHAR(50),
  amount INT
);

-- Insert sample data
INSERT INTO sales (country, amount) VALUES
('India', 1200000),
('USA', 950000),
('UK', 500000),
('India', 300000);

-- View all data
SELECT * FROM sales;

-- Aggregate by country
SELECT country, SUM(amount) AS total_sales
FROM sales
GROUP BY country
ORDER BY total_sales DESC;

-- Filter example
SELECT *
FROM sales
WHERE amount > 600000
ORDER BY amount DESC;
