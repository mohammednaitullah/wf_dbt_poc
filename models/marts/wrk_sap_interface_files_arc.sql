{% set mart_schema = var('target_mart_schema') %}
{% set out_table = var('target_wrk_sap_interface_files_arc') %}
{% set sess_starttime = modules.datetime.datetime.utcnow().isoformat() %}
{% set pop_info_id = var('arch_pop_info_id') %}
{% set bat_id = var('arch_batch_id') %}

{{ config(
    materialized = 'incremental',
    schema=mart_schema,
    unique_key=['row_type', 'file_name', 'sap_doc_typ_cd', 'sap_co_sent_cd', 'tran_crcy_cd', 'eff_fm_tistmp'],
    post_hook=[
      "ALTER TABLE {{ this }} CLUSTER BY (eff_fm_tistmp)"
    ]
) }}

WITH stg AS (
  SELECT * FROM {{ ref('stg_sap_intf') }}
),
expanded AS (
  -- Identical union pattern as in wrk_sap_interface_files.sql
  SELECT 
    0 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=0,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg

  UNION ALL

  SELECT
    1 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=1,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg

  UNION ALL

  SELECT
    2 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=2,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg

  UNION ALL

  SELECT
    3 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=3,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg

  UNION ALL

  SELECT
    4 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=4,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg

  UNION ALL

  SELECT
    5 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=5,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg

  UNION ALL

  SELECT
    6 AS row_type,
    1 AS row_count,
    {{ record_type_format(
      record_type=6,
      sap_doc_typ_cd='stg.SAP_DOC_TYP_CD',
      sap_co_sent_cd='stg.SAP_CO_SENT_CD',
      tran_crcy_cd='stg.TRAN_CRCY_CD'
    ) }} AS data,
    {{ cash_transaction_doc_type('stg.SAP_DOC_TYP_CD') }} AS doc_typ_flag,
    {{ compose_file_name(
      env=var('prod_environment'),
      doc_typ_cd='stg.SAP_DOC_TYP_CD',
      reval_ind='N',
      ind='N'
    ) }} AS file_name,
    stg.SAP_DOC_TYP_CD AS sap_doc_typ_cd,
    stg.SAP_CO_SENT_CD AS sap_co_sent_cd,
    stg.TRAN_CRCY_CD AS tran_crcy_cd,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_fm_tistmp,
    CAST('{{ sess_starttime }}' AS TIMESTAMP_NTZ) AS eff_to_tistmp,
    {{ pop_info_id }} AS pop_info_id,
    {{ pop_info_id }} AS updt_pop_info_id,
    {{ bat_id }} AS bat_id
  FROM stg
)
SELECT *
FROM expanded
{% if is_incremental() %}
  WHERE eff_fm_tistmp > (SELECT COALESCE(MAX(eff_fm_tistmp), '1900-01-01') FROM {{ this }})
{% endif %}