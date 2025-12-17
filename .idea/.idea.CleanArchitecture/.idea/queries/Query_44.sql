select "ProfileId", count(*) 
from "SolidGateOrders"
group by "ProfileId"
having count(*) >1


select * from "SolidGateOrders" where "ProfileId" = 45113


select * from "Users" where "ProfileId" = 45113