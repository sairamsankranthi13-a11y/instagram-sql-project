SELECT 
    h.tag_name AS Hashtag,
    p.post_id,
    CAST(p.caption AS VARCHAR(500)) AS caption,  -- ✅ add CAST here
    COUNT(DISTINCT l.like_id) AS total_likes,
    COUNT(DISTINCT c.comment_id) AS total_comments,
    COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id) AS engagement_score
FROM hashtags h
JOIN post_hashtags ph ON h.hashtag_id = ph.hashtag_id
JOIN posts p ON ph.post_id = p.post_id
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY h.tag_name, p.post_id, CAST(p.caption AS VARCHAR(500))  -- ✅ CAST here too
ORDER BY h.tag_name, engagement_score DESC;