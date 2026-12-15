SELECT 
    MAX(num) AS num
FROM (
    SELECT 
        num,
        COUNT(*) AS C
    FROM MyNumbers
    GROUP BY num
) T
WHERE C = 1;