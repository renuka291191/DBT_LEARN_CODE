{{
    config
    (
        materialized = 'view',
        alias = 'products_view'
    )
}}

select * from {{source('raw','PRODUCTS')}} where CREATEDBY in ('7','9')