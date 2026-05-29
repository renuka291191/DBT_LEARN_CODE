{{
    config
    (
        materialized = 'table',
        alias = 'products_table'
    )
}}

select * from {{source('raw','PRODUCTS')}} where CREATEDBY in ('7','9')