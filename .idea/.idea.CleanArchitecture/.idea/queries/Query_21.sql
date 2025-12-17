SELECT queryId, query,
       calls,
       (total_time || ' milliseconds')::INTERVAL AS total_time,
       (mean_time || ' milliseconds')::INTERVAL AS mean_time,
       max_time
FROM pg_stat_statements
where calls > 100
ORDER BY pg_stat_statements.mean_time DESC
LIMIT 25;

