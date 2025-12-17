select distinct u.* from "Devices" d
         left join "UserDevices" ud on d."Id" = ud."DeviceId"
            left join "Users" u on ud."UserId" = u."Id"
                
where "VendorId" like 'EE9849D8-60D9-4AA6-97E5-BBE57E17B4C3' and u."IsDeleted" = false