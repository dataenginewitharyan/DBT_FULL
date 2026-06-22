{% set inc_f=1 %}
{% set inc_l=3 %}
{% set col_names = ["unit_price","gross_amount","discount_amount"] %}

SELECT
{%- for i in col_names %}
    {{ i }}
    {% if not loop.last %}, {% endif %}
{%- endfor %}
FROM 
    {{ ref('bronze_sales') }}

{% if inc_f == 1 %}
WHERE date_sk > {{ inc_l }}
{% endif %}