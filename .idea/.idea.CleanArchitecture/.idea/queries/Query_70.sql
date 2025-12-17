select * from "Tests" 
    inner join "Translations" t1 on t1."LocalizableId" = "TitleId" and t1."LanguageId" = 1
    inner join "Translations" t2 on t2."LocalizableId" = "DescriptionId" and t2."LanguageId" = 1;