SELECT
    *,
    CURRENT_TIMESTAMP AS LOAD_TIME,

    MD5(
        CONCAT_WS(
            '||',
            PRODUCTID,TYPECODE,PRODCATEGORYID
        )
    ) AS MD5_HASH_KEY

FROM {{ source('landing', 'PRODUCT') }}