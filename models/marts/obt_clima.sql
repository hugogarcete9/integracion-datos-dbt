select
    proveedor, ciudad, pais, fecha_extraccion,
    cast(fecha_extraccion as date) as fecha,
    temperatura_c, sensacion_termica_c, humedad_pct, presion_hpa, viento_kmh
from {{ ref('int_clima') }}
