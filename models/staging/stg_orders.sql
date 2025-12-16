with source as (
    select * from `futebol-analytics-480320.olist_raw.orders`
),
renamed as (
    select
        order_id as id_pedido,
        customer_id as id_cliente,
        order_status as status_pedido,
        date(timestamp(order_purchase_timestamp)) as data_compra
    from source
)
select * from renamed