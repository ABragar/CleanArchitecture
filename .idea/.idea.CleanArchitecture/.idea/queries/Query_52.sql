select (now() AT TIME ZONE 'UTC' + (2 || ' hours')::INTERVAL)::HOUR




select (now() AT TIME ZONE 'Asia/Omsk')::Time


select timezone('Asia/Omsk', now())