# Integración de datos meteorológicos con dbt

**Estudiante:** Hugo Garcete  
**Asignatura:** Introducción a la Integración de Datos  
**Maestría en Inteligencia Artificial y Análisis de Datos**

## Descripción

En esta práctica utilicé los datos meteorológicos de Asunción
extraídos previamente mediante Airbyte desde las API de
OpenWeather y Weatherstack, almacenados en MotherDuck.

El objetivo fue implementar las transformaciones mediante dbt,
organizando los modelos en tres capas.

## Modelos implementados

| Capa | Modelo | Descripción |
|---|---|---|
| Staging | stg_openweather | Extracción y conversión de variables meteorológicas |
| Staging | stg_weatherstack | Extracción y estandarización de los datos |
| Intermediate | int_clima | Integración de ambas fuentes |
| Mart | obt_clima | Tabla consolidada para análisis |

Para la capa final opté por el modelo One Big Table (OBT),
siguiendo el diseño planteado en la práctica anterior.

## DAG del proyecto

![DAG generado con dbt](docs/dag.png)

## Ejecución

Con las dependencias instaladas y el token de MotherDuck
configurado como variable de entorno, ejecuté los siguientes
comandos:

```bash
dbt debug --target nube
dbt build --target nube
dbt docs generate --target nube
dbt docs serve --target nube
```

## Resultados

Se generaron tres vistas y una tabla en el esquema clima
de MotherDuck. La ejecución finalizó correctamente y se
superaron las tres pruebas de calidad configuradas.