import random
import sqlite3
from datetime import date, timedelta
from pathlib import Path

from faker import Faker

# Semilla fija: todo el mundo obtiene los mismos datos
SEMILLA = 42
random.seed(SEMILLA)
Faker.seed(SEMILLA)
fake = Faker("es_ES")

RAIZ = Path(__file__).parent
RUTA_BD = RAIZ / "data" / "shoppy.db"
RUTA_ESQUEMA = RAIZ / "sql" / "01_esquema.sql"

# Fechas fijas y pasadas (nunca en el futuro)
FECHA_INICIO = date(2024, 1, 1)
FECHA_FIN = date(2026, 11, 30)

# Cada ciudad va siempre con su provincia
CIUDADES = [
    ("Barcelona", "Barcelona"),
    ("Sant Boi de Llobregat", "Barcelona"),
    ("Sabadell", "Barcelona"),
    ("Girona", "Girona"),
    ("Tarragona", "Tarragona"),
    ("Lleida", "Lleida"),
    ("Madrid", "Madrid"),
    ("Alcalá de Henares", "Madrid"),
    ("Valencia", "Valencia"),
    ("Alicante", "Alicante"),
    ("Sevilla", "Sevilla"),
    ("Málaga", "Málaga"),
    ("Zaragoza", "Zaragoza"),
    ("Bilbao", "Bizkaia"),
    ("Vigo", "Pontevedra"),
]

# categoría: (precio mínimo, precio máximo, nombres base, nº de piezas)
CATEGORIAS = {
    "Microcontroladores": (3, 45, ["Arduino", "ESP32", "STM32", "Raspberry Pi Pico"], 20),
    "Sensores": (1, 30, ["Sensor de temperatura", "Sensor de humedad", "Sensor de movimiento", "Sensor de luz"], 20),
    "Cables y conectores": (0.5, 15, ["Cable USB", "Cable HDMI", "Conector JST", "Cable Dupont"], 15),
    "Pantallas": (5, 120, ["Pantalla OLED", "Pantalla LCD", "Pantalla TFT", "Pantalla e-ink"], 15),
    "Fuentes de alimentación": (4, 60, ["Fuente 5V", "Fuente 12V", "Cargador USB-C", "Regulador de voltaje"], 15),
    "Componentes pasivos": (0.05, 5, ["Resistencia", "Condensador", "Diodo", "Inductor"], 15),
}

COLORES = ["Negro", "Blanco", "Rojo", "Azul", "Verde", "Amarillo", "Gris"]


def fecha_aleatoria():
    dias = (FECHA_FIN - FECHA_INICIO).days
    return FECHA_INICIO + timedelta(days=random.randint(0, dias))


def main():
    # Crear la base de datos desde cero con el esquema
    RUTA_BD.parent.mkdir(exist_ok=True)
    if RUTA_BD.exists():
        RUTA_BD.unlink()
    conexion = sqlite3.connect(RUTA_BD)
    conexion.executescript(RUTA_ESQUEMA.read_text(encoding="utf-8"))
    conexion.execute("PRAGMA foreign_keys = ON")

    # Categorías (6)
    categorias = [(i, nombre) for i, nombre in enumerate(CATEGORIAS, start=1)]
    conexion.executemany("INSERT INTO categorias VALUES (?, ?)", categorias)

    # Proveedores (30)
    proveedores = []
    for i in range(1, 31):
        ciudad, provincia = random.choice(CIUDADES)
        proveedores.append((i, fake.company(), fake.street_address(), ciudad, provincia))
    conexion.executemany("INSERT INTO proveedores VALUES (?, ?, ?, ?, ?)", proveedores)

    # Piezas (100)
    piezas = []
    id_pieza = 1
    for id_categoria, (nombre_cat, (pmin, pmax, bases, cuantas)) in enumerate(CATEGORIAS.items(), start=1):
        for _ in range(cuantas):
            nombre = f"{random.choice(bases)} {random.randint(100, 999)}"
            precio = round(random.uniform(pmin, pmax), 2)
            piezas.append((id_pieza, nombre, random.choice(COLORES), precio, id_categoria))
            id_pieza += 1
    conexion.executemany("INSERT INTO piezas VALUES (?, ?, ?, ?, ?)", piezas)

    # Suministros (3.000, sin repetir proveedor + pieza + fecha)
    # 15 piezas tienen un único proveedor (para la vista de riesgo de la Parte III)
    proveedor_unico = {
        pieza: random.randint(1, 30) for pieza in random.sample(range(1, 101), 15)
    }
    claves = set()
    while len(claves) < 3000:
        pieza = random.randint(1, 100)
        prov = proveedor_unico.get(pieza, random.randint(1, 30))
        claves.add((prov, pieza, fecha_aleatoria()))
    suministros = [
        (prov, pieza, fecha.isoformat(), random.randint(10, 500))
        for prov, pieza, fecha in sorted(claves)
    ]
    conexion.executemany("INSERT INTO suministros VALUES (?, ?, ?, ?)", suministros)

    conexion.commit()

    for tabla in ["categorias", "proveedores", "piezas", "suministros"]:
        filas = conexion.execute(f"SELECT COUNT(*) FROM {tabla}").fetchone()[0]
        print(f"{tabla}: {filas} filas")
    conexion.close()


if __name__ == "__main__":
    main()