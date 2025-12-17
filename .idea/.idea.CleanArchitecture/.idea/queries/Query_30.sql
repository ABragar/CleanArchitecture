select * from "AbTestGroupChallenges" abc
left join "AbTestGroups" abg on abc."AbTestGroupId" = abg."Id"
left join "AbTestGroupUsers" abgu on abg."Id" = abgu."AbTestGroupId"
left join "Rewards" on abc."RewardId" = "Rewards"."Id"


SELECT queryId, query,
       calls,
       (total_time || ' milliseconds')::INTERVAL AS total_time,
       (mean_time || ' milliseconds')::INTERVAL AS mean_time,
       max_time
FROM pg_stat_statements
where calls > 100
ORDER BY pg_stat_statements.total_time DESC
LIMIT 25;