SELECT
ROUND(
    CAST(
        COUNT(DISTINCT A.player_id) AS FLOAT
    ) /
    (SELECT COUNT(DISTINCT player_id)
     FROM Activity),
    2
) AS fraction
FROM Activity A
JOIN Activity B
ON A.player_id = B.player_id
AND DATEDIFF(DAY, A.event_date, B.event_date) = 1
AND A.event_date = (
    SELECT MIN(event_date)
    FROM Activity C
    WHERE C.player_id = A.player_id
)