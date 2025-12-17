select "ProfileId", count(*) from "Payments" where "Store" ilike 'Solidgate' group by "ProfileId" having count(*) > 1


select * from "Payments" where "ProfileId" = 44130