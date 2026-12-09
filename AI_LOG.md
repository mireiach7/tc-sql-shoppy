# AI_LOG · Team Challenge SQL (Murder Mystery y Shoppy)

**Grupo:** Trabajo individual.

**Herramientas utilizadas:** ChatGPT y Claude.

## Resumen por parte

He realizado el proyecto de forma individual. Durante el desarrollo he utilizado IA como apoyo para resolver dudas, entender conceptos, corregir errores y avanzar en las partes más técnicas.

He intentado trabajar paso a paso, ejecutando las consultas y comprobando los resultados antes de continuar. La IA me ha servido como herramienta de apoyo, pero he tenido que adaptar las respuestas a mi proyecto y verificar que funcionaran.

| Parte | Quién la ha llevado | Nivel de IA (0-3) | Nº de prompts | ¿Lo podría repetir sin IA? |
|---|---|---:|---|---|
| I · Murder Mystery | Mireia | 1 | Varios | Sí, aunque necesitaría consultar algunas cosas |
| II · Diseño del modelo | Mireia | 1 | Varios | En parte |
| II · Esquema SQL | Mireia | 2 | Varios | En parte |
| II · Datos sintéticos y tests | Mireia | 2 | Varios | En parte |
| III · BigQuery | Mireia | 2 | Varios | En parte |

## Registro de prompts


### Parte I · Murder Mystery

**Objetivo:** Resolver el misterio utilizando SQL y las pistas de la base de datos.

**Prompts utilizados:**

- «Estoy trabajando con la base de datos SQL Murder Mystery. ¿Me puedes explicar cómo están relacionadas las tablas y por dónde debería empezar a investigar?»
- «Ayúdame a construir consultas SQL para buscar información sobre el crimen y relacionar las pistas que aparecen en las distintas tablas».
- «Con los resultados de estas consultas, ¿cómo puedo comprobar quién fue el culpable y quién contrató el asesinato?»

**Uso de la respuesta:** Utilicé las explicaciones para entender las relaciones entre tablas y orientar la investigación.

**Comprobación y decisión propia:** Fui ejecutando las consultas y contrastando las pistas obtenidas antes de llegar a una conclusión.

### Parte II · Modelo Shoppy

**Objetivo:** Diseñar el modelo de datos, crear la base de datos y generar datos sintéticos.

**Prompts utilizados:**

- «Tengo que diseñar una base de datos para una empresa llamada Shoppy, que trabaja con categorías, proveedores, piezas y suministros. ¿Cómo podría organizar las tablas y sus relaciones?»
- «Revísame este modelo de datos y dime si las relaciones entre categorías, piezas, proveedores y suministros tienen sentido».
- «Ayúdame a crear el esquema SQL de estas tablas, incluyendo las claves primarias y las claves externas».
- «Quiero generar datos sintéticos para esta base de datos utilizando Python y Faker. Necesito crear registros relacionados entre las tablas y evitar referencias que no existan».
- «¿Cómo puedo preparar tests SQL para comprobar que no hay identificadores duplicados, referencias huérfanas ni problemas de calidad en los datos?»

**Uso de la respuesta:** La IA me ayudó con propuestas para estructurar las tablas, preparar el código de generación de datos y plantear las comprobaciones.

**Comprobación y decisión propia:** Ejecuté el código, revisé los datos generados y comprobé que los tests de calidad devolvieran los resultados esperados.

### Parte III · BigQuery

**Objetivo:** Llevar la base de datos Shoppy a BigQuery, crear vistas y realizar consultas de negocio.

**Prompts utilizados:**

- «Tengo una base de datos Shoppy en SQLite y necesito llevar sus tablas a Google BigQuery. ¿Me puedes explicar los pasos para hacerlo?»
- «Ayúdame a adaptar estas consultas SQL para que funcionen en BigQuery».
- «Necesito crear vistas en BigQuery para consultar el detalle de suministros, el resumen mensual por proveedor y las piezas que dependen de un único proveedor».
- «¿Cómo puedo comprobar que las tablas se han cargado correctamente y que no se han duplicado registros?»
- «Tengo que hacer consultas de negocio sobre los proveedores, las categorías y las piezas. ¿Me ayudas a plantear consultas para obtener esos resultados?»
- «Esta consulta de BigQuery tarda en ejecutarse. ¿Cómo puedo revisar el resultado y consultar los datos procesados para conocer el coste aproximado?»
- «¿Me ayudas a interpretar los resultados de estas consultas para explicar qué significan desde el punto de vista del negocio?»

**Uso de la respuesta:** Utilicé la IA como apoyo para configurar BigQuery, adaptar consultas, crear vistas, solucionar errores y entender los resultados.

**Comprobación y decisión propia:** Ejecuté las consultas en BigQuery, revisé las tablas y las vistas, comprobé los tests de calidad y analicé los resultados y los costes de las cinco consultas de negocio.

## Reflexión final

Al realizar el proyecto de forma individual, la IA me ha servido como apoyo para avanzar cuando me encontraba con dificultades, especialmente en las partes más técnicas. He utilizado tanto Claude como ChatGPT durante el proceso.

Me ha ayudado a entender mejor las consultas SQL, solucionar errores y aprender a trabajar con herramientas como Python y BigQuery. Aun así, he tenido que ejecutar el código, revisar los resultados y adaptar las soluciones a las necesidades de mi proyecto.

Creo que he aprendido bastante durante el desarrollo, aunque todavía necesitaría practicar algunas partes para poder realizarlas completamente por mi cuenta.