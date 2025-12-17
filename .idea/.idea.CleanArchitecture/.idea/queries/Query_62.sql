select c."Id", t1."Text" as Description, t2."Text" as label, t3."Text" as price, t4."Text" as Title from 
             "ProductConfigs" c
                 inner join "Translations" t1 on "DescriptionId" = t1."LocalizableId" and t1."LanguageId" = 1
                inner join "Translations" t2 on "LabelId" = t2."LocalizableId" and t2."LanguageId" = 1
             inner join "Translations" t3 on "PriceId" = t3."LocalizableId" and t3."LanguageId" = 1
             inner join "Translations" t4 on "TitleId" = t4."LocalizableId" and t4."LanguageId" = 1
where c."Id" in ('1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', '27CA5820-82FE-4B5A-BFED-B58DB70A5C6F')