{% macro record_type_format(record_type, sap_doc_typ_cd, sap_co_sent_cd, tran_crcy_cd) %}
  CASE
    WHEN {{ record_type }} = 0 THEN concat('HDR-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    WHEN {{ record_type }} = 1 THEN concat('DOC-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    WHEN {{ record_type }} = 2 THEN concat('DET-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    WHEN {{ record_type }} = 3 THEN concat('FRCBAL-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    WHEN {{ record_type }} = 4 THEN concat('TRL-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    WHEN {{ record_type }} = 5 THEN concat('TRL2-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    WHEN {{ record_type }} = 6 THEN concat('TRL3-', coalesce(trim({{ sap_doc_typ_cd }}), ''), '-', coalesce(trim({{ sap_co_sent_cd }}), ''), '-', coalesce(trim({{ tran_crcy_cd }}), ''))
    ELSE 'UNKNOWN'
  END
{% endmacro %}