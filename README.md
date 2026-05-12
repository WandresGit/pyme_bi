# Sistema de Análisis y Visualización de Datos para PYME - Apartadó, Antioquia

**Proyecto de Grado - Ingeniería de Sistemas**  
**Universidad Nacional Abierta y a Distancia - UNAD**  
**Curso:** 202016907 - Proyecto de grado | **Grupo:** 114

**Autores:**  
- Willy Andrés Navarro Sánchez  
- Daniel Pérez Arango  

**Tutor:** Daniel Andrés Guzmán Arevalo  
**Periodo:** 2026-1

---

## Descripción del proyecto

Sistema de Business Intelligence orientado a mejorar la toma de decisiones en una PYME del municipio de Apartadó, Antioquia. Integra una base de datos relacional en MySQL, un proceso ETL implementado en Python y dashboards interactivos en Power BI.

**Nivel de madurez tecnológica:** TRL5 — Tecnología validada en entorno relevante.

---

## Estructura del repositorio

```
pyme_bi/
├── database/
│   ├── create_db.sql          # Creación de tablas e índices
│   └── seed_data.sql          # Datos simulados de prueba (6 meses)
├── etl/
│   ├── etl_proceso.py         # Script principal ETL
│   ├── ventas_pyme.xlsx        # Archivo de datos de ejemplo
│   └── requirements.txt       # Dependencias Python
├── powerbi/
│   └── instrucciones_conexion.md  # Guía para conectar Power BI a MySQL
├── docs/
│   └── guia_instalacion.md    # Guía completa de instalación y uso
└── README.md
```

---

## Requisitos previos

| Herramienta | Versión | Descarga |
|---|---|---|
| MySQL | 8.0+ | https://dev.mysql.com/downloads/ |
| Python | 3.11+ | https://www.python.org/downloads/ |
| Power BI Desktop | Última | https://powerbi.microsoft.com/desktop/ |
| MySQL ODBC Connector | 8.0+ | https://dev.mysql.com/downloads/connector/odbc/ |

---

## Instalación rápida

### 1. Clonar el repositorio
```bash
git clone https://github.com/WandresGit/sistema-bi-pyme
cd pyme_bi
```

### 2. Crear la base de datos
```bash
mysql -u root -p < database/create_db.sql
mysql -u root -p pyme_bi < database/seed_data.sql
```

### 3. Instalar dependencias Python
```bash
pip install -r etl/requirements.txt
```

### 4. Configurar credenciales
Editar las líneas 10-14 de `etl/etl_proceso.py` con tus credenciales MySQL:
```python
DB_HOST = "localhost"
DB_USER = "root"
DB_PASSWORD = ""
DB_NAME = "pyme_bi"
```

### 5. Ejecutar el proceso ETL
```bash
python etl/etl_proceso.py
```

### 6. Abrir Power BI
Seguir las instrucciones en `powerbi/instrucciones_conexion.md`

---

## Tecnologías utilizadas

- **Base de datos:** MySQL 8.0
- **ETL:** Python 3.11 + Pandas + mysql-connector-python
- **Visualización:** Power BI Desktop
- **Control de versiones:** Git / GitHub
- **Metodología:** Híbrida (Cascada + Scrum)

---

## Resultados de pruebas (TRL5)

| Prueba | Componente | Resultado |
|---|---|---|
| CP01 | Base de datos | ✅ Aprobado |
| CP02 | ETL – limpieza de nulos | ✅ Aprobado |
| CP03 | ETL – manejo de errores | ✅ Aprobado |
| CP04 | Power BI – actualización | ✅ Aprobado |
| CP05 | Power BI – filtros | ✅ Aprobado |
| CP06 | Power BI – alertas stock | ✅ Aprobado |
| CP07 | Integración completa | ✅ Aprobado |

---

## Licencia

Proyecto académico - UNAD 2026. Todos los derechos reservados a los autores.
