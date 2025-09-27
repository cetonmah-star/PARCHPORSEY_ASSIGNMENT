
-- Filter contact through Organic and Adwords channels occurred within 2016  

SELECT * FROM web_events
WHERE channel IN ('Organic', 'Adwords')  
AND occurred_at >= '2016-01-01 00:00:00' AND occurred_at <= '2016-12-31 23:59:59'
ORDER BY occurred_at DESC;

-- fetch  all companies that their names did not start with 'C' and end with 'S'

SELECT * FROM accounts
WHERE name NOT LIKE 'C%' 
AND name NOT LIKE '%S';


-- fetch orders that standard_qty is zero while gloss_qty or poster_qty is over 1000

SELECT * FROM orders
WHERE standard_qty = 0 
AND (gloss_qty > 1000 
OR poster_qty > 1000);


-- fetch primary point of contact that starts with 'T' or 'E' ordered alphabetically

SELECT * FROM accounts
WHERE primary_poc LIKE 'T%'
OR primary_poc LIKE 'E%'
ORDER BY primary_poc ASC;

-- Retrieve the total number of unique sales reps and unique accounts

SELECT DISTINCT name, sales_rep_id
FROM accounts;

-- fetch the website and primary point of contact for these acounts:
-- Walmart, Target, and Nordstrom.

SELECT website, primary_poc
FROM accounts
WHERE name IN ('Walmart','Target', 'Nordstrom');
