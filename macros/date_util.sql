{% macro function(x) %}

CASE when TO_TIMESTAMP({{x}}) < CURRENT_DATE THEN 'PAST'
ELSE 'FUTURE'
END

{% endmacro%}