    select *
    from {{ source("IDA_project", "movies") }}
    qualify row_number() over (partition by idmovie order by updated_at desc) = 1