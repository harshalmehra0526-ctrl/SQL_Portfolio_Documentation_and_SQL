
USE Chinook;

-- Q1. Who are the highest-spending customers?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    c.Country,
    ROUND(SUM(i.Total), 2) AS Total_Spending
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Country
ORDER BY Total_Spending DESC
LIMIT 10;

-- Q2. Who are the most frequent purchasers?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    COUNT(i.InvoiceId) AS Total_Purchases,
    ROUND(SUM(i.Total), 2) AS Total_Spending
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY Total_Purchases DESC
LIMIT 10;

-- Q3. Which customers have not purchased recently?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    c.Country,
    MAX(i.InvoiceDate) AS Last_Purchase_Date
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Country
HAVING
    MAX(i.InvoiceDate) IS NULL
    OR MAX(i.InvoiceDate) < (
        SELECT DATE_SUB(MAX(InvoiceDate), INTERVAL 6 MONTH)
        FROM Invoice
    )
ORDER BY Last_Purchase_Date;

-- Q4. Which countries have the highest-value customers?

SELECT
    c.Country,
    COUNT(DISTINCT c.CustomerId) AS Total_Customers,
    ROUND(AVG(CustomerSpending.Total_Spending), 2) AS Avg_Customer_Spending,
    ROUND(SUM(CustomerSpending.Total_Spending), 2) AS Total_Revenue
FROM Customer c
INNER JOIN (
    SELECT
        CustomerId,
        SUM(Total) AS Total_Spending
    FROM Invoice
    GROUP BY CustomerId
) AS CustomerSpending
    ON c.CustomerId = CustomerSpending.CustomerId
GROUP BY c.Country
ORDER BY Avg_Customer_Spending DESC;

-- Q5. What is the average lifetime spending per customer?

SELECT
    ROUND(AVG(Customer_Total), 2) AS Avg_Lifetime_Spending
FROM (
    SELECT
        CustomerId,
        SUM(Total) AS Customer_Total
    FROM Invoice
    GROUP BY CustomerId
) AS CustomerSpending;

-- Q6. Which music genres are the most popular among customers?

SELECT
    g.GenreId,
    g.Name AS Genre_Name,
    SUM(il.Quantity) AS Tracks_Purchased
FROM Genre g
INNER JOIN Track t
    ON g.GenreId = t.GenreId
INNER JOIN InvoiceLine il
    ON t.TrackId = il.TrackId
GROUP BY
    g.GenreId,
    g.Name
ORDER BY Tracks_Purchased DESC;

-- Q7. Which artists generate the highest revenue?

SELECT
    ar.ArtistId,
    ar.Name AS Artist_Name,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Total_Revenue
FROM Artist ar
INNER JOIN Album al
    ON ar.ArtistId = al.ArtistId
INNER JOIN Track t
    ON al.AlbumId = t.AlbumId
INNER JOIN InvoiceLine il
    ON t.TrackId = il.TrackId
GROUP BY
    ar.ArtistId,
    ar.Name
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Q8. Which tracks are purchased most frequently by customers?

SELECT
    t.TrackId,
    t.Name AS Track_Name,
    SUM(il.Quantity) AS Times_Purchased
FROM Track t
INNER JOIN InvoiceLine il
    ON t.TrackId = il.TrackId
GROUP BY
    t.TrackId,
    t.Name
ORDER BY Times_Purchased DESC
LIMIT 10;

-- Q9. How can customers be segmented into High, Medium, and Low Value groups?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    ROUND(SUM(i.Total), 2) AS Total_Spending,
    CASE
        WHEN SUM(i.Total) >= 40 THEN 'High Value'
        WHEN SUM(i.Total) >= 20 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Segment
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY Total_Spending DESC;

-- Q10. How can customers be ranked by their total spending within each country?

SELECT
    CustomerId,
    Customer_Name,
    Country,
    Total_Spending,
    RANK() OVER (
        PARTITION BY Country
        ORDER BY Total_Spending DESC
    ) AS Country_Rank
FROM (
    SELECT
        c.CustomerId,
        CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
        c.Country,
        ROUND(SUM(i.Total), 2) AS Total_Spending
    FROM Customer c
    INNER JOIN Invoice i
        ON c.CustomerId = i.CustomerId
    GROUP BY
        c.CustomerId,
        c.FirstName,
        c.LastName,
        c.Country
) AS CustomerTotals
ORDER BY
    Country,
    Country_Rank;
    
-- Q11. Which customers spend more than the average customer spending?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    ROUND(SUM(i.Total), 2) AS Total_Spending
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
HAVING SUM(i.Total) > (
    SELECT AVG(Customer_Total)
    FROM (
        SELECT
            SUM(Total) AS Customer_Total
        FROM Invoice
        GROUP BY CustomerId
    ) AS CustomerSpending
)
ORDER BY Total_Spending DESC;

-- Q12. Who are the top 3 highest-spending customers in each country?

SELECT
    CustomerId,
    Customer_Name,
    Country,
    Total_Spending,
    Country_Rank
FROM (
    SELECT
        CustomerId,
        Customer_Name,
        Country,
        Total_Spending,
        DENSE_RANK() OVER (
            PARTITION BY Country
            ORDER BY Total_Spending DESC
        ) AS Country_Rank
    FROM (
        SELECT
            c.CustomerId,
            CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
            c.Country,
            ROUND(SUM(i.Total), 2) AS Total_Spending
        FROM Customer c
        INNER JOIN Invoice i
            ON c.CustomerId = i.CustomerId
        GROUP BY
            c.CustomerId,
            c.FirstName,
            c.LastName,
            c.Country
    ) AS CustomerTotals
) AS RankedCustomers
WHERE Country_Rank <= 3
ORDER BY Country, Country_Rank;

-- Q13. Which customers have purchased tracks from multiple music genres?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    COUNT(DISTINCT t.GenreId) AS Different_Genres
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
INNER JOIN InvoiceLine il
    ON i.InvoiceId = il.InvoiceId
INNER JOIN Track t
    ON il.TrackId = t.TrackId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
HAVING COUNT(DISTINCT t.GenreId) > 1
ORDER BY Different_Genres DESC;

-- Q14. What percentage of the total store revenue does each customer contribute?

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS Customer_Name,
    ROUND(SUM(i.Total), 2) AS Customer_Revenue,
    ROUND(
        SUM(i.Total) * 100 / (
            SELECT SUM(Total)
            FROM Invoice
        ),
        2
    ) AS Revenue_Percentage
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY
    c.CustomerId,
    c.FirstName,
    c.LastName
ORDER BY Revenue_Percentage DESC;

-- Q15. How does the store's revenue accumulate over time?

WITH MonthlyRevenue AS (
    SELECT
        YEAR(InvoiceDate) AS Revenue_Year,
        MONTH(InvoiceDate) AS Revenue_Month,
        MONTHNAME(InvoiceDate) AS Month_Name,
        ROUND(SUM(Total), 2) AS Monthly_Revenue
    FROM Invoice
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate),
        MONTHNAME(InvoiceDate)
)
SELECT
    Revenue_Year,
    Revenue_Month,
    Month_Name,
    Monthly_Revenue,
    ROUND(
        SUM(Monthly_Revenue) OVER (
            ORDER BY Revenue_Year, Revenue_Month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS Cumulative_Revenue
FROM MonthlyRevenue
ORDER BY Revenue_Year, Revenue_Month;

-- Q16. Which month had the highest revenue?

SELECT
    YEAR(InvoiceDate) AS Revenue_Year,
    MONTH(InvoiceDate) AS Revenue_Month,
    MONTHNAME(InvoiceDate) AS Month_Name,
    ROUND(SUM(Total), 2) AS Monthly_Revenue
FROM Invoice
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate),
    MONTHNAME(InvoiceDate)
ORDER BY Monthly_Revenue DESC
LIMIT 1;