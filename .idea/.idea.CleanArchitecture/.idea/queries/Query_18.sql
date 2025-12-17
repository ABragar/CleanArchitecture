select date("SubmissionDate"), count(*) 
from "UserChallenges"
where "SubmissionDate" between '2025-02-20' and '2025-03-25'
group by date("SubmissionDate")

select "AbTestGroupId", count(*)
from "AbTestGroupUsers" 
group by "AbTestGroupId"


SELECT relname AS table_name,
       seq_scan, seq_tup_read, idx_scan, idx_tup_fetch
FROM pg_stat_user_tables
ORDER BY seq_scan DESC;