select *
from
    "PriceSettings" ps left join "InAppProducts" i on ps."Id" = i."PriceSettingsId"
                       left join "ExternalInAppProducts" e on i."ExternalInAppProductId" = e."Id"
where "PriceSettingsId" = -202
