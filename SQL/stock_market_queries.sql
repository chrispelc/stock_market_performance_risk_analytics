CREATE TABLE stock_prices (
    date DATE,
    ticker VARCHAR(10),
    open NUMERIC,
    high NUMERIC,
    low NUMERIC,
    close NUMERIC,
    volume BIGINT
);

/* Data check */
SELECT * FROM stock_prices
LIMIT 12;

SELECT COUNT(*) FROM stock_prices;

/* Number of records per company*/
SELECT ticker, COUNT(*) AS trading_days
FROM stock_prices
GROUP BY ticker
ORDER BY trading_days DESC;

/* Average closing price */
SELECT ticker,
       ROUND(AVG(close),2) AS avg_close
FROM stock_prices
GROUP BY ticker
ORDER BY avg_close DESC;

/* The largest volume */
SELECT ticker,
       MAX(volume) AS peak_volume
FROM stock_prices
GROUP BY ticker
ORDER BY peak_volume DESC;

CREATE TABLE company_info (
    ticker VARCHAR(10),
    company_name VARCHAR(50),
    sector VARCHAR(50)
);

INSERT INTO company_info VALUES
('MSFT','Microsoft','Technology'),
('NVDA','Nvidia','Semiconductors'),
('TSLA','Tesla','Automotive'),
('AMZN','Amazon','E-Commerce'),
('JPM','JPMorgan','Banking');

SELECT
    s.ticker,
    c.company_name,
    c.sector,
    ROUND(AVG(s.close),2) AS avg_price
FROM stock_prices s
JOIN company_info c ON s.ticker = c.ticker
GROUP BY s.ticker, c.company_name, c.sector
ORDER BY avg_price DESC;