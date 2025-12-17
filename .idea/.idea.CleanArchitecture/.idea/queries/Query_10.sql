SELECT queryId, query,
       calls,
       (total_time || ' milliseconds')::INTERVAL AS total_time,
       (mean_time || ' milliseconds')::INTERVAL AS mean_time,
       max_time
FROM pg_stat_statements
where calls > 100
ORDER BY pg_stat_statements.mean_time DESC
LIMIT 25;

SELECT pg_stat_statements_reset();


explain analyse SELECT t."Id", t."ActualCompletionDate", t."ActualVotingDate", t."CalculationStatus", t."CollectionId", t."CompletionDate", t."EnteringPrice", t."EnteringPriceCurrency", t."EnteringRewardAmount", t."EnteringRewardCurrency", t."FullDescriptionId", t."IsDraft", t."IsResultsAddedToLeaderboard", t."IsVoting", t."NameId", t."OriginalChallengeId", t."ResultsCalculated", t."StartDate", t."Tag", t."UploadedImageType", t."Version", t."VotingDate", t."LabelColorId", t."LabelTextId", l."Id", l0."Id", l1."Id"
FROM (
         SELECT c."Id", c."ActualCompletionDate", c."ActualVotingDate", c."CalculationStatus", c."CollectionId", c."CompletionDate", c."EnteringPrice", c."EnteringPriceCurrency", c."EnteringRewardAmount", c."EnteringRewardCurrency", c."FullDescriptionId", c."IsDraft", c."IsResultsAddedToLeaderboard", c."IsVoting", c."NameId", c."OriginalChallengeId", c."ResultsCalculated", c."StartDate", c."Tag", c."UploadedImageType", c."Version", c."VotingDate", c."LabelColorId", c."LabelTextId"
         FROM "Challenges" AS c
         WHERE NOT (c."IsDraft") AND c."ResultsCalculated" AND EXISTS (
             SELECT 1
             FROM "UserChallenges" AS u
             WHERE c."Id" = u."ChallengeId" AND u."ProfileId" = 9 AND (NOT (u."IsViewed") OR EXISTS (
                 SELECT 1
                 FROM "UserChallengeRewards" AS u0
                 WHERE u."Id" = u0."UserChallengeId" AND NOT (u0."Claimed") AND NOT (u0."Obsolete"))))
         ORDER BY c."CompletionDate"
         LIMIT 1
     ) AS t
         LEFT JOIN "Localizables" AS l ON t."LabelTextId" = l."Id"
         INNER JOIN "Localizables" AS l0 ON t."NameId" = l0."Id"
         INNER JOIN "Localizables" AS l1 ON t."FullDescriptionId" = l1."Id"
ORDER BY t."CompletionDate", t."Id", l."Id", l0."Id", l1."Id"



