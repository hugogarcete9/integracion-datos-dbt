-- Detecta también el caso de una tabla final vacía.
with esperados as (
    select 'OpenWeather' as proveedor
    union all
    select 'Weatherstack'
)
select proveedor from esperados
except
select proveedor from {{ ref('obt_clima') }}
where ciudad = 'Asunción' and pais = 'PY'
