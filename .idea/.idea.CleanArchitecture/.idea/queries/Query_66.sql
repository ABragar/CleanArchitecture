select * from "FunnelConfigurations" fc left join "FunnelProducts" fp on fc."Id" = fp."FunnelConfigurationId"
select * from "FunnelAdditionalOffers"