select * from "FunnelProducts" fp inner join "FunnelAdditionalOffers" fao on fp."AdditionalOfferId" = fao."Id"
inner join "Products" p on p."Id" = fp."ProductId"
