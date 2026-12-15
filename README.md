# 🗄️ Proyecto SQL: Análisis de Base de Datos Chinook

## 📌 1. Descripción del Proyecto
Este proyecto consiste en el análisis de una base de datos relacional real utilizando SQL (SQLite). Se trabajó con **Chinook**, una base de datos que simula una tienda digital de música, la cual contiene información sobre artistas, álbumes, canciones, géneros, clientes, empleados y facturas. El objetivo es practicar desde consultas básicas hasta uniones complejas entre múltiples tablas para extraer insights de negocio.

## 📌 2. Objetivos de Aprendizaje
* Comprender la estructura de una base de datos relacional (tablas, llaves primarias y foráneas).
* Dominar los comandos fundamentales de SQL: `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY` y `HAVING`.
* Aplicar funciones de agregación (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`).
* Realizar uniones de tablas (`JOIN`) de 2 y 3 tablas para responder preguntas de negocio complejas.
* Desarrollar pensamiento analítico para interpretar resultados y sacar conclusiones.

## 📌 3. Tecnologías Utilizadas
* **Motor de Base de Datos:** SQLite 🗃️
* **Cliente Gráfico:** DB Browser for SQLite 🖥️
* **Lenguaje:** SQL 📝
* **Control de Versiones:** Git y GitHub 🐙

## 📌 4. Estructura del Repositorio
```text
proyecto-sql-chinook/
│
├── README.md                  # Documentación del proyecto
├── consultas_chinook.sql      # Archivo con todas las consultas SQL organizadas
└── consulta_generos.png       # Captura de pantalla del resultado del análisis de géneros

## 📌 5. Temas Practicados
* Filtrado de datos con condiciones (`WHERE`).
* Ordenamiento de resultados (`ORDER BY ASC/DESC`).
* Funciones de agregación: conteo, suma, promedio, mínimos y máximos.
* Agrupación de datos (`GROUP BY`) y filtrado de grupos (`HAVING`).
* Unión de tablas (`JOIN`) para cruzar información.
* Creación de alias con `AS` para mejorar la legibilidad.
* Uso de comentarios `--` para documentar el código SQL.

## 📌 6. Ejemplos de Consultas
Aquí algunas de las consultas más representativas del proyecto:

**a) Obtener estadísticas generales de facturación:**
```sql
SELECT 
    COUNT(*) AS Total_Facturas,
    SUM(Total) AS Dinero_Total_Recaudado,
    AVG(Total) AS Promedio_Por_Factura,
    MIN(Total) AS Factura_Mas_Barata,
    MAX(Total) AS Factura_Mas_Cara
FROM Invoice;

## 📌 7. Casos de Negocio Resueltos
* **💰 Ingresos Totales:** La tienda ha facturado un total de **$2,328.60** en 412 facturas, con un promedio de $5.65 por factura.
* **🌍 Mercados Más Rentables:** Estados Unidos lidera con **$523.06**, seguido de Canadá ($303.96) y Francia ($195.10).
* **🎸 Géneros Más Vendidos:** Rock domina con **835 unidades**, seguido de Latin (386) y Metal (264). Los géneros Science Fiction y Rock and Roll empataron como los menos vendidos con solo 6 unidades cada uno.
* **👥 Países con más clientes:** Se filtraron países con más de 5 clientes usando `HAVING`, identificando los mercados más consolidados.

## 📌 8. Habilidades Desarrolladas
* Pensamiento analítico para traducir preguntas de negocio a consultas SQL.
* Manejo de bases de datos relacionales y entendimiento de relaciones entre tablas.
* Documentación y organización de código SQL en un archivo reutilizable.
* Uso de herramientas de control de versiones para el portafolio profesional.

## 📌 9. Próximos Pasos
* Migrar el proyecto a **PostgreSQL** para practicar con un motor de nivel empresarial.
* Conectar la base de datos con **Python** (usando `SQLAlchemy` o `psycopg2`) para automatizar reportes.
* Aprender consultas avanzadas: subconsultas (subqueries), CTEs (`WITH`), funciones de ventana (`WINDOW FUNCTIONS`).

## 📌 10. Autor
**Carlos Bedon**  
Estudiante de Medicina y apasionado por la Ciencia de Datos aplicada a la Salud y Negocios.  
🔗 [Mi perfil de GitHub](https://github.com/carlosbedon2005)

---

## 📸 Captura de Pantalla
![Consulta de géneros](consulta_generos.png)