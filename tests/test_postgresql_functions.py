import psycopg2
import pytest

# Configuración de conexión a PostgreSQL
DB_CONFIG = {
    "host": "localhost",
    "database": "test_db",
    "user": "postgres",
    "password": "postgres",
    "port": 5432
}

@pytest.fixture(scope="module")
def connection():
    """Crea y cierra la conexión a la base de datos."""
    conn = psycopg2.connect(**DB_CONFIG)
    yield conn
    conn.close()

def test_calcular_precio_final(connection):
    """Prueba la función calcular_precio_final(precio_original, porcentaje_descuento)."""
    cur = connection.cursor()
    cur.execute("SELECT calcular_precio_final(1000, 10);")
    result = cur.fetchone()[0]
    assert result == 900  # 10% de descuento
    cur.close()

def test_validar_email(connection):
    """Prueba la función validar_email(email)."""
    cur = connection.cursor()
    cur.execute("SELECT validar_email('usuario@dominio.com');")
    assert cur.fetchone()[0] is True

    cur.execute("SELECT validar_email('correo_invalido');")
    assert cur.fetchone()[0] is False
    cur.close()

def test_obtener_productos_stock_bajo(connection):
    """Prueba obtener_productos_stock_bajo(cantidad_minima)."""
    cur = connection.cursor()
    cur.execute("SELECT * FROM obtener_productos_stock_bajo(10);")
    rows = cur.fetchall()
    # Según los datos insertados, solo 'Laptop' y 'Teclado' tienen stock < 10
    nombres = [r[1] for r in rows]
    assert 'Laptop' in nombres
    assert 'Teclado' in nombres
    cur.close()

def test_obtener_dia_semana(connection):
    """Prueba la función obtener_dia_semana(fecha_dada)."""
    cur = connection.cursor()
    cur.execute("SELECT obtener_dia_semana('2025-11-11');")
    result = cur.fetchone()[0].strip()  # quitar espacios
    assert result.lower().startswith('tue') or result.lower().startswith('mar')  # idioma depende del locale
    cur.close()
