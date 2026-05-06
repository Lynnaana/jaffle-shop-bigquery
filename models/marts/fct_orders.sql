{{ config(materialized='incremental', incremental_strategy='merge', unique_key='order_id') }}

with orders as (
    select * from {{ ref ('stg_orders')}}
)

select * from orders
