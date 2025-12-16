with source as (
    select * from `futebol-analytics-480320.olist_raw.products`
),
renamed as (
    select
        product_id as id_produto,
        product_category_name as categoria_produto
    from source
)
select * from renamed