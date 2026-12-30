select fecha, proveedor, count(*) as n,
       round(avg(sensacion_termica_c - temperatura_c), 2) as brecha_c
from airbyte_curso.clima.obt_clima
where ciudad = 'Asunción' and pais = 'PY'
group by fecha, proveedor
order by fecha, proveedor;
