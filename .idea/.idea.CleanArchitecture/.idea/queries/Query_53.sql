select * from "Timezones" t where timezone(t."Id", now())


select "Id", timezone(t."Id", now())::Time
from "Timezones" t
where timezone(t."Id", now())::Time between '7:20:00' and '7:30:00'