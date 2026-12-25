-- Find duplicates before a new unique index does
SELECT DATAAREAID, KEYFIELD, COUNT(*) AS Copies
FROM   dbo.YOURTABLE
GROUP BY DATAAREAID, KEYFIELD
HAVING COUNT(*) > 1
ORDER BY Copies DESC;
