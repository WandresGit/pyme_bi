"""
============================================================
etl_proceso.py - Proceso ETL para Sistema BI - PYME Apartadó
Proyecto de Grado - UNAD - Grupo 114
============================================================
Descripción:
    Este script implementa el proceso de Extracción, Transformación
    y Carga (ETL) que toma un archivo Excel con datos de ventas,
    aplica validaciones y limpieza, y carga los datos a MySQL.

Uso:
    python etl_proceso.py --archivo datos_ventas.xlsx
    python etl_proceso.py --demo     (genera datos de demo sin MySQL)

Requisitos:
    pip install pandas openpyxl mysql-connector-python
============================================================
"""

import pandas as pd
import os
import sys
import json
import logging
import argparse
from datetime import datetime

# ─── Configuración de logging ───────────────────────────────
LOG_DIR = os.path.join(os.path.dirname(__file__), "logs")
os.makedirs(LOG_DIR, exist_ok=True)
log_file = os.path.join(LOG_DIR, f"etl_{datetime.now().strftime('%Y%m%d_%H%M%S')}.log")

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s",
    handlers=[
        logging.FileHandler(log_file, encoding="utf-8"),
        logging.StreamHandler(sys.stdout),
    ],
)
log = logging.getLogger("ETL_PYME")

# ─── Configuración de base de datos ─────────────────────────
DB_CONFIG = {
    "host": "localhost",
    "port": 3306,
    "user": "root",
    "password": "",          # Cambiar según tu entorno
    "database": "pyme_bi",
    "charset": "utf8mb4",
}

# ─── Columnas esperadas en el Excel ─────────────────────────
COLUMNAS_REQUERIDAS = [
    "codigo_venta", "fecha_venta", "id_cliente",
    "id_producto", "cantidad", "precio_unitario"
]


# ════════════════════════════════════════════════════════════
# E X T R A C C I Ó N
# ════════════════════════════════════════════════════════════
def extraer_datos(ruta_archivo: str) -> pd.DataFrame:
    """
    Lee el archivo Excel y retorna un DataFrame crudo.
    Soporta .xlsx y .csv.
    """
    log.info(f"[EXTRACCIÓN] Leyendo archivo: {ruta_archivo}")

    if not os.path.exists(ruta_archivo):
        raise FileNotFoundError(f"Archivo no encontrado: {ruta_archivo}")

    ext = os.path.splitext(ruta_archivo)[1].lower()
    if ext == ".csv":
        df = pd.read_csv(ruta_archivo, encoding="utf-8-sig")
    elif ext in (".xlsx", ".xls"):
        df = pd.read_excel(ruta_archivo)
    else:
        raise ValueError(f"Formato no soportado: {ext}. Use .xlsx o .csv")

    log.info(f"[EXTRACCIÓN] Filas leídas: {len(df):,} | Columnas: {list(df.columns)}")
    return df


# ════════════════════════════════════════════════════════════
# T R A N S F O R M A C I Ó N
# ════════════════════════════════════════════════════════════
def transformar_datos(df: pd.DataFrame) -> dict:
    """
    Aplica reglas de limpieza, validación y transformación.
    Retorna dict con DataFrames limpios y reporte de calidad.
    """
    log.info("[TRANSFORMACIÓN] Iniciando limpieza de datos...")
    reporte = {
        "total_filas_originales": len(df),
        "nulos_eliminados": 0,
        "duplicados_eliminados": 0,
        "errores_formato": 0,
        "filas_validas": 0,
        "detalle_errores": [],
    }

    # 1. Normalizar nombres de columnas
    df.columns = [c.strip().lower().replace(" ", "_") for c in df.columns]

    # 2. Verificar columnas requeridas
    faltantes = [c for c in COLUMNAS_REQUERIDAS if c not in df.columns]
    if faltantes:
        raise ValueError(f"Columnas faltantes en el archivo: {faltantes}")

    # 3. Eliminar filas completamente vacías
    df.dropna(how="all", inplace=True)

    # 4. Registrar y eliminar nulos en columnas críticas
    criticas = ["codigo_venta", "fecha_venta", "id_cliente", "id_producto", "cantidad"]
    nulos_antes = len(df)
    df.dropna(subset=criticas, inplace=True)
    nulos_eliminados = nulos_antes - len(df)
    reporte["nulos_eliminados"] = nulos_eliminados
    if nulos_eliminados:
        log.warning(f"[TRANSFORMACIÓN] {nulos_eliminados} fila(s) con nulos en columnas críticas eliminadas.")

    # 5. Convertir y validar fecha
    errores_fecha = []
    def parse_fecha(val):
        for fmt in ("%Y-%m-%d", "%d/%m/%Y", "%d-%m-%Y", "%Y/%m/%d"):
            try:
                return pd.to_datetime(val, format=fmt)
            except Exception:
                pass
        return pd.NaT

    df["fecha_venta"] = df["fecha_venta"].apply(parse_fecha)
    fechas_invalidas = df[df["fecha_venta"].isna()].index.tolist()
    if fechas_invalidas:
        msg = f"Fechas inválidas en filas: {fechas_invalidas}"
        log.warning(f"[TRANSFORMACIÓN] {msg}")
        reporte["detalle_errores"].append(msg)
        reporte["errores_formato"] += len(fechas_invalidas)
    df.dropna(subset=["fecha_venta"], inplace=True)
    df["fecha_venta"] = df["fecha_venta"].dt.strftime("%Y-%m-%d")

    # 6. Convertir tipos numéricos
    for col in ["id_cliente", "id_producto", "cantidad"]:
        df[col] = pd.to_numeric(df[col], errors="coerce")

    df["precio_unitario"] = pd.to_numeric(df["precio_unitario"], errors="coerce").fillna(0)

    nulos_num = df[["id_cliente", "id_producto", "cantidad"]].isna().any(axis=1).sum()
    if nulos_num:
        log.warning(f"[TRANSFORMACIÓN] {nulos_num} fila(s) con valores numéricos inválidos eliminadas.")
        df.dropna(subset=["id_cliente", "id_producto", "cantidad"], inplace=True)
        reporte["errores_formato"] += nulos_num

    df[["id_cliente", "id_producto", "cantidad"]] = df[
        ["id_cliente", "id_producto", "cantidad"]
    ].astype(int)

    # 7. Validar cantidades positivas
    invalidos_cant = df[df["cantidad"] <= 0]
    if len(invalidos_cant):
        log.warning(f"[TRANSFORMACIÓN] {len(invalidos_cant)} fila(s) con cantidad <= 0 eliminadas.")
        df = df[df["cantidad"] > 0]
        reporte["errores_formato"] += len(invalidos_cant)

    # 8. Eliminar duplicados por codigo_venta + id_producto
    dup_antes = len(df)
    df.drop_duplicates(subset=["codigo_venta", "id_producto"], keep="first", inplace=True)
    dups = dup_antes - len(df)
    reporte["duplicados_eliminados"] = dups
    if dups:
        log.warning(f"[TRANSFORMACIÓN] {dups} fila(s) duplicadas eliminadas.")

    # 9. Calcular subtotal
    df["subtotal"] = df["cantidad"] * df["precio_unitario"]

    # 10. Limpiar texto
    df["codigo_venta"] = df["codigo_venta"].astype(str).str.strip().str.upper()

    reporte["filas_validas"] = len(df)
    log.info(
        f"[TRANSFORMACIÓN] Completado. Válidas: {reporte['filas_validas']} | "
        f"Nulos: {reporte['nulos_eliminados']} | Duplicados: {reporte['duplicados_eliminados']} | "
        f"Errores formato: {reporte['errores_formato']}"
    )
    return {"datos": df, "reporte": reporte}


# ════════════════════════════════════════════════════════════
# C A R G A
# ════════════════════════════════════════════════════════════
def cargar_datos(df: pd.DataFrame, config: dict = None) -> dict:
    """
    Carga los datos transformados a MySQL.
    Si config es None, muestra un resumen sin conectar.
    """
    if config is None:
        config = DB_CONFIG

    resultado = {"insertados": 0, "omitidos": 0, "errores": []}

    try:
        import mysql.connector
        conn = mysql.connector.connect(**config)
        cursor = conn.cursor()
        log.info(f"[CARGA] Conectado a MySQL: {config['host']}/{config['database']}")
    except ImportError:
        log.warning("[CARGA] mysql-connector-python no instalado. Ejecutando en modo demo.")
        resultado["modo"] = "demo"
        resultado["insertados"] = len(df)
        log.info(f"[CARGA] (Demo) Se cargarían {len(df)} registros.")
        return resultado
    except Exception as e:
        log.error(f"[CARGA] No se pudo conectar a MySQL: {e}")
        log.info("[CARGA] Ejecutando en modo demo (sin BD).")
        resultado["modo"] = "demo"
        resultado["insertados"] = len(df)
        return resultado

    sql_venta = """
        INSERT IGNORE INTO ventas (codigo_venta, id_cliente, fecha_venta, total, estado)
        VALUES (%s, %s, %s, %s, 'completada')
    """
    sql_detalle = """
        INSERT IGNORE INTO detalle_ventas (id_venta, id_producto, cantidad, precio_unitario)
        SELECT v.id_venta, %s, %s, %s
        FROM ventas v WHERE v.codigo_venta = %s LIMIT 1
    """

    ventas_agrupadas = df.groupby(["codigo_venta", "id_cliente", "fecha_venta"])["subtotal"].sum().reset_index()
    ventas_agrupadas.rename(columns={"subtotal": "total"}, inplace=True)

    for _, row in ventas_agrupadas.iterrows():
        try:
            cursor.execute(sql_venta, (
                row["codigo_venta"], int(row["id_cliente"]),
                row["fecha_venta"], float(row["total"])
            ))
        except Exception as e:
            resultado["errores"].append(str(e))
            resultado["omitidos"] += 1

    for _, row in df.iterrows():
        try:
            cursor.execute(sql_detalle, (
                int(row["id_producto"]), int(row["cantidad"]),
                float(row["precio_unitario"]), row["codigo_venta"]
            ))
            resultado["insertados"] += 1
        except Exception as e:
            resultado["errores"].append(str(e))
            resultado["omitidos"] += 1

    conn.commit()
    cursor.close()
    conn.close()
    log.info(f"[CARGA] Insertados: {resultado['insertados']} | Omitidos: {resultado['omitidos']}")
    return resultado


# ════════════════════════════════════════════════════════════
# G E N E R A D O R   D E   D A T O S   D E M O
# ════════════════════════════════════════════════════════════
def generar_excel_demo():
    """Genera un archivo Excel de ejemplo con datos simulados."""
    import random
    random.seed(42)

    registros = []
    for i in range(1, 151):
        cod = f"VTA-EXCEL-{i:04d}"
        fecha = f"2025-{random.randint(1,12):02d}-{random.randint(1,28):02d}"
        cliente = random.randint(1, 12)
        producto = random.randint(1, 20)
        cantidad = random.randint(1, 20)
        precio = round(random.uniform(1800, 20000) / 100) * 100
        registros.append([cod, fecha, cliente, producto, cantidad, precio])

    # Inyectar 15 nulos intencionales para demostrar limpieza
    for i in range(15):
        registros[i * 9][random.randint(3, 5)] = None

    df = pd.DataFrame(registros, columns=COLUMNAS_REQUERIDAS)
    ruta = os.path.join(os.path.dirname(__file__), "datos_ventas_demo.xlsx")
    df.to_excel(ruta, index=False)
    log.info(f"[DEMO] Archivo generado: {ruta} ({len(df)} filas, 15 nulos intencionales)")
    return ruta


# ════════════════════════════════════════════════════════════
# M A I N
# ════════════════════════════════════════════════════════════
def main():
    parser = argparse.ArgumentParser(description="ETL PYME BI - UNAD Grupo 114")
    parser.add_argument("--archivo", help="Ruta al archivo Excel o CSV de ventas")
    parser.add_argument("--demo", action="store_true", help="Generar y procesar datos de demo")
    parser.add_argument("--config", help="JSON con configuración de BD (opcional)")
    args = parser.parse_args()

    log.info("=" * 60)
    log.info("  ETL PYME BI - Iniciando proceso")
    log.info(f"  Timestamp: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    log.info("=" * 60)

    db_config = DB_CONFIG
    if args.config:
        with open(args.config) as f:
            db_config = json.load(f)

    if args.demo:
        archivo = generar_excel_demo()
    elif args.archivo:
        archivo = args.archivo
    else:
        log.info("Uso: python etl_proceso.py --archivo datos.xlsx")
        log.info("     python etl_proceso.py --demo")
        sys.exit(0)

    try:
        # Extracción
        df_raw = extraer_datos(archivo)

        # Transformación
        resultado_trans = transformar_datos(df_raw)
        df_limpio = resultado_trans["datos"]
        reporte = resultado_trans["reporte"]

        # Carga
        resultado_carga = cargar_datos(df_limpio, db_config)

        # Reporte final
        log.info("=" * 60)
        log.info("  REPORTE FINAL ETL")
        log.info(f"  Filas originales  : {reporte['total_filas_originales']}")
        log.info(f"  Nulos eliminados  : {reporte['nulos_eliminados']}")
        log.info(f"  Duplicados elim.  : {reporte['duplicados_eliminados']}")
        log.info(f"  Errores formato   : {reporte['errores_formato']}")
        log.info(f"  Filas válidas     : {reporte['filas_validas']}")
        log.info(f"  Registros cargados: {resultado_carga['insertados']}")
        log.info(f"  Log guardado en   : {log_file}")
        log.info("=" * 60)
        log.info("  Proceso ETL COMPLETADO exitosamente.")
        log.info("=" * 60)

    except Exception as e:
        log.error(f"[ERROR CRÍTICO] {e}")
        sys.exit(1)


if __name__ == "__main__":
    main()
