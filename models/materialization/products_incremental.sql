{{
    config
    (
        materialized = 'incremental',
        unique_key = 'PRODUCTID',
        alias = 'products_incremental'
    )
}}

select * from {{source('raw','PRODUCTS')}} where CREATEDBY in ('7','9')