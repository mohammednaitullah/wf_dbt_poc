{% set ref_schema = var('source_ref_schema') %}
{% set lookup_tbl = var('source_wrk_sap_doc_typ') %}

{{ config(
    materialized = 'view',
    tags=['staging'],
    snowflake_warehouse='TRANSFORMING',
    snowflake_schema=ref_schema
) }}

SELECT
  trim(SAP_DOC_TYP_CD) AS SAP_DOC_TYP_CD,
  trim(upper(CASH_TRAN_FG)) AS CASH_TRAN_FG
FROM {{ source(ref_schema, lookup_tbl) }}
WHERE SAP_DOC_TYP_CD IS NOT NULL
  AND CASH_TRAN_FG IN ('Y', 'N')
-- Columns explicitly listed.