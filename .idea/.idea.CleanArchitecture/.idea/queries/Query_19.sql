SELECT pid, age(clock_timestamp(), query_start) AS duration, usename, state, wait_event_type, wait_event, query
FROM pg_stat_activity
WHERE wait_event_type = 'Lock'
ORDER BY duration DESC;


SELECT l."Id", l."Threshold", l."UpdatedAt", t."Id", t."LevelId", t."Obsolete", t."RewardId", t."Id0", t."ClothesId", t."Currency", t."CurrencyAmount", t."HairId", t."IsDraft", t."MakeupId", t."StickerAmount", t."StickerId", t."TattooId"
                FROM "Levels" AS l
                         LEFT JOIN (
                    SELECT l0."Id", l0."LevelId", l0."Obsolete", l0."RewardId", r."Id" AS "Id0", r."ClothesId", r."Currency", r."CurrencyAmount", r."HairId", r."IsDraft", r."MakeupId", r."StickerAmount", r."StickerId", r."TattooId"
                    FROM "LevelRewards" AS l0
                             INNER JOIN "Rewards" AS r ON l0."RewardId" = r."Id"
                    WHERE NOT (l0."Obsolete") AND NOT (r."IsDraft")
                ) AS t ON l."Id" = t."LevelId"
                ORDER BY l."Id", t."Id"