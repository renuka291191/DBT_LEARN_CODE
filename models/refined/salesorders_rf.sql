SELECT
    *,
    CURRENT_TIMESTAMP AS LOAD_TIME,

    MD5(
        CONCAT_WS(
            '||',
            SALESORDERID,CREATEDBY,CREATEDAT,CHANGEDBY
        )
    ) AS MD5_HASH_KEY

FROM {{ source('landing', 'SALESORDERS') }}