SELECT
    *,
    CURRENT_TIMESTAMP AS LOAD_TIME,

    MD5(
        CONCAT_WS(
            '||',
            PRODUCTID,LANGUAGE
        )
    ) AS MD5_HASH_KEY

FROM {{ source('landing', 'PRODUCT_TEXT') }}