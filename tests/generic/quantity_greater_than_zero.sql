-- Ensure that quantity is greater than zero

{% test non_negative(model, column_name) %}

select
    {{ column_name }}
from {{ model }}
where {{ column_name }} <= 0

{% endtest %}
