select "ProfileId", count(*) from "AbTestGroupUsers"
group by "ProfileId" 
having count(*) > 1


select "ProfileId", count(*), STRING_AGG("AbTestGroupId"::text , ',') from "AbTestGroupUsers"
group by "ProfileId"
having count(*) > 1
