with lecturas as (
    select * from {{ ref('stg_openweather') }}
    union all by name
    select * from {{ ref('stg_weatherstack') }}
)
select
    proveedor, 'Asunción' as ciudad, 'PY' as pais,
    fecha_extraccion, temperatura_c, sensacion_termica_c,
    humedad_pct, presion_hpa, viento_kmh
from lecturas
where lower(strip_accents(trim(ciudad_origen))) = 'asuncion'
