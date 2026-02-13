{% set raw_schema = var('source_raw_schema') %}
{% set src_tbl = var('source_stg_sap_intf') %}
{% set ref_schema = var('source_ref_schema') %}
{% set lookup_tbl = var('source_wrk_sap_doc_typ') %}
{% set sess_starttime = modules.datetime.datetime.utcnow().isoformat() %}
{% set pop_info_id = var('arch_pop_info_id') %}
{% set bat_id = var('arch_batch_id') %}

{{ config(
   materialized = 'view',
   tags=['staging'],
   snowflake_warehouse='TRANSFORMING',
   snowflake_schema=raw_schema,
   post_hook=[
      "ALTER TABLE {{ this }} CLUSTER BY (SAP_DOC_TYP_CD, COALESCE(eff_fm_tistmp, '2000-01-01'))"
   ]
) }}

WITH raw AS (
  SELECT 
    trim(SAP_DOC_TYP_CD) AS SAP_DOC_TYP_CD,
    trim(SAP_CO_SENT_CD) AS SAP_CO_SENT_CD,
    trim(TRAN_CRCY_CD) AS TRAN_CRCY_CD
  FROM {{ source(raw_schema, src_tbl) }}
),

/* Join in doc type for enrichment/flag */
lookup_doc_typ AS (
  SELECT SAP_DOC_TYP_CD, CASH_TRAN_FG
  FROM {{ source(ref_schema, lookup_tbl) }}
)

SELECT
  r.SAP_DOC_TYP_CD,
  r.SAP_CO_SENT_CD,
  r.TRAN_CRCY_CD,
  COALESCE(ld.CASH_TRAN_FG, 'N') AS doc_type_cash_trans_flag,
  CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
  CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp
FROM
  raw r
  LEFT JOIN lookup_doc_typ ld
    ON r.SAP_DOC_TYP_CD = ld.SAP_DOC_TYP_CD
-- All columns explicitly selected.