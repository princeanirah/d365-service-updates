-- Health check before an update (read-only)
SELECT 'Database size (GB)' AS Checking,
       CAST(SUM(size) * 8.0 / 1024 / 1024 AS DECIMAL(10,2)) AS Result
FROM   sys.database_files
UNION ALL
SELECT 'Active users, last 30 days', COUNT(DISTINCT USERID)
FROM   dbo.SYSUSERLOG
WHERE  CREATEDDATETIME >= DATEADD(DAY, -30, GETUTCDATE())
UNION ALL
SELECT 'Failed batch jobs, last 24 hours', COUNT(*)
FROM   dbo.BATCHJOBHISTORY
WHERE  STATUS = 3   -- 3 = Error
  AND  STARTDATETIME >= DATEADD(DAY, -1, GETUTCDATE());
