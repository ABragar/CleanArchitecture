SELECT queryId, query,
       calls,
       (total_time || ' milliseconds')::INTERVAL AS total_time,
       (mean_time || ' milliseconds')::INTERVAL AS mean_time,
       max_time
FROM pg_stat_statements
where calls > 100
ORDER BY pg_stat_statements.mean_time DESC
LIMIT 25;


explain analyse SELECT t1."Id", t1."AbTestGroupChallengeId", t1."Obsolete", t1."RewardId", t1."StarsThreshold", t1."Id0", t1."ClothesId", t1."Currency", t1."CurrencyAmount", t1."HairId", t1."IsDraft", t1."MakeupId", t1."StickerAmount", t1."StickerId", t1."TattooId", t."Id", l."Id", l0."Id", l1."Id", t0."Id", t0."Id0"
FROM (
         SELECT c."Id", c."CompletionDate", c."FullDescriptionId", c."NameId", c."LabelTextId"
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
         INNER JOIN (
    SELECT a."Id", a."ChallengeId", a0."Id" AS "Id0"
    FROM "AbTestGroupChallenges" AS a
             INNER JOIN "AbTestGroups" AS a0 ON a."AbTestGroupId" = a0."Id"
) AS t0 ON t."Id" = t0."ChallengeId"
         INNER JOIN (
    SELECT a1."Id", a1."AbTestGroupChallengeId", a1."Obsolete", a1."RewardId", a1."StarsThreshold", r."Id" AS "Id0", r."ClothesId", r."Currency", r."CurrencyAmount", r."HairId", r."IsDraft", r."MakeupId", r."StickerAmount", r."StickerId", r."TattooId"
    FROM "AbTestGroupChallengeRewards" AS a1
             INNER JOIN "Rewards" AS r ON a1."RewardId" = r."Id"
    WHERE NOT (a1."Obsolete") AND NOT (r."IsDraft")
) AS t1 ON t0."Id" = t1."AbTestGroupChallengeId"
ORDER BY t."CompletionDate", t."Id", l."Id", l0."Id", l1."Id", t0."Id", t0."Id0"

