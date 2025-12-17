select u.* from "UserDevices" ud
         left join "Devices" d on ud."DeviceId" = d."Id"
         left join "Users" u on ud."UserId" = u."Id"
         where d."VendorId" = '1293D0E8-5524-407F-A2CB-BABBB0302393'


select * from "Users" where "Email" = 'glydia97@yahoo.com'

select * from "Payments" where "TransactionId" = 'a7f89baf-589c-4fda-abe0-dc559b152aab'