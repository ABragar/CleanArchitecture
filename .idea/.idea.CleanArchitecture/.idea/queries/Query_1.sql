select * from "Categories" c
inner join "Translations" t on c."NameId" = t."LocalizableId";