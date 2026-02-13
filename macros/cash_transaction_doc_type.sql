{% macro cash_transaction_doc_type(doc_typ_cd) %}
  (
    SELECT CASE
      WHEN upper(trim(ld.CASH_TRAN_FG)) = 'Y' THEN 'Y'
      WHEN upper(trim(ld.CASH_TRAN_FG)) = 'N' THEN 'N'
      ELSE 'N'
    END
    FROM {{ ref('stg_wrk_sap_doc_typ') }} ld
    WHERE trim(ld.SAP_DOC_TYP_CD) = trim({{ doc_typ_cd }})
    QUALIFY ROW_NUMBER() OVER (ORDER BY SAP_DOC_TYP_CD) = 1
  )
{% endmacro %}