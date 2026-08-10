{% macro calculate_margin(revenue_column, cost_column) %}

    {{ revenue_column }} - {{ cost_column }}

{% endmacro %}