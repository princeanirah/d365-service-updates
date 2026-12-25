-- Ten slowest queries by average time
SELECT TOP 10 qs.execution_count AS TimesRun,
       qs.total_elapsed_time / qs.execution_count / 1000 AS AvgMs,
       qs.total_logical_reads / qs.execution_count AS AvgReads,
       LEFT(st.text, 200) AS QueryText
FROM   sys.dm_exec_query_stats AS qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) AS st
ORDER BY AvgMs DESC;
