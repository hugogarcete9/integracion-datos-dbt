"""Muestra local mínima para reproducir las dos extracciones de la clase 3."""
from pathlib import Path
import duckdb

if Path('airbyte_curso.duckdb').exists():
    raise SystemExit('La base local ya existe. Se conserva sin cambios.')
with duckdb.connect('airbyte_curso.duckdb') as db:
    db.execute("""
    create table openweather_openweather_asuncion as
    select 'Asunción' as name,
        json_object('temp',22.69,'feels_like',23.18,'humidity',83,'pressure',1008) as main,
        json_object('speed',12.35) as wind,
        timestamp '2026-12-30 19:57:18.554034' as _airbyte_extracted_at
    """)
    db.execute("""
    create table weatherstack_current_weather as
    select json_object('name','Asuncion') as location,
        json_object('temperature',27,'feelslike',31,'humidity',85,'pressure',1010,'wind_speed',9) as "current",
        timestamp '2026-12-29 12:51:10.770749' as _airbyte_extracted_at
    """)
