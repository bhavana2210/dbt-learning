{{
  config(
    materialized = 'view',
    )
}}

select * from
{{source('source_dbt','fact_sales')}}