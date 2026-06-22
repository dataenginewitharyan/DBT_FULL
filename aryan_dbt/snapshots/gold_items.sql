{% snapshot gold_items %}

{{
    config(
      target_database=target.database,
      target_schema='gold',
      unique_key='id',
      strategy='timestamp',
      updated_at='updateDate',
      dbt_valid_to_current="to_date('9999-12-31')"
    )
}}

select * from {{ ref('source_gold_items') }}

{% endsnapshot %}