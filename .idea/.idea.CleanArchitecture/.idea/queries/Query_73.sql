select * from "FunnelConfigurations" fc
         left join "FunnelProducts" fp on fc."Id" = fp."FunnelConfigurationId"
         left join "FunnelProductAdditionalOffer" fpao on fp."Id" = fpao."FunnelProductId"
         left join "FunnelAdditionalOffers" fao on fpao."AdditionalOfferId" = fao."Id"
         left join "Products" p on p."Id" = fp."ProductId"

where fc."Id" = 'quiz-3-3'