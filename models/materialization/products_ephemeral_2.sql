{{
    config
    (
        materialized = 'table',
        alias = 'products_ephemeral'
    )
}}

select * from {{ref('products_ephemeral_1')}} 