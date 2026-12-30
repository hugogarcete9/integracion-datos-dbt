-- Cada proveedor debe tener una sola fila por lugar e instante de extracción.
select proveedor, pais, ciudad, fecha_extraccion, count(*) as filas
from {{ ref('obt_clima') }}
group by proveedor, pais, ciudad, fecha_extraccion
having count(*) > 1
