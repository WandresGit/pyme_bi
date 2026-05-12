-- ============================================================
-- Sistema de Análisis y Visualización de Datos - PYME Apartadó
-- Archivo: create_db.sql
-- Descripción: Creación de la base de datos relacional (3FN)
-- Autores: Willy Andrés Navarro Sánchez / Daniel Pérez Arango
-- Fecha: Mayo 2026
-- ============================================================

-- Crear base de datos
CREATE DATABASE IF NOT EXISTS pyme_bi
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_spanish_ci;

USE pyme_bi;

-- -------------------------------------------------------
-- Tabla: clientes
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS clientes (
    id_cliente    INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(120) NOT NULL,
    ciudad        VARCHAR(80)  NOT NULL DEFAULT 'Apartadó',
    telefono      VARCHAR(20),
    correo        VARCHAR(100),
    fecha_registro DATE NOT NULL DEFAULT (CURRENT_DATE),
    activo        TINYINT(1) NOT NULL DEFAULT 1,
    INDEX idx_ciudad (ciudad)
) COMMENT 'Registro de clientes de la PYME';

-- -------------------------------------------------------
-- Tabla: productos
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS productos (
    id_producto     INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(150) NOT NULL,
    categoria       VARCHAR(80)  NOT NULL,
    precio_unitario DECIMAL(12,2) NOT NULL,
    stock_actual    INT NOT NULL DEFAULT 0,
    stock_minimo    INT NOT NULL DEFAULT 5,
    activo          TINYINT(1) NOT NULL DEFAULT 1,
    INDEX idx_categoria (categoria),
    INDEX idx_stock (stock_actual, stock_minimo)
) COMMENT 'Catálogo de productos';

-- -------------------------------------------------------
-- Tabla: vendedores
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS vendedores (
    id_vendedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(120) NOT NULL,
    zona        VARCHAR(80)  NOT NULL DEFAULT 'Apartadó',
    activo      TINYINT(1) NOT NULL DEFAULT 1
) COMMENT 'Equipo de ventas';

-- -------------------------------------------------------
-- Tabla: ventas (cabecera)
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS ventas (
    id_venta    INT AUTO_INCREMENT PRIMARY KEY,
    fecha       DATE NOT NULL,
    id_cliente  INT NOT NULL,
    id_vendedor INT NOT NULL,
    total       DECIMAL(14,2) NOT NULL DEFAULT 0.00,
    estado      ENUM('pendiente','pagada','anulada') NOT NULL DEFAULT 'pagada',
    mes_venta   TINYINT GENERATED ALWAYS AS (MONTH(fecha)) STORED,
    anio_venta  SMALLINT GENERATED ALWAYS AS (YEAR(fecha)) STORED,
    FOREIGN KEY (id_cliente)  REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor),
    INDEX idx_fecha       (fecha),
    INDEX idx_mes_anio    (anio_venta, mes_venta),
    INDEX idx_cliente     (id_cliente),
    INDEX idx_vendedor    (id_vendedor)
) COMMENT 'Cabecera de ventas';

-- -------------------------------------------------------
-- Tabla: detalle_ventas
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS detalle_ventas (
    id_detalle   INT AUTO_INCREMENT PRIMARY KEY,
    id_venta     INT NOT NULL,
    id_producto  INT NOT NULL,
    cantidad     INT NOT NULL,
    precio_venta DECIMAL(12,2) NOT NULL,
    subtotal     DECIMAL(14,2) GENERATED ALWAYS AS (cantidad * precio_venta) STORED,
    FOREIGN KEY (id_venta)    REFERENCES ventas(id_venta) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    INDEX idx_venta    (id_venta),
    INDEX idx_producto (id_producto)
) COMMENT 'Líneas de detalle por venta';

-- -------------------------------------------------------
-- Tabla: inventario_movimientos
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS inventario_movimientos (
    id_movimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_producto   INT NOT NULL,
    fecha         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo          ENUM('entrada','salida') NOT NULL,
    cantidad      INT NOT NULL,
    referencia    VARCHAR(100) COMMENT 'Número de venta u orden de compra',
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    INDEX idx_producto_fecha (id_producto, fecha)
) COMMENT 'Trazabilidad de movimientos de inventario';

-- -------------------------------------------------------
-- Tabla: etl_log  (auditoría de ejecuciones ETL)
-- -------------------------------------------------------
CREATE TABLE IF NOT EXISTS etl_log (
    id_log           INT AUTO_INCREMENT PRIMARY KEY,
    fecha_ejecucion  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    archivo_origen   VARCHAR(200),
    registros_leidos INT DEFAULT 0,
    registros_cargados INT DEFAULT 0,
    registros_error  INT DEFAULT 0,
    duracion_seg     DECIMAL(8,2),
    estado           ENUM('exitoso','con_errores','fallido') NOT NULL,
    detalle          TEXT
) COMMENT 'Log de ejecuciones del proceso ETL';

-- -------------------------------------------------------
-- Vistas analíticas para Power BI
-- -------------------------------------------------------

-- Vista: ventas mensuales consolidadas
CREATE OR REPLACE VIEW v_ventas_mensual AS
SELECT
    v.anio_venta                        AS anio,
    v.mes_venta                         AS mes,
    CONCAT(v.anio_venta,'-',LPAD(v.mes_venta,2,'0')) AS periodo,
    COUNT(DISTINCT v.id_venta)          AS total_ventas,
    SUM(v.total)                        AS monto_total,
    COUNT(DISTINCT v.id_cliente)        AS clientes_activos,
    ROUND(AVG(v.total), 2)              AS ticket_promedio
FROM ventas v
WHERE v.estado = 'pagada'
GROUP BY v.anio_venta, v.mes_venta;

-- Vista: ventas por producto y categoría
CREATE OR REPLACE VIEW v_ventas_producto AS
SELECT
    p.id_producto,
    p.nombre        AS producto,
    p.categoria,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.subtotal) AS ingresos_total,
    COUNT(DISTINCT d.id_venta) AS num_ventas
FROM detalle_ventas d
JOIN productos p ON p.id_producto = d.id_producto
JOIN ventas v ON v.id_venta = d.id_venta AND v.estado = 'pagada'
GROUP BY p.id_producto, p.nombre, p.categoria;

-- Vista: alertas de stock
CREATE OR REPLACE VIEW v_alertas_stock AS
SELECT
    id_producto,
    nombre,
    categoria,
    stock_actual,
    stock_minimo,
    (stock_actual - stock_minimo)   AS margen_stock,
    CASE
        WHEN stock_actual = 0               THEN 'SIN_STOCK'
        WHEN stock_actual <= stock_minimo   THEN 'CRITICO'
        WHEN stock_actual <= stock_minimo*2 THEN 'BAJO'
        ELSE 'NORMAL'
    END AS estado_stock
FROM productos
WHERE activo = 1
ORDER BY margen_stock ASC;

-- Vista: top clientes
CREATE OR REPLACE VIEW v_top_clientes AS
SELECT
    c.id_cliente,
    c.nombre,
    c.ciudad,
    COUNT(v.id_venta)   AS total_compras,
    SUM(v.total)        AS monto_total,
    MAX(v.fecha)        AS ultima_compra
FROM clientes c
JOIN ventas v ON v.id_cliente = c.id_cliente AND v.estado = 'pagada'
GROUP BY c.id_cliente, c.nombre, c.ciudad
ORDER BY monto_total DESC;

SELECT 'Base de datos pyme_bi creada exitosamente.' AS resultado;
