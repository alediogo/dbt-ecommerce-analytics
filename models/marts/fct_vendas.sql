with orders as (
    select * from {{ ref('stg_orders') }}
),
items as (
    select * from {{ ref('stg_items') }}
),
products as (
    select * from {{ ref('stg_products') }}
),
joined as (
    select
        o.id_pedido,
        o.id_cliente,
        o.data_compra,
        o.status_pedido,
        p.categoria_produto,
        i.valor_item,
        i.valor_frete,
        (i.valor_item + i.valor_frete) as valor_total
    from orders o
    left join items i on o.id_pedido = i.id_pedido
    left join products p on i.id_produto = p.id_produto
)
select * from joined
where status_pedido = 'delivered'