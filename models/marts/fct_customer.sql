{{ config(materialized='incremental', incremental_strategy='merge', unique_key='customer_id') }}

with customers as (
    select * from {{ ref ('stg_customers')}}
)

select * from customers
