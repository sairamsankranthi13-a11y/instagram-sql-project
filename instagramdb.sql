SELECT 
    u.username,
    COUNT(DISTINCT p.post_id) AS posts_made,
    COUNT(DISTINCT l.like_id) AS likes_given,
    COUNT(DISTINCT c.comment_id) AS comments_made,
    CASE 
        WHEN COUNT(DISTINCT p.post_id) >= 3 
         AND COUNT(DISTINCT l.like_id) >= 5 THEN 'Power User 💪'
        WHEN COUNT(DISTINCT p.post_id) = 0 
         AND COUNT(DISTINCT l.like_id) = 0 THEN 'Inactive 😴'
        ELSE 'Regular User'
    END AS user_type
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN likes l ON u.user_id = l.user_id
LEFT JOIN comments c ON u.user_id = c.user_id
GROUP BY u.user_id, u.username
ORDER BY posts_made DESC;