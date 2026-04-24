-- Create table
CREATE TABLE stockdata (
    date DATE,
    open FLOAT,
    high FLOAT,
    low FLOAT,
    close FLOAT,
    volume INT
);
LOAD DATA INFILE 'Reliance.csv'
INTO TABLE stockdata
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(date, open, high, low, close, volume);

-- Basic query
SELECT date, close 
FROM stockdata
ORDER BY date;

-- Latest records
SELECT date, close 
FROM stockdata
ORDER BY date DESC
LIMIT 10;

-- Moving Average (7-day)
SELECT 
    date,
    close,
    AVG(close) OVER (
        ORDER BY date 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS moving_avg
FROM stockdata;

-- Yearly volume analysis
SELECT 
    YEAR(date) as year,
    SUM(volume) as total_volume
FROM stockdata
GROUP BY year;