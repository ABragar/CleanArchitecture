select count(*), Date("RegistrationDate") as "RegistrationDateDate" 
from "AspNetUsers"
                                                                     
                                                                    
                where "RegistrationDate" between '2025-02-10' and '2025-03-25'
group by Date("RegistrationDate")