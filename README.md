# Team Challenge SQL · Murder Mystery y Shoppy

## Descripción del proyecto

Este proyecto forma parte del Team Challenge de SQL. Está dividido en tres partes en las que he trabajado con bases de datos, consultas SQL, diseño de modelos relacionales y análisis de datos.

El trabajo se ha realizado de forma individual, utilizando SQL y Python, y trabajando con SQLite y Google BigQuery.

## Estructura del proyecto

El repositorio está organizado de la siguiente manera:

- `01_Murder_Mystery.ipynb`: resolución del caso Murder Mystery mediante consultas SQL.
- `02_Modelo_Shoppy.ipynb`: diseño del modelo de datos de Shoppy.
- `03_Shoppy_BigQuery.ipynb`: migración de la base de datos a BigQuery y consultas de negocio.
- `data/`: archivos y bases de datos utilizados en el proyecto.
- `docs/`: documentación y diagrama del modelo.
- `img/`: imágenes utilizadas.
- `sql/`: scripts SQL organizados por partes.
- `generar_datos.py`: generación de datos sintéticos.
- `AI_LOG.md`: registro del uso de herramientas de inteligencia artificial.

## Parte I · Murder Mystery

En esta parte he trabajado con una base de datos para investigar un caso mediante consultas SQL.

A través de diferentes pistas y relaciones entre tablas, he podido identificar al responsable del asesinato y a la persona que lo contrató.

## Parte II · Modelo Shoppy

En esta parte he diseñado una base de datos relacional para una empresa ficticia llamada Shoppy.

El trabajo incluye:

- Diseño de las tablas y sus relaciones.
- Creación del esquema SQL.
- Generación de datos sintéticos con Python.
- Comprobaciones de calidad de los datos.
- Consultas para analizar la información.

## Parte III · BigQuery

En la última parte he migrado la base de datos de Shoppy desde SQLite a Google BigQuery.

He trabajado en:

- Creación del proyecto y dataset en BigQuery.
- Creación y carga de las cuatro tablas.
- Comprobación de los datos mediante tests de calidad.
- Creación de tres vistas de negocio.
- Ejecución de cinco consultas para responder preguntas de negocio.
- Revisión del coste estimado de las consultas.
- Comparación entre SQLite y BigQuery.

## Diagrama del modelo

![Modelo de datos de Shoppy](docs/modelo_shoppy.png)

## Proyecto de BigQuery

- **ID del proyecto:** `shoppy-tc-mireia`
- **Dataset:** `shoppy` (ubicación `EU`)
- **Tablas:** `categorias`, `proveedores`, `piezas` y `suministros`
- **Vistas:** `vw_suministros_detalle`, `vw_resumen_mensual_proveedor` y `vw_riesgo_proveedor_unico`

## Cómo reproducir el proyecto

1. Clonar el repositorio y entrar en la carpeta: `git clone https://github.com/mireiach7/tc-sql-shoppy.git`
2. Instalar el entorno con `uv sync`. Instala las mismas versiones que indica `uv.lock`.
3. Abrir los notebooks en VS Code y elegir como kernel el Python de la carpeta `.venv`.
4. **Parte I:** ejecutar `01_Murder_Mystery.ipynb` con *Restart & Run All*.
5. **Parte II:** ejecutar `02_Modelo_Shoppy.ipynb` con *Restart & Run All*. El notebook lanza `generar_datos.py`, que crea `data/shoppy.db` desde cero con una semilla fija, así que los datos son siempre los mismos.
6. **Parte III:** ejecutar `03_Shoppy_BigQuery.ipynb` celda a celda, en orden. La primera vez se abre el navegador para iniciar sesión con Google. Para usar otro proyecto, hay que cambiar la variable `PROYECTO` de la primera celda de código.

La carga de datos en BigQuery **añade** filas. Para repetirla hay que ejecutar antes `sql/bigquery/01_tablas.sql`, que vacía las tablas, y así evitar duplicados.

## Tecnologías utilizadas

- Python
- SQL
- SQLite
- Google BigQuery
- Pandas
- Jupyter Notebook
- Git y GitHub

## Uso de inteligencia artificial

Durante el desarrollo he utilizado Claude y ChatGPT como herramientas de apoyo para resolver dudas, entender consultas SQL, solucionar errores y avanzar en las partes más técnicas.

El uso de estas herramientas está documentado en `AI_LOG.md`.

## Autoría

Proyecto realizado individualmente como parte del Team Challenge SQL.
