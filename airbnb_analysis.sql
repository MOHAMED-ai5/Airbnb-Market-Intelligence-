-- 1. Key Performance Indicators (KPIs) Cards
SELECT 
    COUNT(*) as Total_Properties,
    ROUND(AVG(realSum), 2) as Overall_Avg_Price,
    ROUND(AVG(guest_satisfaction_overall), 1) as Overall_Avg_Satisfaction
FROM listings_temp;

-- 2. -- Room Type Analysis for Donut Chart
SELECT 
    room_type, 
    COUNT(*) as Total_Listings, 
    ROUND(AVG(realSum), 2) as Avg_Price,
    ROUND(AVG(guest_satisfaction_overall), 1) as Avg_Satisfaction
FROM listings_temp
GROUP BY room_type
ORDER BY Total_Listings DESC;

-- 3. -- Bedroom Analysis for Bar Chart
SELECT 
    bedrooms, 
    COUNT(*) as Total_Listings, 
    ROUND(AVG(realSum), 2) as Avg_Price,
    ROUND(AVG(guest_satisfaction_overall), 1) as Avg_Satisfaction
FROM listings_temp
WHERE bedrooms IS NOT NULL
GROUP BY bedrooms
ORDER BY bedrooms;

-- 4. -- Superhost Comparison
SELECT 
    CASE WHEN host_is_superhost = 1 THEN 'Superhost' ELSE 'Regular Host' END as Host_Type,
    COUNT(*) as Total_Listings,
    ROUND(AVG(realSum), 2) as Avg_Price,
    ROUND(AVG(guest_satisfaction_overall), 1) as Avg_Satisfaction
FROM listings_temp
GROUP BY host_is_superhost;

-- 5. -- Cleanliness vs Customer Satisfaction Analysis
SELECT 
    cleanliness_rating,
    COUNT(*) as Total_Listings,
    ROUND(AVG(realSum), 2) as Avg_Price,
    ROUND(AVG(guest_satisfaction_overall), 1) as Avg_Satisfaction
FROM listings_temp
WHERE cleanliness_rating IS NOT NULL
GROUP BY cleanliness_rating
ORDER BY cleanliness_rating DESC;

-- 6. Analysis of city performance (very important for Maps or Bar Charts)
SELECT 
    city, 
    COUNT(*) as Total_Listings, 
    ROUND(AVG(realSum), 2) as Avg_Price,
    ROUND(AVG(guest_satisfaction_overall), 1) as Avg_Satisfaction
FROM listings_temp
WHERE city IS NOT NULL
GROUP BY city
ORDER BY Avg_Price DESC;

-- 7. Segmentation of apartments into price categories (Segmentation)
 
SELECT 
    CASE 
        WHEN realSum < 150 THEN 'Budget'
        WHEN realSum BETWEEN 150 AND 350 THEN 'Mid-Range'
        ELSE 'Luxury'
    END as Price_Segment,
    COUNT(*) as Total_Listings,
    ROUND(AVG(guest_satisfaction_overall), 1) as Avg_Satisfaction
FROM listings_temp
GROUP BY 
    CASE 
        WHEN realSum < 150 THEN 'Budget'
        WHEN realSum BETWEEN 150 AND 350 THEN 'Mid-Range'
        ELSE 'Luxury'
    END
ORDER BY Total_Listings DESC;

-- 8. Value for Money Index
SELECT 
    room_type,
    ROUND(AVG(guest_satisfaction_overall / NULLIF(realSum, 0)) * 100, 2) as Value_Index
FROM listings_temp
GROUP BY room_type
ORDER BY Value_Index DESC;
