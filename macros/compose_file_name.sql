{% macro compose_file_name(env, doc_typ_cd, reval_ind, ind) %}
    concat_ws('.',
      'ZNAW',
      'SAPSTG',
      {{ env | lower | trim }},
      coalesce(trim({{ doc_typ_cd }}), ''),
      CASE WHEN {{ reval_ind }} = 'Y' THEN 'REVAL' ELSE NULL END,
      CASE WHEN {{ ind }} = 'Y' THEN 'JAN' ELSE NULL END
    )
{% endmacro %}