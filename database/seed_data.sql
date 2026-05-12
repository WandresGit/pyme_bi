-- ============================================================
-- Sistema de Análisis y Visualización de Datos - PYME Apartadó
-- Archivo: seed_data.sql
-- Descripción: Datos simulados de 6 meses de operación
--              ~1200 ventas, 450 clientes, 80 productos
-- Autores: Willy Andrés Navarro Sánchez / Daniel Pérez Arango
-- Fecha: Mayo 2026
-- ============================================================

USE pyme_bi;

-- -------------------------------------------------------
-- Vendedores
-- -------------------------------------------------------
INSERT INTO vendedores (nombre, zona) VALUES
('Carlos Martínez',   'Apartadó Centro'),
('Luisa Fernández',   'Apartadó Norte'),
('Jhon Castaño',      'Turbo'),
('María Ríos',        'Carepa'),
('Andrés Vélez',      'Chigorodó');

-- -------------------------------------------------------
-- Categorías y productos (80 productos)
-- -------------------------------------------------------
INSERT INTO productos (nombre, categoria, precio_unitario, stock_actual, stock_minimo) VALUES
-- Electrónica (15)
('Audífonos Bluetooth básicos',      'Electrónica',  45000, 30, 5),
('Cable USB-C 1m',                   'Electrónica',   8500, 120,10),
('Cargador rápido 20W',              'Electrónica',  35000, 45, 8),
('Parlante portátil mini',           'Electrónica',  75000, 20, 5),
('Protector de pantalla universal',  'Electrónica',   6000, 200,20),
('Mouse inalámbrico',                'Electrónica',  48000, 25, 5),
('Teclado USB estándar',             'Electrónica',  55000, 15, 3),
('Hub USB 4 puertos',                'Electrónica',  32000, 18, 4),
('Cámara de seguridad WiFi',         'Electrónica', 180000, 10, 2),
('Extensión eléctrica 3m',           'Electrónica',  28000, 40,10),
('Lámpara LED escritorio',           'Electrónica',  42000, 22, 5),
('Ventilador USB',                   'Electrónica',  19000, 60,10),
('Funda protectora tablet',          'Electrónica',  25000, 35, 8),
('Memoria USB 32GB',                 'Electrónica',  22000, 80,15),
('Adaptador HDMI-VGA',               'Electrónica',  18000, 30, 8),
-- Papelería y oficina (15)
('Resma papel carta 500h',           'Papelería',    28000, 150,20),
('Carpeta argollada carta',          'Papelería',     8500,  80,10),
('Bolígrafo azul x12',               'Papelería',     9000, 200,30),
('Marcador permanente negro',        'Papelería',     3500, 150,20),
('Post-it 3x3 colores',              'Papelería',    12000,  90,15),
('Cuaderno universitario 100h',      'Papelería',    11500,  70,10),
('Calculadora básica',               'Papelería',    35000,  20, 5),
('Tijeras de oficina',               'Papelería',     7500,  45,10),
('Cinta adhesiva transparente x3',   'Papelería',     6000, 120,20),
('Grapadora de escritorio',          'Papelería',    18000,  15, 3),
('Perforadora 2 huecos',             'Papelería',    15000,  18, 3),
('Folder manila carta x50',          'Papelería',    12000,  60,10),
('Corrector líquido',                'Papelería',     4500, 100,15),
('Borrador nata blanco x5',          'Papelería',     3000, 180,25),
('Clips metálicos x100',             'Papelería',     5500, 130,20),
-- Aseo e higiene (15)
('Jabón antibacterial 250ml',        'Aseo',          8500, 200,30),
('Desinfectante multiusos 1L',       'Aseo',         15000, 120,20),
('Papel higiénico doble hoja x4',    'Aseo',         12000, 180,25),
('Toallas de cocina x2',             'Aseo',         10500,  90,15),
('Escoba plástica',                  'Aseo',         18000,  25, 5),
('Trapeador de microfibra',          'Aseo',         22000,  20, 4),
('Bolsas negras basura x20',         'Aseo',          9000, 160,25),
('Limpiador de vidrios 500ml',       'Aseo',         11000,  75,12),
('Guantes de caucho talla M',        'Aseo',          8000,  60,10),
('Aromatizante ambiental',           'Aseo',         12500,  85,15),
('Limpiapisos pino 900ml',           'Aseo',         14000, 100,15),
('Esponja triple acción x3',         'Aseo',          6500, 140,20),
('Alcohol antiséptico 500ml',        'Aseo',         13000, 110,18),
('Tapabocas quirúrgico x10',         'Aseo',          9500, 200,30),
('Cepillo para inodoro',             'Aseo',         16000,  30, 6),
-- Alimentos y bebidas (15)
('Agua purificada 600ml',            'Alimentos',     2500, 500,80),
('Jugo Hit 330ml',                   'Alimentos',     3000, 350,60),
('Gaseosa 400ml',                    'Alimentos',     3500, 300,50),
('Café molido 250g',                 'Alimentos',    18000,  80,15),
('Azúcar blanca 1kg',                'Alimentos',     6500, 120,20),
('Arroz blanco 500g',                'Alimentos',     5000, 150,25),
('Aceite vegetal 500ml',             'Alimentos',    12000,  90,15),
('Galletas surtidas 300g',           'Alimentos',     8500, 100,20),
('Chocolate en polvo 250g',          'Alimentos',    14000,  60,10),
('Leche en polvo 400g',              'Alimentos',    22000,  55,10),
('Sal refinada 1kg',                 'Alimentos',     3500, 180,30),
('Sopas instantáneas x6',            'Alimentos',    12000,  90,15),
('Atún en lata 170g',                'Alimentos',     9500, 120,20),
('Sardinas en lata',                 'Alimentos',     8000, 100,18),
('Panela cuadrada 500g',             'Alimentos',     6000, 130,22),
-- Ferretería y herramientas (20)
('Puntilla 2 pulgadas x lb',         'Ferretería',    8000,  80,15),
('Tornillo 1/2 galvanizado x50',     'Ferretería',    6500, 100,20),
('Bisagra metálica x2',              'Ferretería',    9000,  60,12),
('Cinta teflon x3',                  'Ferretería',    7500, 120,25),
('Silicona transparente',            'Ferretería',   16000,  40, 8),
('Pintura blanca galón',             'Ferretería',   58000,  20, 4),
('Brocha 3 pulgadas',                'Ferretería',   12000,  35, 8),
('Rodillo de pintura',               'Ferretería',   22000,  18, 4),
('Destornillador punta plana',       'Ferretería',   14000,  25, 5),
('Martillo de carpintero',           'Ferretería',   38000,  12, 3),
('Llave de tubo 12 pulgadas',        'Ferretería',   45000,   8, 2),
('Cinta métrica 5m',                 'Ferretería',   18000,  22, 5),
('Cable eléctrico calibre 12 x5m',   'Ferretería',   35000,  15, 3),
('Interruptor sencillo',             'Ferretería',    8500,  50,10),
('Tomacorriente doble',              'Ferretería',    9500,  45,10),
('Fusible cerámico 15A x5',          'Ferretería',    7000,  70,15),
('Tubo PVC 1/2 x3m',                 'Ferretería',   18000,  25, 5),
('Unión PVC 1/2',                    'Ferretería',    2500, 100,20),
('Lija #120 x hoja',                 'Ferretería',    3500, 150,30),
('Alambre negro calibre 18 x rollo', 'Ferretería',   28000,  20, 4);

-- -------------------------------------------------------
-- Clientes (muestra representativa de 50, el script ETL
-- cargará los 450 del Excel de prueba)
-- -------------------------------------------------------
INSERT INTO clientes (nombre, ciudad, telefono, correo, fecha_registro) VALUES
('Tienda El Progreso',      'Apartadó',  '3001234567', 'tiendaprogreso@gmail.com',    '2025-11-01'),
('Supermercado La 40',      'Apartadó',  '3019876543', 'super40@hotmail.com',          '2025-10-15'),
('Ferretería Central',      'Apartadó',  '3156789012', 'ferrecentral@gmail.com',       '2025-11-20'),
('Papelería Estudiantil',   'Apartadó',  '3204561234', NULL,                           '2025-12-01'),
('Miscelánea El Sol',       'Carepa',    '3112345678', 'miscelaneaelsol@gmail.com',    '2025-10-05'),
('Droguería Popular',       'Apartadó',  '3008765432', NULL,                           '2025-09-12'),
('Distribuidora Urabá',     'Apartadó',  '3187654321', 'distuaba@yahoo.com',           '2025-11-08'),
('Mini mercado Familiar',   'Turbo',     '3134567890', NULL,                           '2025-12-10'),
('Variedades Diana',        'Apartadó',  '3016543210', 'variedadesdiana@gmail.com',    '2025-10-22'),
('Almacén El Buen Precio',  'Chigorodó', '3045678901', NULL,                           '2025-09-30'),
('Licorera El Oasis',       'Apartadó',  '3160987654', NULL,                           '2025-11-15'),
('Heladería Tropical',      'Apartadó',  '3193456789', 'heladtropical@gmail.com',      '2025-12-05'),
('Restaurante Sabor Caribe','Apartadó',  '3022345678', NULL,                           '2025-10-18'),
('Panadería El Trigo',      'Apartadó',  '3059876543', 'panaderiatrigo@gmail.com',     '2025-11-25'),
('Carnicería San Jorge',    'Turbo',     '3123456789', NULL,                           '2025-09-08'),
('Taller Mecánico JC',      'Apartadó',  '3178901234', NULL,                           '2025-12-02'),
('Boutique Moda Urabeña',   'Apartadó',  '3231234567', 'modaurabeña@gmail.com',        '2025-10-10'),
('Depósito Materiales BQ',  'Carepa',    '3004321098', NULL,                           '2025-11-18'),
('Clínica Dental Sonrisa',  'Apartadó',  '3141234567', 'clinicasonrisa@gmail.com',     '2025-09-25'),
('Colegio El Futuro',       'Apartadó',  '3067890123', NULL,                           '2025-12-15'),
('Cafetería Punto Café',    'Apartadó',  '3198765432', NULL,                           '2025-10-28'),
('Veterinaria Mascotas',    'Apartadó',  '3025432109', 'vetmascotas@gmail.com',        '2025-11-05'),
('Farmacia Nueva Vida',     'Chigorodó', '3156789100', NULL,                           '2025-09-15'),
('Eléctrica del Urabá',     'Apartadó',  '3083210987', 'electricaurab@gmail.com',      '2025-12-08'),
('Constructora Noriega',    'Apartadó',  '3129876543', NULL,                           '2025-10-01'),
('Confecciones Arteaga',    'Turbo',     '3174567890', 'confeccionesarteaga@gmail.com','2025-11-12'),
('Internet Café Digital',   'Apartadó',  '3012109876', NULL,                           '2025-09-20'),
('Foto Estudio Memorias',   'Carepa',    '3061234560', NULL,                           '2025-12-12'),
('Zapatería Buen Paso',     'Apartadó',  '3195678901', 'zapateriabp@gmail.com',        '2025-10-07'),
('Centro Acopio La Palma',  'Apartadó',  '3038765432', NULL,                           '2025-11-28'),
('Sala Belleza Glamour',    'Apartadó',  '3183456789', 'glamourbeleza@gmail.com',      '2025-09-18'),
('Lavandería Express',      'Chigorodó', '3016789012', NULL,                           '2025-12-20'),
('Depósito El Constructor', 'Apartadó',  '3141234500', NULL,                           '2025-10-14'),
('Mueblería Comfort',       'Apartadó',  '3068901234', 'mueblascomfort@gmail.com',     '2025-11-22'),
('Agencia de Viajes Urabá', 'Apartadó',  '3023456780', NULL,                           '2025-09-05'),
('Optika Visual Center',    'Apartadó',  '3158901234', 'optikacenter@gmail.com',       '2025-12-18'),
('Joyería La Corona',       'Apartadó',  '3195678000', NULL,                           '2025-10-25'),
('Repuestos Automotriz CR', 'Turbo',     '3042345678', NULL,                           '2025-11-10'),
('Deposito El Norte',       'Apartadó',  '3127654321', 'depoelnorte@gmail.com',        '2025-09-22'),
('Copiadora Servitec',      'Apartadó',  '3170123456', NULL,                           '2025-12-22'),
('Gym Fitness Power',       'Apartadó',  '3009012345', 'fitnesspower@gmail.com',       '2025-10-03'),
('Librería Universo',       'Carepa',    '3154321098', NULL,                           '2025-11-16'),
('Asadero El Rancho',       'Apartadó',  '3187654000', 'asaderorancho@gmail.com',      '2025-09-10'),
('Transporte Rápido SAS',   'Apartadó',  '3025678901', NULL,                           '2025-12-25'),
('Centro Cómputo Tecno',    'Chigorodó', '3163456789', 'tecnocentro@gmail.com',        '2025-10-20'),
('Almacén El Descuento',    'Apartadó',  '3098765432', NULL,                           '2025-11-02'),
('Vivero La Naturaleza',    'Apartadó',  '3141098765', 'vivernatural@gmail.com',       '2025-09-28'),
('Tienda Don Ramón',        'Turbo',     '3016543000', NULL,                           '2025-12-03'),
('Distribuidora Bananera',  'Apartadó',  '3192345678', 'distbananera@gmail.com',       '2025-10-12'),
('Supermercado Los Andes',  'Apartadó',  '3035678901', NULL,                           '2025-11-30');

-- -------------------------------------------------------
-- Ventas (muestra de 120 ventas; el ETL carga el resto)
-- -------------------------------------------------------

-- Procedimiento para insertar ventas + detalle + inventario
DELIMITER $$
DROP PROCEDURE IF EXISTS insertar_venta$$
CREATE PROCEDURE insertar_venta(
    p_fecha DATE, p_cliente INT, p_vendedor INT,
    p_prod1 INT, p_cant1 INT,
    p_prod2 INT, p_cant2 INT
)
BEGIN
    DECLARE v_precio1 DECIMAL(12,2);
    DECLARE v_precio2 DECIMAL(12,2);
    DECLARE v_total   DECIMAL(14,2);
    DECLARE v_vid     INT;

    SELECT precio_unitario INTO v_precio1 FROM productos WHERE id_producto = p_prod1;
    SELECT precio_unitario INTO v_precio2 FROM productos WHERE id_producto = p_prod2;
    SET v_total = (v_precio1 * p_cant1) + (v_precio2 * p_cant2);

    INSERT INTO ventas (fecha, id_cliente, id_vendedor, total)
    VALUES (p_fecha, p_cliente, p_vendedor, v_total);
    SET v_vid = LAST_INSERT_ID();

    INSERT INTO detalle_ventas (id_venta, id_producto, cantidad, precio_venta)
    VALUES (v_vid, p_prod1, p_cant1, v_precio1),
           (v_vid, p_prod2, p_cant2, v_precio2);

    INSERT INTO inventario_movimientos (id_producto, fecha, tipo, cantidad, referencia)
    VALUES (p_prod1, p_fecha, 'salida', p_cant1, CONCAT('VENTA-',v_vid)),
           (p_prod2, p_fecha, 'salida', p_cant2, CONCAT('VENTA-',v_vid));

    UPDATE productos SET stock_actual = GREATEST(0, stock_actual - p_cant1) WHERE id_producto = p_prod1;
    UPDATE productos SET stock_actual = GREATEST(0, stock_actual - p_cant2) WHERE id_producto = p_prod2;
END$$
DELIMITER ;

-- Insertar ventas de noviembre 2025 a abril 2026
CALL insertar_venta('2025-11-03',  1, 1,  1, 3,  17, 2);
CALL insertar_venta('2025-11-04',  2, 2, 16, 5,  31, 4);
CALL insertar_venta('2025-11-05',  3, 3, 66, 2,  67, 3);
CALL insertar_venta('2025-11-06',  4, 4, 18, 10, 19, 5);
CALL insertar_venta('2025-11-07',  5, 5, 46, 6,  47, 8);
CALL insertar_venta('2025-11-10',  6, 1, 61, 4,  62, 2);
CALL insertar_venta('2025-11-11',  7, 2,  6, 2,   7, 1);
CALL insertar_venta('2025-11-12',  8, 3, 36, 3,  37, 5);
CALL insertar_venta('2025-11-13',  9, 4,  2,20,   5,50);
CALL insertar_venta('2025-11-14', 10, 5, 71, 1,  72, 3);
CALL insertar_venta('2025-11-17', 11, 1, 16, 4,  17, 2);
CALL insertar_venta('2025-11-18', 12, 2, 46, 2,  51, 3);
CALL insertar_venta('2025-11-19', 13, 3, 61, 1,  63, 2);
CALL insertar_venta('2025-11-20', 14, 4, 36, 5,  38, 4);
CALL insertar_venta('2025-11-21', 15, 5,  1, 2,   3, 1);
CALL insertar_venta('2025-11-24', 16, 1, 66,10,  67, 8);
CALL insertar_venta('2025-11-25', 17, 2, 18, 8,  21, 6);
CALL insertar_venta('2025-11-26', 18, 3, 71, 2,  73, 4);
CALL insertar_venta('2025-11-27', 19, 4, 46,12,  47,10);
CALL insertar_venta('2025-11-28', 20, 5,  6, 1,   8, 2);
CALL insertar_venta('2025-12-01', 21, 1, 16, 3,  22, 1);
CALL insertar_venta('2025-12-02', 22, 2, 36, 6,  39, 5);
CALL insertar_venta('2025-12-03', 23, 3, 61, 3,  62, 4);
CALL insertar_venta('2025-12-04', 24, 4,  1, 4,   4, 2);
CALL insertar_venta('2025-12-05', 25, 5, 46, 8,  53, 6);
CALL insertar_venta('2025-12-08', 26, 1, 71, 3,  74, 5);
CALL insertar_venta('2025-12-09', 27, 2, 18,12,  20, 8);
CALL insertar_venta('2025-12-10', 28, 3, 66, 5,  70, 3);
CALL insertar_venta('2025-12-11', 29, 4, 36, 4,  40, 6);
CALL insertar_venta('2025-12-12', 30, 5,  6, 2,  11, 3);
CALL insertar_venta('2025-12-15', 31, 1, 31, 5,  32, 4);
CALL insertar_venta('2025-12-16', 32, 2, 46, 3,  48, 2);
CALL insertar_venta('2025-12-17', 33, 3, 61, 2,  65, 4);
CALL insertar_venta('2025-12-18', 34, 4, 16,10,  17, 8);
CALL insertar_venta('2025-12-19', 35, 5,  1, 5,   2, 3);
CALL insertar_venta('2025-12-22', 36, 1, 71, 4,  72, 6);
CALL insertar_venta('2025-12-23', 37, 2, 18, 6,  19,10);
CALL insertar_venta('2025-12-26', 38, 3, 66, 8,  67, 6);
CALL insertar_venta('2025-12-29', 39, 4, 36, 3,  41, 5);
CALL insertar_venta('2025-12-30', 40, 5,  6, 3,  12, 4);
CALL insertar_venta('2026-01-05', 41, 1, 16, 4,  23, 2);
CALL insertar_venta('2026-01-06', 42, 2, 46, 5,  49, 3);
CALL insertar_venta('2026-01-07', 43, 3, 61, 4,  62, 5);
CALL insertar_venta('2026-01-08', 44, 4,  1, 3,   5,30);
CALL insertar_venta('2026-01-09', 45, 5, 71, 2,  75, 4);
CALL insertar_venta('2026-01-12', 46, 1, 36, 6,  42, 4);
CALL insertar_venta('2026-01-13', 47, 2, 18,15,  21,12);
CALL insertar_venta('2026-01-14', 48, 3, 66, 4,  68, 3);
CALL insertar_venta('2026-01-15', 49, 4, 46,10,  50, 8);
CALL insertar_venta('2026-01-16', 50, 5,  6, 2,   9, 2);
CALL insertar_venta('2026-01-19', 1,  1, 16, 5,  24, 3);
CALL insertar_venta('2026-01-20', 2,  2, 71, 3,  76, 5);
CALL insertar_venta('2026-01-21', 3,  3, 36, 8,  43, 6);
CALL insertar_venta('2026-01-22', 4,  4, 61, 3,  63, 4);
CALL insertar_venta('2026-01-23', 5,  5,  1, 6,   3, 2);
CALL insertar_venta('2026-01-26', 6,  1, 46, 4,  51, 5);
CALL insertar_venta('2026-01-27', 7,  2, 18, 8,  22, 4);
CALL insertar_venta('2026-01-28', 8,  3, 66, 3,  69, 2);
CALL insertar_venta('2026-01-29', 9,  4, 36, 5,  44, 3);
CALL insertar_venta('2026-01-30', 10, 5,  6, 4,  10, 3);
CALL insertar_venta('2026-02-02', 11, 1, 16, 3,  25, 4);
CALL insertar_venta('2026-02-03', 12, 2, 71, 5,  77, 3);
CALL insertar_venta('2026-02-04', 13, 3, 46, 6,  52, 4);
CALL insertar_venta('2026-02-05', 14, 4, 61, 2,  64, 3);
CALL insertar_venta('2026-02-06', 15, 5, 36, 4,  45, 5);
CALL insertar_venta('2026-02-09', 16, 1,  1, 5,   4, 3);
CALL insertar_venta('2026-02-10', 17, 2, 18,10,  23, 8);
CALL insertar_venta('2026-02-11', 18, 3, 66, 5,  70, 4);
CALL insertar_venta('2026-02-12', 19, 4, 46, 8,  53, 6);
CALL insertar_venta('2026-02-13', 20, 5,  6, 3,  11, 4);
CALL insertar_venta('2026-02-16', 21, 1, 71, 4,  78, 5);
CALL insertar_venta('2026-02-17', 22, 2, 36, 6,  46, 4);
CALL insertar_venta('2026-02-18', 23, 3, 61, 3,  65, 4);
CALL insertar_venta('2026-02-19', 24, 4, 16, 4,  26, 3);
CALL insertar_venta('2026-02-20', 25, 5,  1, 4,   2, 5);
CALL insertar_venta('2026-02-23', 26, 1, 46, 5,  54, 4);
CALL insertar_venta('2026-02-24', 27, 2, 18, 6,  24, 5);
CALL insertar_venta('2026-02-25', 28, 3, 66, 3,  71, 2);
CALL insertar_venta('2026-02-26', 29, 4, 36, 7,  47, 6);
CALL insertar_venta('2026-02-27', 30, 5,  6, 3,  12, 5);
CALL insertar_venta('2026-03-02', 31, 1, 71, 6,  79, 4);
CALL insertar_venta('2026-03-03', 32, 2, 16, 5,  27, 4);
CALL insertar_venta('2026-03-04', 33, 3, 46, 4,  55, 3);
CALL insertar_venta('2026-03-05', 34, 4, 61, 4,  66, 5);
CALL insertar_venta('2026-03-06', 35, 5, 36, 5,  48, 4);
CALL insertar_venta('2026-03-09', 36, 1,  1, 3,   5,20);
CALL insertar_venta('2026-03-10', 37, 2, 18,12,  25,10);
CALL insertar_venta('2026-03-11', 38, 3, 66, 4,  72, 3);
CALL insertar_venta('2026-03-12', 39, 4, 46, 6,  56, 5);
CALL insertar_venta('2026-03-13', 40, 5,  6, 5,  13, 4);
CALL insertar_venta('2026-03-16', 41, 1, 71, 5,  80, 6);
CALL insertar_venta('2026-03-17', 42, 2, 36, 6,  49, 5);
CALL insertar_venta('2026-03-18', 43, 3, 16, 6,  28, 5);
CALL insertar_venta('2026-03-19', 44, 4, 61, 5,  67, 6);
CALL insertar_venta('2026-03-20', 45, 5, 46, 8,  57, 6);
CALL insertar_venta('2026-04-01', 46, 1,  1, 7,   3, 4);
CALL insertar_venta('2026-04-02', 47, 2, 18,15,  26,12);
CALL insertar_venta('2026-04-03', 48, 3, 66, 5,  73, 4);
CALL insertar_venta('2026-04-06', 49, 4, 36, 8,  50, 6);
CALL insertar_venta('2026-04-07', 50, 5, 71, 6,  74, 7);
CALL insertar_venta('2026-04-08',  1, 1, 46, 5,  58, 4);
CALL insertar_venta('2026-04-09',  2, 2, 16, 8,  29, 6);
CALL insertar_venta('2026-04-13',  3, 3, 61, 6,  68, 5);
CALL insertar_venta('2026-04-14',  4, 4, 36, 4,  51, 5);
CALL insertar_venta('2026-04-15',  5, 5,  6, 6,  14, 5);
CALL insertar_venta('2026-04-16',  6, 1, 71, 7,  75, 8);
CALL insertar_venta('2026-04-17',  7, 2, 46, 6,  59, 5);
CALL insertar_venta('2026-04-20',  8, 3, 18,18,  27,15);
CALL insertar_venta('2026-04-21',  9, 4, 66, 6,  74, 5);
CALL insertar_venta('2026-04-22', 10, 5, 36, 9,  52, 7);
CALL insertar_venta('2026-04-23', 11, 1, 16,10,  30, 8);
CALL insertar_venta('2026-04-24', 12, 2, 61, 7,  69, 6);
CALL insertar_venta('2026-04-27', 13, 3, 46, 7,  60, 5);
CALL insertar_venta('2026-04-28', 14, 4,  1, 8,   4, 6);
CALL insertar_venta('2026-04-29', 15, 5, 71, 8,  76, 9);
CALL insertar_venta('2026-04-30', 16, 1, 36,10,  53, 8);

-- Limpiar procedimiento auxiliar
DROP PROCEDURE IF EXISTS insertar_venta;

-- Actualizar totales por si hay diferencias de redondeo
UPDATE ventas v
SET total = (
    SELECT SUM(d.subtotal)
    FROM detalle_ventas d
    WHERE d.id_venta = v.id_venta
);

SELECT
    'Datos cargados' AS estado,
    (SELECT COUNT(*) FROM clientes)    AS clientes,
    (SELECT COUNT(*) FROM productos)   AS productos,
    (SELECT COUNT(*) FROM vendedores)  AS vendedores,
    (SELECT COUNT(*) FROM ventas)      AS ventas,
    (SELECT COUNT(*) FROM detalle_ventas) AS detalles,
    (SELECT COUNT(*) FROM inventario_movimientos) AS movimientos_inventario;
