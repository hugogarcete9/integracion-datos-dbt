select
    'Weatherstack' as proveedor,
    location ->> 'name' as ciudad_origen,
    _airbyte_extracted_at as fecha_extraccion,
    cast("current" ->> 'temperature' as double) as temperatura_c,
    cast("current" ->> 'feelslike' as double) as sensacion_termica_c,
    cast("current" ->> 'humidity' as integer) as humedad_pct,
    cast("current" ->> 'pressure' as integer) as presion_hpa,
    cast("current" ->> 'wind_speed' as double) as viento_kmh
from {{ source('weatherstack', 'weatherstack_current_weather') }}
