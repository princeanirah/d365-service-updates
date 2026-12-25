# Automated health check for a sandbox after an update
$Url    = 'https://your-sandbox.sandbox.operations.dynamics.com'
$Sql    = @{ ServerInstance = 'server.database.windows.net'
             Database = 'your-db'; Credential = (Get-Credential) }
$Issues = @()

# 1. Does the site respond?
try   { $r = Invoke-WebRequest $Url -UseBasicParsing -TimeoutSec 30
        Write-Host "Site responded: $($r.StatusCode)" -Fore Green }
catch { $Issues += "Site: $($_.Exception.Message)" }

# 2. Are queries blocked, or batch jobs failing?
$q = "SELECT (SELECT COUNT(*) FROM sys.dm_exec_requests
              WHERE blocking_session_id > 0) AS Blocked,
             (SELECT COUNT(*) FROM dbo.BATCHJOBHISTORY
              WHERE STATUS = 3 AND STARTDATETIME >=
              DATEADD(HOUR, -1, GETUTCDATE())) AS FailedJobs"
try   { $db = Invoke-Sqlcmd @Sql -Query $q -ErrorAction Stop
        if ($db.Blocked -gt 10)   { $Issues += "Blocked: $($db.Blocked)" }
        if ($db.FailedJobs -gt 0) { $Issues += "Failed: $($db.FailedJobs)" } }
catch { $Issues += "Database: $($_.Exception.Message)" }

# 3. Save a dated report and show the result
[pscustomobject]@{ Checked = (Get-Date); Issues = $Issues } |
    ConvertTo-Json | Out-File "Health-$(Get-Date -f yyyyMMdd-HHmm).json"
if ($Issues) { $Issues | Write-Warning } else { 'All checks passed' }
