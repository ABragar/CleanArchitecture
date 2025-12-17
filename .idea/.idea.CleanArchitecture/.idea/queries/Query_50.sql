alter table "FunnelProducts"
    add constraint "FK_FunnelProducts_FunnelAdditionalOffers_AdditionalOfferId"
        foreign key ("AdditionalOfferId") references "FunnelAdditionalOffers";

