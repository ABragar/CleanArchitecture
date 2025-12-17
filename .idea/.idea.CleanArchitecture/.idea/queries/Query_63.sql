SELECT
    "LocalizableId" as "identifier",
    STRING_AGG("Text", ', ') FILTER (WHERE "LanguageId" = 1) AS "source_phrase",
    STRING_AGG("Text", ', ') FILTER (WHERE "LanguageId" = 7) AS "uk"
FROM "Translations"
GROUP BY "LocalizableId";


select * from "ProductConfigs" where "Id" = '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d'