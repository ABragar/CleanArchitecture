select distinct  u."ProfileId" 
from "UserDevices" ud 
    left join "Devices" d on ud."DeviceId" = d."Id" 
    left join "Users" u on ud."UserId" = u."Id"
where d."VendorId" = '0A319FD5-5C9F-404E-B8B2-92B3689828CB'