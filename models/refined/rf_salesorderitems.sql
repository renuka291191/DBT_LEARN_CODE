SELECT
    *,
    CURRENT_TIMESTAMP AS LOAD_TIME,

    MD5(
        CONCAT_WS(
            '||',
            SALESORDERID,SALESORDERITEM,PRODUCTID
        )
    ) AS MD5_HASH_KEY

FROM {{ source('landing', 'SALESORDERITEMS') }}
