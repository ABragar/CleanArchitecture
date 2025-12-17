select * from "FunnelConfigurations"
left outer join public."FunnelProducts" FP on "FunnelConfigurations"."Id" = FP."FunnelConfigurationId"
where "Name" in ('quiz-3-0', 'quiz-3-3')
order by "Name"