{% macro celsius_to_fahrenheit(temperature_col_name) %}
    (
        ({{ temperature_col_name }} * 9.0 / 5.0) + 32
    )
{% endmacro %}