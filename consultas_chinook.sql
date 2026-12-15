<?xml version="1.0" encoding="UTF-8"?><sqlb_project><db path="Chinook_Sqlite.sqlite" readonly="0" foreign_keys="1" case_sensitive_like="0" temp_store="0" wal_autocheckpoint="1000" synchronous="2"/><attached/><window><main_tabs open="structure browser pragmas query" current="3"/></window><tab_structure><column_width id="0" width="300"/><column_width id="1" width="0"/><column_width id="2" width="100"/><column_width id="3" width="4041"/><column_width id="4" width="0"/><expanded_item id="0" parent="1"/><expanded_item id="1" parent="1"/><expanded_item id="2" parent="1"/><expanded_item id="3" parent="1"/></tab_structure><tab_browse><table title="Album" custom_title="0" dock_id="1" table="4,5:mainAlbum"/><dock_state state="000000ff00000000fd0000000100000002000002480000020bfc0100000001fb000000160064006f0063006b00420072006f00770073006500310100000000000002480000012400ffffff000002480000000000000004000000040000000800000008fc00000000"/><default_encoding codec=""/><browse_table_settings><table schema="main" name="Album" show_row_id="0" encoding="" plot_x_axis="" unlock_view_pk="_rowid_" freeze_columns="0"><sort/><column_widths><column index="1" value="56"/><column index="2" value="300"/><column index="3" value="53"/></column_widths><filter_values/><conditional_formats/><row_id_formats/><display_formats/><hidden_columns/><plot_y_axes/><global_filter/></table></browse_table_settings></tab_browse><tab_sql><sql name="consultas_chinook.sql*">-- ============================================================
-- PROYECTO: Análisis de Base de Datos Chinook (Tienda de Música)
-- Autor: Carlos Bedon
-- Fecha: 15 de Diciembre 2026
-- Descripción: Colección de consultas SQL para explorar ventas,
--              clientes y géneros musicales.
-- ============================================================

-- ============================================================
-- 1. EXPLORACIÓN BÁSICA
-- ============================================================

-- Ver todos los artistas
SELECT * FROM Artist;

-- Contar cuántos artistas hay en total
SELECT COUNT(*) AS Total_Artistas FROM Artist;

-- Filtrar artistas por nombre
SELECT * FROM Artist WHERE Name = 'AC/DC';

-- Ordenar artistas de la Z a la A
SELECT * FROM Artist ORDER BY Name DESC;


-- ============================================================
-- 2. ANÁLISIS DE FACTURACIÓN (Funciones de agregación)
-- ============================================================

-- ¿Cuántas facturas hay, cuánto dinero total, promedio, mínimo y máximo?
SELECT 
    COUNT(*) AS Total_Facturas,
    SUM(Total) AS Dinero_Total_Recaudado,
    AVG(Total) AS Promedio_Por_Factura,
    MIN(Total) AS Factura_Mas_Barata,
    MAX(Total) AS Factura_Mas_Cara
FROM Invoice;


-- ============================================================
-- 3. ANÁLISIS POR PAÍS (JOIN + GROUP BY + ORDER BY)
-- ============================================================

-- ¿Qué país genera más ingresos?
SELECT 
    Customer.Country, 
    SUM(Invoice.Total) AS Dinero_Recaudado
FROM Invoice
JOIN Customer ON Invoice.CustomerId = Customer.CustomerId
GROUP BY Customer.Country
ORDER BY Dinero_Recaudado DESC;

-- Países con más de 5 clientes (HAVING)
SELECT 
    Customer.Country, 
    COUNT(*) AS Cantidad_Clientes
FROM Customer
GROUP BY Customer.Country
HAVING COUNT(*) &gt; 5;


-- ============================================================
-- 4. ANÁLISIS DE GÉNEROS MUSICALES (3 JOINs)
-- ============================================================

-- ¿Qué género musical es el más vendido?
SELECT 
    Genre.Name AS Genero, 
    SUM(InvoiceLine.Quantity) AS Total_Vendido
FROM InvoiceLine
JOIN Track ON InvoiceLine.TrackId = Track.TrackId
JOIN Genre ON Track.GenreId = Genre.GenreId
GROUP BY Genre.Name
ORDER BY Total_Vendido DESC;</sql><current_tab id="0"/></tab_sql></sqlb_project>
