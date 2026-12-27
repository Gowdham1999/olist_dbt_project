{% macro generate_surrogate_key(field_list) %}

    {%- set fields = [] -%}

    {%- for field in field_list -%}

        {%- do fields.append(
            "COALESCE(CAST(" ~ field ~ " AS STRING), '_dbt_utils_surrogate_key_null_')"
        ) -%}

        {%- if not loop.last -%}
            {%- do fields.append("'-'") -%}
        {%- endif -%}

    {%- endfor -%}

    SHA2(
        CONCAT({{ fields | join(', ') }}),
        256
    )

{% endmacro %}