{{
    config
    (
        materialized = 'ephemeral',
        alias = 'products_ephemeral'
    )
}}

select * from {{source('raw','PRODUCTS')}} where CREATEDBY in ('7')