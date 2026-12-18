(SELECT U.name AS results      
FROM Users AS U
JOIN MovieRating AS M
ON U.user_id = M.user_id
GROUP BY U.user_id, U.name
ORDER BY COUNT(*) DESC, U.name ASC
LIMIT 1)

UNION ALL

(SELECT title AS results
FROM Movies AS M
JOIN MovieRating AS MR
ON M.movie_id = MR.movie_id    
WHERE MR.created_at BETWEEN '2020-02-01' AND '2020-02-29'
GROUP BY M.movie_id, M.title
ORDER BY AVG(MR.rating) DESC, M.title ASC
LIMIT 1)
