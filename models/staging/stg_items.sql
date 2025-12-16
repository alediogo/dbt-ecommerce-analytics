with source as (
    select * from `futebol-analytics-480320.olist_raw.items`
),
renamed as (
    select
        order_id as id_pedido,
        product_id as id_produto,
        seller_id as id_vendedor,
        price as valor_item,
        freight_value as valor_frete
    from source
)
select * from renamed
