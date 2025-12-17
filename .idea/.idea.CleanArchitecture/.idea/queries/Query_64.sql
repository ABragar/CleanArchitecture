select * from "Subscriptions" s
left join "Payments" p on s."SubscriptionId" = p."OriginalTransactionId"
where s."SubscriptionId" = '2000000872304028'

select * from "SubscriptionsHistory" where "SubscriptionId" = 1149