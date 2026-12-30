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

## Clase 6 - Calidad y documentación de datos

En esta práctica incorporé pruebas de calidad utilizando dbt y
el paquete dbt-expectations. También documenté los modelos y
sus principales columnas.

Se implementaron 10 pruebas:

- 5 pruebas genéricas de valores nulos y valores permitidos.
- 3 pruebas con dbt-expectations para validar los rangos de
  humedad, presión atmosférica y velocidad del viento.
- 2 pruebas personalizadas para detectar extracciones duplicadas
  y proveedores faltantes.

Para instalar las dependencias y ejecutar las validaciones utilicé
los comandos `dbt deps` y `dbt build --target nube`.

Las 10 pruebas finalizaron correctamente, sin errores ni advertencias.

### DAG actualizado

![DAG Clase 6](docs/dag_tarea6.png)

### Evidencias

- [Resultado de las pruebas](docs/tests.png)
- [Documentación del modelo](docs/documentacion.png)