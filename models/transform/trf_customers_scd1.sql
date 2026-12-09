    select *
    from {{ source("IDA_project", "customers") }}
    qualify row_number() over (partition by idcustomer order by updated_at desc) = 1