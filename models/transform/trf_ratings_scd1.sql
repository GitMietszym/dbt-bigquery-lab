    select *
    from {{ source("IDA_project", "ratings") }}
    qualify row_number() over (partition by idrating order by updated_at desc) = 1