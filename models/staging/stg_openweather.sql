select
    'OpenWeather' as proveedor,
    name as ciudad_origen,
    _airbyte_extracted_at as fecha_extraccion,
    cast(main ->> 'temp' as double) as temperatura_c,
    cast(main ->> 'feels_like' as double) as sensacion_termica_c,
    cast(main ->> 'humidity' as integer) as humedad_pct,
    cast(main ->> 'pressure' as integer) as presion_hpa,
    round(cast(wind ->> 'speed' as double) * 3.6, 2) as viento_kmh
from {{ source('openweather', 'openweather_openweather_asuncion') }}
