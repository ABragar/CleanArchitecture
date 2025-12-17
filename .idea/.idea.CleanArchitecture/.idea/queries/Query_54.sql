SELECT
    "LocalizableId" as "identifier",
    STRING_AGG("Text", ', ') FILTER (WHERE "LanguageId" = 1) AS "source_phrase",
    STRING_AGG("Text", ', ') FILTER (WHERE "LanguageId" = 7) AS "uk"
FROM "Translations"
GROUP BY "LocalizableId"
order by "LocalizableId";