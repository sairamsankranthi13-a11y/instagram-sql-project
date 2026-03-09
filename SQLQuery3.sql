SELECT 
    u.username,
    CONVERT(VARCHAR(7), f.created_at, 120) AS month,  -- ✅ replaces FORMAT()
    COUNT(*) AS new_followers,
    SUM(COUNT(*)) OVER (
        PARTITION BY u.user_id 
        ORDER BY CONVERT(VARCHAR(7), f.created_at, 120)  -- ✅ replaces FORMAT()
    ) AS cumulative_followers
FROM follows f
JOIN users u ON f.followee_id = u.user_id
GROUP BY u.user_id, u.username, CONVERT(VARCHAR(7), f.created_at, 120)
ORDER BY u.username, month;