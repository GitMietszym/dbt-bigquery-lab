    select *
    from {{ source("IDA_project", "rents") }}
    qualify row_number() over (partition by idrent order by updated_at desc) = 1