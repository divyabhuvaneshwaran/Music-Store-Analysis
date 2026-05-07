Use music_store;
-- ═══════════════════════════════════════════════
-- Q1: Best Selling Artist
-- Business use: Stock more records from top artists
-- ═══════════════════════════════════════════════
SELECT 
    ca.name AS Artist,
    COUNT(cil.invoice_line_id) AS Tracks_Sold,
    ROUND(SUM(cil.unit_price * cil.quantity), 2) AS Total_Revenue
FROM cleaned_invoice_line cil
JOIN cleaned_track ct ON cil.track_id = ct.track_id
JOIN cleaned_album2 cal ON ct.album_id = cal.album_id
JOIN cleaned_artist ca ON cal.artist_id = ca.artist_id
GROUP BY ca.artist_id, ca.name
ORDER BY Tracks_Sold DESC
LIMIT 10;

-- ═══════════════════════════════════════════════
-- Q2: Most Purchased Tracks
-- Business use: Analyse music taste of customers
-- ═══════════════════════════════════════════════
SELECT 
    ct.name AS Track,
    ca.name AS Artist,
    cg.name AS Genre,
    COUNT(cil.invoice_line_id) AS Times_Purchased
FROM cleaned_invoice_line cil
JOIN cleaned_track ct ON cil.track_id = ct.track_id
JOIN cleaned_album2 cal ON ct.album_id = cal.album_id
JOIN cleaned_artist ca ON cal.artist_id = ca.artist_id
JOIN cleaned_genre cg ON ct.genre_id = cg.genre_id
GROUP BY ct.track_id, ct.name, ca.name, cg.name
ORDER BY Times_Purchased DESC
LIMIT 10;

-- ═══════════════════════════════════════════════
-- Q3: Most Preferred Artist by Country
-- Business use: Stock country-specific artist records
-- ═══════════════════════════════════════════════
SELECT 
    ci.billing_country AS Country,
    ca.name AS Artist,
    COUNT(cil.invoice_line_id) AS Tracks_Purchased
FROM cleaned_invoice_line cil
JOIN cleaned_invoice ci ON cil.invoice_id = ci.invoice_id
JOIN cleaned_track ct ON cil.track_id = ct.track_id
JOIN cleaned_album2 cal ON ct.album_id = cal.album_id
JOIN cleaned_artist ca ON cal.artist_id = ca.artist_id
GROUP BY ci.billing_country, ca.artist_id, ca.name
ORDER BY ci.billing_country, Tracks_Purchased DESC
LIMIT 20;

-- ═══════════════════════════════════════════════
-- Q3 UPGRADED: Top Artist per Country
-- Business use: Country-specific stocking strategy
-- ═══════════════════════════════════════════════
WITH country_artist_sales AS (
    SELECT 
        ci.billing_country AS Country,
        ca.name AS Artist,
        COUNT(cil.invoice_line_id) AS Tracks_Purchased
    FROM cleaned_invoice_line cil
    JOIN cleaned_invoice ci ON cil.invoice_id = ci.invoice_id
    JOIN cleaned_track ct ON cil.track_id = ct.track_id
    JOIN cleaned_album2 cal ON ct.album_id = cal.album_id
    JOIN cleaned_artist ca ON cal.artist_id = ca.artist_id
    GROUP BY ci.billing_country, ca.artist_id, ca.name
),
ranked AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY Country 
            ORDER BY Tracks_Purchased DESC
        ) AS rnk
    FROM country_artist_sales
)
SELECT Country, Artist, Tracks_Purchased
FROM ranked
WHERE rnk = 1
ORDER BY Tracks_Purchased DESC;

-- ═══════════════════════════════════════════════
-- Q4: Customer with Maximum Purchases
-- Business use: Understand what drives high-value 
-- customers and replicate the strategy
-- ═══════════════════════════════════════════════
SELECT 
    cc.customer_id,
    CONCAT(cc.first_name, ' ', cc.last_name) AS Customer_Name,
    cc.country,
    cc.email,
    COUNT(cil.invoice_line_id) AS Total_Tracks_Bought,
    ROUND(SUM(cil.unit_price * cil.quantity), 2) AS Total_Spent
FROM cleaned_customer cc
JOIN cleaned_invoice ci ON cc.customer_id = ci.customer_id
JOIN cleaned_invoice_line cil ON ci.invoice_id = cil.invoice_id
GROUP BY cc.customer_id, cc.first_name, cc.last_name, 
         cc.country, cc.email
ORDER BY Total_Spent DESC
LIMIT 10;

-- ═══════════════════════════════════════════════
-- Q5: Least Active Customers
-- Business use: Identify unhappy/disengaged customers
-- Get feedback to improve business strategy
-- ═══════════════════════════════════════════════
SELECT 
    cc.customer_id,
    CONCAT(cc.first_name, ' ', cc.last_name) AS Customer_Name,
    cc.country,
    cc.email,
    COUNT(DISTINCT ci.invoice_id) AS Total_Invoices,
    COUNT(cil.invoice_line_id) AS Total_Tracks_Bought,
    ROUND(SUM(cil.unit_price * cil.quantity), 2) AS Total_Spent,
    MIN(ci.invoice_date) AS First_Purchase,
    MAX(ci.invoice_date) AS Last_Purchase,
    DATEDIFF(MAX(ci.invoice_date), 
             MIN(ci.invoice_date)) AS Days_Active
FROM cleaned_customer cc
JOIN cleaned_invoice ci ON cc.customer_id = ci.customer_id
JOIN cleaned_invoice_line cil ON ci.invoice_id = cil.invoice_id
GROUP BY cc.customer_id, cc.first_name, cc.last_name,
         cc.country, cc.email
ORDER BY Total_Tracks_Bought ASC
LIMIT 10;

-- ═══════════════════════════════════════════════
-- Q6: Genre with Most Sales
-- Business use: Stock more of preferred genres
-- Modify future inventory based on customer taste
-- ═══════════════════════════════════════════════
SELECT 
    cg.name AS Genre,
    COUNT(cil.invoice_line_id) AS Tracks_Sold,
    ROUND(SUM(cil.unit_price * cil.quantity), 2) AS Total_Revenue,
    ROUND(SUM(cil.unit_price * cil.quantity) * 100.0 / 
        (SELECT SUM(unit_price * quantity) 
         FROM cleaned_invoice_line), 2) AS Revenue_Pct
FROM cleaned_invoice_line cil
JOIN cleaned_track ct ON cil.track_id = ct.track_id
JOIN cleaned_genre cg ON ct.genre_id = cg.genre_id
GROUP BY cg.genre_id, cg.name
ORDER BY Tracks_Sold DESC;

-- ═══════════════════════════════════════════════
-- Q7: Most Popular Genre by Country
-- Business use: Restock store with genres that
-- specific country customers prefer
-- ═══════════════════════════════════════════════
WITH country_genre_sales AS (
    SELECT 
        ci.billing_country AS Country,
        cg.name AS Genre,
        COUNT(cil.invoice_line_id) AS Tracks_Sold
    FROM cleaned_invoice_line cil
    JOIN cleaned_invoice ci ON cil.invoice_id = ci.invoice_id
    JOIN cleaned_track ct ON cil.track_id = ct.track_id
    JOIN cleaned_genre cg ON ct.genre_id = cg.genre_id
    GROUP BY ci.billing_country, cg.genre_id, cg.name
),
ranked AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY Country
            ORDER BY Tracks_Sold DESC
        ) AS rnk
    FROM country_genre_sales
)
SELECT 
    Country,
    Genre,
    Tracks_Sold
FROM ranked
WHERE rnk = 1
ORDER BY Tracks_Sold DESC;