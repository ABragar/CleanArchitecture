SELECT u."Id", u."AvailableOn", u."Claimed", u."ClaimedDate", u."GiftId", u."Notified", u."ProfileId"
FROM "UserGifts" AS u
WHERE NOT (u."Claimed") AND NOT (u."Notified") AND '2025-01-01' > u."AvailableOn"