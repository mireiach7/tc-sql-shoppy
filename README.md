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

## Cómo lo he hecho

Como no puedo asistir a la presentación, dejo aquí el resumen del proceso, de las decisiones que tomé y de lo que aprendí. El proyecto lo he hecho yo sola, así que he trabajado directamente sobre `main`, con commits pequeños. No he abierto Pull Requests porque no había nadie que los revisara.

### Parte I · Murder Mystery

Fui encadenando consultas, de modo que cada resultado me daba la pregunta siguiente:

1. El informe de la escena del crimen dio dos testigos: uno en la última casa de `Northwestern Dr` y una mujer llamada Annabel en `Franklin Ave`.
2. Los busqué en `person` y leí sus declaraciones en `interview`. Las pistas clave fueron la bolsa del gimnasio con un número de socio que empezaba por 48Z, la matrícula con `H42W` y que el asesino estuvo en el gimnasio el 9 de enero.
3. Con un `JOIN` entre el gimnasio, `person` y `drivers_license` descarté a uno de los dos candidatos. El asesino es Jeremy Bowers.
4. Su declaración describía a la mujer que lo contrató. Encontré a Miranda Priestly filtrando por altura, pelo, coche y exactamente 3 asistencias al concierto, con `GROUP BY` y `HAVING`.

### Parte II · Modelo de Shoppy

- **Diseño:** cuatro tablas. Proveedores y piezas tienen una relación N:M, que resolví con `suministros`, donde cada fila es una entrega. Su clave primaria tiene tres columnas (`id_proveedor`, `id_pieza`, `fecha`) para que un proveedor pueda entregar la misma pieza en fechas distintas.
- **Normalización:** la categoría tiene su propia tabla. La ciudad determina la provincia en `proveedores`, lo que rompe la 3FN. Lo dejé así a propósito porque separarlo añadía una tabla sin aportar nada.
- **Datos:** `generar_datos.py` crea la base de datos desde cero con Faker y una semilla fija (6 categorías, 30 proveedores, 100 piezas y 3.000 suministros).
- **Calidad:** 14 tests SQL que devuelven 0 filas: claves duplicadas, campos vacíos, claves huérfanas y valores imposibles.

### Parte III · BigQuery

- Creé el proyecto, el dataset, las cuatro tablas con tipos de BigQuery y claves `NOT ENFORCED`.
- Cargué los datos desde SQLite y comprobé que las filas coinciden (6, 30, 100 y 3.000).
- Como BigQuery no comprueba las claves, repetí los tests de calidad y añadí un cuadre de filas.
- Creé tres vistas de negocio y las otras dos las construí sobre la primera, para tener los `JOIN` en un solo sitio.
- Respondí cinco preguntas de negocio sobre las vistas, sin `SELECT *` y mirando el coste antes de ejecutarlas (entre 0,076 y 0,1 MB cada una).

**Resultados destacados:** Gómez y asociados S.Com. fue el proveedor con más importe en 2025 (763.129,18) y también el principal en Pantallas. Hay 15 piezas con un único proveedor. La más expuesta es la Pantalla OLED 195, con 12.318 unidades.

### Problemas que tuve y cómo los resolví

- **La vista de riesgo salía vacía.** Los datos aleatorios daban muchos proveedores a cada pieza. Modifiqué el generador para que 15 piezas tuvieran un único proveedor y volví a cargar los datos.
- **La consulta 5 daba error** en BigQuery por usar una suma dentro de `ROW_NUMBER()`. La resolví calculando primero la suma en una consulta aparte (una CTE).
- **El script no podía regenerar la base de datos en Windows** si un notebook la tenía abierta. Reinicié los kernels antes de ejecutarlo.
- **El diagrama no se veía** porque se guardó como `modelo_shoppy.png.png`. Lo renombré.
- **La carga a BigQuery añade filas**, así que repetirla duplica los datos. Antes de cargar de nuevo hay que ejecutar `01_tablas.sql`, que vacía las tablas.

### Qué aprendí y qué haría distinto

- Diferencias entre SQLite y BigQuery: tipos, claves sin comprobar, funciones de fecha y coste por datos procesados.
- Por qué en un warehouse se desnormaliza con vistas y se deja el modelo normalizado por debajo.
- Que los tests de calidad son lo único que protege los datos cuando las claves no se comprueban.
- **Qué haría distinto:** diseñaría el generador de datos pensando antes en las consultas de negocio, para no tener que rehacerlo, y probaría la carga en BigQuery con menos datos antes de subir todo.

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
