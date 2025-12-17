explain SELECT t2."Id", t2."AbTestGroupChallengeId", t2."Obsolete", t2."RewardId", t2."StarsThreshold", t2."Id0", t2."ClothesId", t2."Currency", t2."CurrencyAmount", t2."HairId", t2."IsDraft", t2."MakeupId", t2."StickerAmount", t2."StickerId", t2."TattooId", t0."Id", t0."Id0", t0."Id1", t0."Id2", t0."Name", t1."Id", t1."Id0"
        FROM (
                 SELECT c."Id", l."Id" AS "Id0", l0."Id" AS "Id1", t."Id" AS "Id2", c0."Name"
                 FROM "Challenges" AS c
                          INNER JOIN "Localizables" AS l ON c."NameId" = l."Id"
                          INNER JOIN "Localizables" AS l0 ON c."FullDescriptionId" = l0."Id"
                          LEFT JOIN "TutorialEnvironments" AS t ON c."Id" = t."Id"
                          INNER JOIN "ChallengeTypes" AS c0 ON c."Tag" = c0."Name"
                 WHERE c."Id" = 26744
                 LIMIT 1
             ) AS t0
                 INNER JOIN (
            SELECT a."Id", a."ChallengeId", a0."Id" AS "Id0"
            FROM "AbTestGroupChallenges" AS a
                     INNER JOIN "AbTestGroups" AS a0 ON a."AbTestGroupId" = a0."Id"
        ) AS t1 ON t0."Id" = t1."ChallengeId"
                 INNER JOIN (
            SELECT a1."Id", a1."AbTestGroupChallengeId", a1."Obsolete", a1."RewardId", a1."StarsThreshold", r."Id" AS "Id0", r."ClothesId", r."Currency", r."CurrencyAmount", r."HairId", r."IsDraft", r."MakeupId", r."StickerAmount", r."StickerId", r."TattooId"
            FROM "AbTestGroupChallengeRewards" AS a1
                     INNER JOIN "Rewards" AS r ON a1."RewardId" = r."Id"
            WHERE NOT (a1."Obsolete") AND NOT (r."IsDraft")
        ) AS t2 ON t1."Id" = t2."AbTestGroupChallengeId"
        ORDER BY t0."Id", t0."Id0", t0."Id1", t0."Id2", t0."Name", t1."Id", t1."Id0";