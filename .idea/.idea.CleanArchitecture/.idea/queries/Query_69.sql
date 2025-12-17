select * from 
             "Users" u left join 
             "UserDevices" ud on u."Id" = ud."UserId"
                 left join "Devices" d on ud."DeviceId" = d."Id" where d."VendorId" = 'cf684f69b9cdf1c6';