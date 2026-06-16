{% macro parse_date(column_name) %}
    coalesce(
        try_to_date({{ column_name }}, 'YYYY-MM-DD'),
        try_to_date({{ column_name }}, 'DD/MM/YYYY'),
        try_to_date({{ column_name }}, 'MM/DD/YYYY'),
        try_to_date({{ column_name }}, 'YYYY-MM-DD HH24:MI:SS'),
        try_to_date({{ column_name }}, 'DD/MM/YYYY HH24:MI:SS'),
        try_to_date({{ column_name }})
    )
{% endmacro %}
