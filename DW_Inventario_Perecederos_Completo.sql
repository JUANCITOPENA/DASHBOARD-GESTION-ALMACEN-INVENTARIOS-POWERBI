/* ============================================================================
   PAQUETE INTEGRAL: SQL SERVER (MODELO ESTRELLA) + DAX + HTML CONTENT KPI
   PROYECTO: Control de Inventario, Rotación, Clasificación ABC y Perecederos (FEFO)
   MONEDA: Pesos Dominicanos (RD$)
   AUTOR: JPV Analytics / Generado para Power BI Desktop
   ============================================================================ */

/* ############################################################################
   PARTE 1: SCRIPT T-SQL COMPLETO (EJECUTAR EN SQL SERVER MANAGEMENT STUDIO)
   Crea la base de datos DW_Inventario_Perecederos, Dimensiones, Hechos y Vista.
   ############################################################################ */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'DW_Inventario_Perecederos')
BEGIN
    ALTER DATABASE DW_Inventario_Perecederos SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DW_Inventario_Perecederos;
END
GO

CREATE DATABASE DW_Inventario_Perecederos;
GO

USE DW_Inventario_Perecederos;
GO

-- ============================================================================
-- 1.1 TABLAS DE DIMENSIONES
-- ============================================================================

CREATE TABLE dbo.Dim_Tiempo (
    FechaKey INT PRIMARY KEY,                -- Formato YYYYMMDD
    Fecha DATE NOT NULL,
    Anio INT NOT NULL,
    Trimestre VARCHAR(10) NOT NULL,
    MesNumero INT NOT NULL,
    MesNombre VARCHAR(20) NOT NULL,
    MesCorto VARCHAR(10) NOT NULL,
    DiaSemana VARCHAR(15) NOT NULL,
    EsFinDeSemana BIT NOT NULL
);
GO

CREATE TABLE dbo.Dim_Sucursales (
    SucursalKey INT IDENTITY(1,1) PRIMARY KEY,
    CodigoSucursal VARCHAR(15) NOT NULL,
    NombreSucursal VARCHAR(100) NOT NULL,
    Provincia VARCHAR(60) NOT NULL,
    Zona VARCHAR(40) NOT NULL,
    TipoAlmacen VARCHAR(40) NOT NULL
);
GO

CREATE TABLE dbo.Dim_Productos (
    ProductoKey INT IDENTITY(1,1) PRIMARY KEY,
    SKU VARCHAR(20) NOT NULL,
    NombreProducto VARCHAR(120) NOT NULL,
    Categoria VARCHAR(50) NOT NULL,
    Subcategoria VARCHAR(50) NOT NULL,
    EsPerecedero BIT NOT NULL,               -- 1 = Perecedero, 0 = No Perecedero
    VidaUtilDias INT NOT NULL,
    ClasificacionABC CHAR(1) NOT NULL,       -- A, B, C
    CostoUnitario_RD DECIMAL(12,2) NOT NULL,
    PrecioVenta_RD DECIMAL(12,2) NOT NULL,
    PuntoReorden INT NOT NULL,
    StockMaximo INT NOT NULL
);
GO

CREATE TABLE dbo.Dim_Lotes (
    LoteKey INT IDENTITY(1,1) PRIMARY KEY,
    NumeroLote VARCHAR(25) NOT NULL,
    ProductoKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Productos(ProductoKey),
    FechaIngreso DATE NOT NULL,
    FechaVencimiento DATE NOT NULL
);
GO

-- ============================================================================
-- 1.2 TABLAS DE HECHOS (FACT TABLES)
-- ============================================================================

CREATE TABLE dbo.Fact_Inventario_Stock (
    InventarioID BIGINT IDENTITY(1,1) PRIMARY KEY,
    FechaKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Tiempo(FechaKey),
    SucursalKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Sucursales(SucursalKey),
    ProductoKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Productos(ProductoKey),
    LoteKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Lotes(LoteKey),
    StockActual INT NOT NULL,
    StockEnTransito INT NOT NULL,
    ConsumoPromedioDiario DECIMAL(10,2) NOT NULL,
    ValorCostoTotal_RD DECIMAL(14,2) NOT NULL,
    ValorVentaPotencial_RD DECIMAL(14,2) NOT NULL
);
GO

CREATE TABLE dbo.Fact_Movimientos_Merma (
    MovimientoID BIGINT IDENTITY(1,1) PRIMARY KEY,
    FechaKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Tiempo(FechaKey),
    SucursalKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Sucursales(SucursalKey),
    ProductoKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Productos(ProductoKey),
    LoteKey INT NOT NULL FOREIGN KEY REFERENCES dbo.Dim_Lotes(LoteKey),
    TipoMovimiento VARCHAR(25) NOT NULL,     -- 'Venta', 'Merma Vencimiento', 'Merma Daño', 'Ajuste'
    Unidades INT NOT NULL,
    MontoCosto_RD DECIMAL(14,2) NOT NULL,
    MontoVenta_RD DECIMAL(14,2) NOT NULL
);
GO

-- ============================================================================
-- 1.3 POBLADO DE DIMENSIONES CON DATOS REALISTAS EN RD$
-- ============================================================================

SET LANGUAGE Spanish;
DECLARE @FechaInicio DATE = '2025-01-01';
DECLARE @FechaFin DATE = '2026-12-31';

WHILE @FechaInicio <= @FechaFin
BEGIN
    INSERT INTO dbo.Dim_Tiempo (
        FechaKey, Fecha, Anio, Trimestre, MesNumero, MesNombre, MesCorto, DiaSemana, EsFinDeSemana
    )
    VALUES (
        CAST(CONVERT(VARCHAR(8), @FechaInicio, 112) AS INT),
        @FechaInicio,
        YEAR(@FechaInicio),
        'T' + CAST(DATEPART(QUARTER, @FechaInicio) AS VARCHAR(1)),
        MONTH(@FechaInicio),
        UPPER(LEFT(DATENAME(MONTH, @FechaInicio), 1)) + LOWER(SUBSTRING(DATENAME(MONTH, @FechaInicio), 2, 20)),
        UPPER(LEFT(DATENAME(MONTH, @FechaInicio), 3)),
        DATENAME(WEEKDAY, @FechaInicio),
        CASE WHEN DATEPART(WEEKDAY, @FechaInicio) IN (1, 7) THEN 1 ELSE 0 END
    );
    SET @FechaInicio = DATEADD(DAY, 1, @FechaInicio);
END
GO

INSERT INTO dbo.Dim_Sucursales (CodigoSucursal, NombreSucursal, Provincia, Zona, TipoAlmacen)
VALUES
('SUC-SD01', 'CD Principal Santo Domingo Oeste', 'Santo Domingo', 'Metro', 'Centro Distribución'),
('SUC-SD02', 'Tienda Naco - Distrito Nacional', 'Distrito Nacional', 'Metro', 'Tienda Refrigerada'),
('SUC-SD03', 'Sucursal Megacentro - Zona Oriental', 'Santo Domingo', 'Metro', 'Tienda Refrigerada'),
('SUC-ST01', 'CD Cibao Central - Santiago', 'Santiago', 'Norte', 'Centro Distribución'),
('SUC-PC01', 'Hub Logístico Punta Cana - Bávaro', 'La Altagracia', 'Este', 'Almacén Frío'),
('SUC-LV01', 'Sucursal La Vega Centro', 'La Vega', 'Norte', 'Tienda Mixta');
GO

INSERT INTO dbo.Dim_Productos (
    SKU, NombreProducto, Categoria, Subcategoria, EsPerecedero, VidaUtilDias,
    ClasificacionABC, CostoUnitario_RD, PrecioVenta_RD, PuntoReorden, StockMaximo
)
VALUES
('SKU-1024', 'Leche Entera UHT 1L', 'Lácteos', 'Leches', 1, 45, 'A', 68.00, 92.00, 1200, 4500),
('SKU-1088', 'Yogurt Natural 500g', 'Lácteos', 'Yogures', 1, 25, 'B', 95.00, 135.00, 800, 2500),
('SKU-1102', 'Queso Cheddar Rebanado 400g', 'Lácteos', 'Quesos', 1, 40, 'B', 210.00, 295.00, 600, 2000),
('SKU-1115', 'Queso Blanco del País 1kg', 'Lácteos', 'Quesos Frescos', 1, 18, 'A', 320.00, 440.00, 500, 1600),
('SKU-2011', 'Pechuga de Pollo Fresca 1kg', 'Carnes y Aves', 'Pollo', 1, 10, 'A', 245.00, 325.00, 900, 2800),
('SKU-2045', 'Carne Molida Res Premium 1kg', 'Carnes y Aves', 'Res', 1, 8, 'A', 340.00, 455.00, 700, 2200),
('SKU-2090', 'Salmón Fresco Filete 500g', 'Carnes y Aves', 'Pescados', 1, 12, 'B', 580.00, 790.00, 300, 1000),
('SKU-4012', 'Tomate Barceló 1kg', 'Fruver', 'Vegetales', 1, 12, 'B', 55.00, 85.00, 800, 2400),
('SKU-4033', 'Aguacate Criollo Seleccionado (Und)', 'Fruver', 'Frutas', 1, 9, 'A', 42.00, 70.00, 1000, 3200),
('SKU-4050', 'Plátano Verde Barahonero (Und)', 'Fruver', 'Víveres', 1, 14, 'A', 18.00, 28.00, 2500, 8000),
('SKU-5010', 'Pan de Molde Blanco 500g', 'Panadería', 'Panes', 1, 15, 'B', 80.00, 115.00, 650, 2000),
('SKU-6015', 'Papas Prefritas Congeladas 2.5kg', 'Congelados', 'Guarniciones', 1, 180, 'B', 290.00, 410.00, 400, 1500),
('SKU-2051', 'Arroz Premium Selecto 10lb', 'Secos', 'Granos', 0, 365, 'A', 340.00, 435.00, 1500, 5000),
('SKU-2010', 'Aceite Vegetal 128oz', 'Secos', 'Aceites', 0, 365, 'A', 590.00, 760.00, 900, 3000),
('SKU-3040', 'Café Molido Santo Domingo 1lb', 'Secos', 'Cafés', 0, 270, 'B', 260.00, 355.00, 600, 2000),
('SKU-7012', 'Jugo de Naranja 100% 1.89L', 'Bebidas', 'Jugos', 1, 35, 'B', 145.00, 205.00, 750, 2500),
('SKU-7080', 'Agua Purificada Botella 20oz (Paq 24)', 'Bebidas', 'Aguas', 0, 365, 'C', 185.00, 260.00, 1000, 3500),
('SKU-8015', 'Pasta de Tomate 400g', 'Secos', 'Enlatados', 0, 365, 'C', 62.00, 90.00, 500, 1800);
GO

DECLARE @FechaCorte DATE = '2026-12-28';

INSERT INTO dbo.Dim_Lotes (NumeroLote, ProductoKey, FechaIngreso, FechaVencimiento)
SELECT 
    'L-' + CAST(2400 + (p.ProductoKey * 10) + v.Num AS VARCHAR(10)) + CHAR(64 + v.Num),
    p.ProductoKey,
    DATEADD(DAY, -15, @FechaCorte),
    CASE 
        WHEN p.EsPerecedero = 0 THEN DATEADD(DAY, 240 + (v.Num * 30), @FechaCorte)
        WHEN v.Num = 1 THEN DATEADD(DAY, 2 + (p.ProductoKey % 5), @FechaCorte)   -- Crítico (2 a 6 días)
        WHEN v.Num = 2 THEN DATEADD(DAY, 9 + (p.ProductoKey % 6), @FechaCorte)   -- Próximo (9 a 14 días)
        ELSE DATEADD(DAY, 22 + (p.ProductoKey % 25), @FechaCorte)                -- Fresco (> 22 días)
    END
FROM dbo.Dim_Productos p
CROSS JOIN (VALUES (1), (2), (3)) AS v(Num);
GO

-- ============================================================================
-- 1.4 POBLADO DE TABLAS DE HECHOS (STOCK ACTUAL + HISTÓRICO VENTAS Y MERMAS)
-- ============================================================================

INSERT INTO dbo.Fact_Inventario_Stock (
    FechaKey, SucursalKey, ProductoKey, LoteKey, StockActual, StockEnTransito,
    ConsumoPromedioDiario, ValorCostoTotal_RD, ValorVentaPotencial_RD
)
SELECT 
    20261228 AS FechaKey,
    s.SucursalKey,
    p.ProductoKey,
    l.LoteKey,
    ABS(CHECKSUM(NEWID())) % (p.StockMaximo / 2) + 80 AS StockActual,
    CASE WHEN (ABS(CHECKSUM(NEWID())) % 4) = 0 THEN 250 ELSE 0 END AS StockEnTransito,
    CAST((ABS(CHECKSUM(NEWID())) % 45) + 12 AS DECIMAL(10,2)) AS ConsumoPromedioDiario,
    0, 0
FROM dbo.Dim_Sucursales s
CROSS JOIN dbo.Dim_Productos p
INNER JOIN dbo.Dim_Lotes l ON l.ProductoKey = p.ProductoKey
WHERE (s.SucursalKey + l.LoteKey) % 2 = 0;

UPDATE f
SET 
    f.ValorCostoTotal_RD = f.StockActual * p.CostoUnitario_RD,
    f.ValorVentaPotencial_RD = f.StockActual * p.PrecioVenta_RD
FROM dbo.Fact_Inventario_Stock f
INNER JOIN dbo.Dim_Productos p ON f.ProductoKey = p.ProductoKey;
GO

DECLARE @Mes INT = 1;
WHILE @Mes <= 12
BEGIN
    DECLARE @FechaMovKey INT = 20260000 + (@Mes * 100) + 15;

    INSERT INTO dbo.Fact_Movimientos_Merma (
        FechaKey, SucursalKey, ProductoKey, LoteKey, TipoMovimiento, Unidades, MontoCosto_RD, MontoVenta_RD
    )
    SELECT 
        @FechaMovKey,
        s.SucursalKey,
        p.ProductoKey,
        MIN(l.LoteKey),
        'Venta',
        CAST((p.PuntoReorden * (CASE p.ClasificacionABC WHEN 'A' THEN 1.35 WHEN 'B' THEN 0.85 ELSE 0.45 END)) AS INT),
        CAST((p.PuntoReorden * (CASE p.ClasificacionABC WHEN 'A' THEN 1.35 WHEN 'B' THEN 0.85 ELSE 0.45 END)) AS INT) * p.CostoUnitario_RD,
        CAST((p.PuntoReorden * (CASE p.ClasificacionABC WHEN 'A' THEN 1.35 WHEN 'B' THEN 0.85 ELSE 0.45 END)) AS INT) * p.PrecioVenta_RD
    FROM dbo.Dim_Sucursales s
    CROSS JOIN dbo.Dim_Productos p
    INNER JOIN dbo.Dim_Lotes l ON l.ProductoKey = p.ProductoKey
    GROUP BY s.SucursalKey, p.ProductoKey, p.PuntoReorden, p.ClasificacionABC, p.CostoUnitario_RD, p.PrecioVenta_RD;

    INSERT INTO dbo.Fact_Movimientos_Merma (
        FechaKey, SucursalKey, ProductoKey, LoteKey, TipoMovimiento, Unidades, MontoCosto_RD, MontoVenta_RD
    )
    SELECT 
        @FechaMovKey,
        s.SucursalKey,
        p.ProductoKey,
        MIN(l.LoteKey),
        CASE WHEN (p.ProductoKey % 2) = 0 THEN 'Merma Vencimiento' ELSE 'Merma Daño' END,
        CAST((28 - @Mes) * 1.5 AS INT),
        CAST((28 - @Mes) * 1.5 AS INT) * p.CostoUnitario_RD,
        0.00
    FROM dbo.Dim_Sucursales s
    CROSS JOIN dbo.Dim_Productos p
    INNER JOIN dbo.Dim_Lotes l ON l.ProductoKey = p.ProductoKey
    WHERE p.EsPerecedero = 1
    GROUP BY s.SucursalKey, p.ProductoKey, p.CostoUnitario_RD;

    SET @Mes = @Mes + 1;
END
GO

-- ============================================================================
-- 1.5 VISTA CONSOLIDADA LISTA PARA POWER BI
-- ============================================================================

CREATE OR ALTER VIEW dbo.vw_PowerBI_Inventario_360 AS
SELECT 
    f.InventarioID,
    t.Fecha AS FechaCorte,
    s.CodigoSucursal,
    s.NombreSucursal,
    s.Provincia,
    s.Zona,
    p.SKU,
    p.NombreProducto,
    p.Categoria,
    p.Subcategoria,
    CASE WHEN p.EsPerecedero = 1 THEN 'Perecedero' ELSE 'No Perecedero' END AS TipoProducto,
    p.ClasificacionABC,
    l.NumeroLote,
    l.FechaVencimiento,
    DATEDIFF(DAY, t.Fecha, l.FechaVencimiento) AS DiasParaVencer,
    f.StockActual,
    p.PuntoReorden,
    p.StockMaximo,
    f.ConsumoPromedioDiario,
    CAST(f.StockActual / NULLIF(f.ConsumoPromedioDiario, 0) AS DECIMAL(10,1)) AS DiasInventario_DOH,
    f.ValorCostoTotal_RD,
    f.ValorVentaPotencial_RD,
    CASE 
        WHEN f.StockActual = 0 THEN 'Agotado'
        WHEN f.StockActual <= (p.PuntoReorden * 0.5) THEN 'Crítico'
        WHEN f.StockActual <= p.PuntoReorden THEN 'Bajo Stock'
        WHEN f.StockActual > p.StockMaximo THEN 'Sobrestock'
        ELSE 'Óptimo'
    END AS EstatusStock,
    CASE 
        WHEN p.EsPerecedero = 0 THEN 'No Aplica'
        WHEN DATEDIFF(DAY, t.Fecha, l.FechaVencimiento) <= 3 THEN '🔴 Vence en <= 3 días - Liquidar'
        WHEN DATEDIFF(DAY, t.Fecha, l.FechaVencimiento) <= 7 THEN '🟠 Vence en 4-7 días - Promoción'
        WHEN DATEDIFF(DAY, t.Fecha, l.FechaVencimiento) <= 15 THEN '🟡 Vence en 8-15 días - Monitorear'
        ELSE '🟢 Fresco (> 15 días)'
    END AS AlertaFEFO
FROM dbo.Fact_Inventario_Stock f
INNER JOIN dbo.Dim_Tiempo t ON f.FechaKey = t.FechaKey
INNER JOIN dbo.Dim_Sucursales s ON f.SucursalKey = s.SucursalKey
INNER JOIN dbo.Dim_Productos p ON f.ProductoKey = p.ProductoKey
INNER JOIN dbo.Dim_Lotes l ON f.LoteKey = l.LoteKey;
GO


/* ############################################################################
   PARTE 2: MEDIDAS DAX DE EJEMPLO PARA POWER BI DESKTOP
   Copiar y pegar en una tabla de medidas (ej. _Medidas_Inventario) en Power BI.
   ############################################################################ */

/*
// ----------------------------------------------------------------------------
// 2.1 MÉTRICAS BASE DE INVENTARIO, ROTACIÓN, ABC Y PERECEDEROS
// ----------------------------------------------------------------------------

Ej_Valor_Inventario_RD = 
SUM(Fact_Inventario_Stock[ValorCostoTotal_RD])

Ej_Unidades_Stock = 
SUM(Fact_Inventario_Stock[StockActual])

Ej_SKUs_Criticos_Agotados = 
CALCULATE(
    DISTINCTCOUNT(Fact_Inventario_Stock[ProductoKey]),
    FILTER(
        Fact_Inventario_Stock,
        Fact_Inventario_Stock[StockActual] <= RELATED(Dim_Productos[PuntoReorden])
    )
)

Ej_Costo_Ventas_Anual_RD = 
CALCULATE(
    SUM(Fact_Movimientos_Merma[MontoCosto_RD]),
    Fact_Movimientos_Merma[TipoMovimiento] = "Venta"
)

Ej_Margen_Bruto_Anual_RD = 
CALCULATE(
    SUM(Fact_Movimientos_Merma[MontoVenta_RD]) - SUM(Fact_Movimientos_Merma[MontoCosto_RD]),
    Fact_Movimientos_Merma[TipoMovimiento] = "Venta"
)

Ej_Rotacion_Anual = 
DIVIDE([Ej_Costo_Ventas_Anual_RD], [Ej_Valor_Inventario_RD], 0)

Ej_Dias_Inventario_DOH = 
DIVIDE(365, [Ej_Rotacion_Anual], 0)

Ej_Indice_GMROI = 
DIVIDE([Ej_Margen_Bruto_Anual_RD], [Ej_Valor_Inventario_RD], 0)

Ej_SKUs_Clase_A = 
CALCULATE(
    DISTINCTCOUNT(Dim_Productos[ProductoKey]),
    Dim_Productos[ClasificacionABC] = "A"
)

Ej_Inventario_Lento_RD = 
CALCULATE(
    [Ej_Valor_Inventario_RD],
    FILTER(
        Fact_Inventario_Stock,
        DIVIDE(Fact_Inventario_Stock[StockActual], Fact_Inventario_Stock[ConsumoPromedioDiario], 0) > 90
    )
)

Ej_Dias_Para_Vencer = 
DATEDIFF(
    SELECTEDVALUE(Dim_Tiempo[Fecha]),
    SELECTEDVALUE(Dim_Lotes[FechaVencimiento]),
    DAY
)

Ej_Riesgo_Vencimiento_7d_RD = 
CALCULATE(
    [Ej_Valor_Inventario_RD],
    FILTER(
        Fact_Inventario_Stock,
        DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) >= 0 &&
        DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) <= 7 &&
        RELATED(Dim_Productos[EsPerecedero]) = TRUE()
    )
)

Ej_Riesgo_Vencimiento_15d_RD = 
CALCULATE(
    [Ej_Valor_Inventario_RD],
    FILTER(
        Fact_Inventario_Stock,
        DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) >= 0 &&
        DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) <= 15 &&
        RELATED(Dim_Productos[EsPerecedero]) = TRUE()
    )
)

Ej_Merma_Total_RD = 
CALCULATE(
    SUM(Fact_Movimientos_Merma[MontoCosto_RD]),
    Fact_Movimientos_Merma[TipoMovimiento] IN {"Merma Vencimiento", "Merma Daño"}
)

Ej_Pct_Merma_vs_Ventas = 
DIVIDE([Ej_Merma_Total_RD], [Ej_Costo_Ventas_Anual_RD], 0)


// ----------------------------------------------------------------------------
// 2.2 FORMATOS CONDICIONALES PARA TABLAS NATIVAS DE POWER BI
// ----------------------------------------------------------------------------

Ej_Estatus_Stock_Etiqueta = 
VAR _Stock = [Ej_Unidades_Stock]
VAR _Reorden = SUM(Dim_Productos[PuntoReorden])
RETURN
SWITCH(
    TRUE(),
    _Stock = 0, "🔴 Agotado",
    _Stock <= (_Reorden * 0.5), "🔴 Crítico",
    _Stock <= _Reorden, "🟡 Bajo Stock",
    "🟢 Óptimo"
)

Ej_Alerta_FEFO_Etiqueta = 
VAR _Dias = [Ej_Dias_Para_Vencer]
VAR _EsPer = SELECTEDVALUE(Dim_Productos[EsPerecedero])
RETURN
IF(
    _EsPer = FALSE(),
    "⚪ No Perecedero",
    SWITCH(
        TRUE(),
        _Dias <= 3, "🔴 Vence en " & _Dias & " días - Liquidar",
        _Dias <= 7, "🟠 Vence en " & _Dias & " días - Promoción",
        _Dias <= 15, "🟡 Vence en " & _Dias & " días - Monitorear",
        "🟢 Fresco (>15 días)"
    )
)

Ej_Alerta_FEFO_Color_Fondo = 
VAR _Dias = [Ej_Dias_Para_Vencer]
RETURN
SWITCH(
    TRUE(),
    _Dias <= 3, "#FCE8E6",
    _Dias <= 7, "#FEF3C7",
    _Dias <= 15, "#FEF9C3",
    "#E6F4EA"
)
*/


/* ############################################################################
   PARTE 3: TARJETAS KPI HTML CONTENT + CSS + FORMATO CONDICIONAL (DAX)
   Usar con el visual "HTML Content" de AppSource. Desactivar Fondo y Título.
   ############################################################################ */

/*
// ----------------------------------------------------------------------------
// TARJETA KPI 1: VALOR DE INVENTARIO (RD$)
// ----------------------------------------------------------------------------
HTML_KPI_Valor_Inventario = 
VAR _Valor = [Ej_Valor_Inventario_RD]
VAR _VarPct = 0.042 -- Reemplazar por cálculo vs mes anterior si se dispone de histórico diario
VAR _TextoValor = 
    IF(_Valor >= 1000000, 
        "RD$ " & FORMAT(_Valor / 1000000, "#,##0.0") & "M",
        "RD$ " & FORMAT(_Valor / 1000, "#,##0") & "K"
    )
VAR _EsPositivo = _VarPct >= 0
VAR _Bg = IF(_EsPositivo, "#E6F4EA", "#FCE8E6")
VAR _Txt = IF(_EsPositivo, "#137333", "#C5221F")
VAR _Flecha = IF(_EsPositivo, "▲", "▼")
RETURN
"<div style='font-family: Segoe UI, sans-serif; background: #FFFFFF; border-radius: 10px; border: 1px solid #E5E7EB; border-top: 5px solid #1E88E5; padding: 14px 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); height: 118px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between;'>
    <div style='font-size: 13px; font-weight: 600; color: #4B5563;'>💰 Valor Inventario</div>
    <div style='font-size: 26px; font-weight: 700; color: #111827;'>" & _TextoValor & "</div>
    <div>
        <span style='background-color: " & _Bg & "; color: " & _Txt & "; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 6px;'>
            " & FORMAT(_VarPct, "+0.0%;-0.0%;0.0%") & " vs. mes ant. " & _Flecha & "
        </span>
    </div>
</div>"


// ----------------------------------------------------------------------------
// TARJETA KPI 2: ROTACIÓN ANUAL (x)
// ----------------------------------------------------------------------------
HTML_KPI_Rotacion_Anual = 
VAR _Rot = [Ej_Rotacion_Anual]
VAR _Meta = 6.3
VAR _Dif = _Rot - _Meta
VAR _Ok = _Dif >= 0
VAR _Borde = IF(_Ok, "#00ACC1", "#F59E0B")
VAR _Bg = IF(_Ok, "#E0F7FA", "#FEF3C7")
VAR _Txt = IF(_Ok, "#006064", "#B45309")
VAR _Flecha = IF(_Ok, "▲", "▼")
RETURN
"<div style='font-family: Segoe UI, sans-serif; background: #FFFFFF; border-radius: 10px; border: 1px solid #E5E7EB; border-top: 5px solid " & _Borde & "; padding: 14px 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); height: 118px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between;'>
    <div style='font-size: 13px; font-weight: 600; color: #4B5563;'>🔄 Rotación Anual</div>
    <div style='font-size: 26px; font-weight: 700; color: #111827;'>" & FORMAT(_Rot, "0.0") & "x</div>
    <div>
        <span style='background-color: " & _Bg & "; color: " & _Txt & "; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 6px;'>
            " & FORMAT(_Dif, "+0.0x;-0.0x;0.0x") & " vs. meta " & _Flecha & "
        </span>
    </div>
</div>"


// ----------------------------------------------------------------------------
// TARJETA KPI 3: DÍAS DE INVENTARIO (DOH)
// ----------------------------------------------------------------------------
HTML_KPI_Dias_Inventario_DOH = 
VAR _DOH = [Ej_Dias_Inventario_DOH]
VAR _MetaDOH = 57
VAR _Dif = _DOH - _MetaDOH
VAR _Mejora = _Dif <= 0
VAR _Borde = IF(_Mejora, "#2E7D32", "#F59E0B")
VAR _Bg = IF(_Mejora, "#E6F4EA", "#FEF3C7")
VAR _Txt = IF(_Mejora, "#137333", "#B45309")
VAR _Flecha = IF(_Mejora, "▼", "▲")
RETURN
"<div style='font-family: Segoe UI, sans-serif; background: #FFFFFF; border-radius: 10px; border: 1px solid #E5E7EB; border-top: 5px solid " & _Borde & "; padding: 14px 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); height: 118px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between;'>
    <div style='font-size: 13px; font-weight: 600; color: #4B5563;'>📅 Días Inventario (DOH)</div>
    <div style='font-size: 26px; font-weight: 700; color: #111827;'>" & FORMAT(_DOH, "0") & " días</div>
    <div>
        <span style='background-color: " & _Bg & "; color: " & _Txt & "; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 6px;'>
            " & FORMAT(_Dif, "+0;-0;0") & " días vs. meta " & _Flecha & "
        </span>
    </div>
</div>"


// ----------------------------------------------------------------------------
// TARJETA KPI 4: STOCK CRÍTICO / AGOTADO (SKUs)
// ----------------------------------------------------------------------------
HTML_KPI_Stock_Critico = 
VAR _Criticos = [Ej_SKUs_Criticos_Agotados]
VAR _Alerta = _Criticos > 0
VAR _Borde = IF(_Alerta, "#F59E0B", "#2E7D32")
VAR _Bg = IF(_Alerta, "#FEF3C7", "#E6F4EA")
VAR _Txt = IF(_Alerta, "#B45309", "#137333")
RETURN
"<div style='font-family: Segoe UI, sans-serif; background: #FFFFFF; border-radius: 10px; border: 1px solid #E5E7EB; border-top: 5px solid " & _Borde & "; padding: 14px 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); height: 118px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between;'>
    <div style='font-size: 13px; font-weight: 600; color: #4B5563;'>⚠️ Stock Crítico / Agotado</div>
    <div style='font-size: 26px; font-weight: 700; color: #111827;'>" & FORMAT(_Criticos, "#,##0") & " SKUs</div>
    <div>
        <span style='background-color: " & _Bg & "; color: " & _Txt & "; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 6px;'>
            " & IF(_Alerta, "Requiere reposición ▲", "Niveles óptimos ✔") & "
        </span>
    </div>
</div>"


// ----------------------------------------------------------------------------
// TARJETA KPI 5: RIESGO DE VENCIMIENTO (< 7 DÍAS) EN RD$
// ----------------------------------------------------------------------------
HTML_KPI_Riesgo_Vencimiento_7d = 
VAR _Riesgo = [Ej_Riesgo_Vencimiento_7d_RD]
VAR _TextoValor = 
    IF(_Riesgo >= 1000000, 
        "RD$ " & FORMAT(_Riesgo / 1000000, "#,##0.00") & "M",
        "RD$ " & FORMAT(_Riesgo / 1000, "#,##0") & "K"
    )
VAR _TieneRiesgo = _Riesgo > 0
VAR _Borde = IF(_TieneRiesgo, "#E53935", "#2E7D32")
VAR _Bg = IF(_TieneRiesgo, "#FCE8E6", "#E6F4EA")
VAR _Txt = IF(_TieneRiesgo, "#C5221F", "#137333")
RETURN
"<div style='font-family: Segoe UI, sans-serif; background: #FFFFFF; border-radius: 10px; border: 1px solid #E5E7EB; border-top: 5px solid " & _Borde & "; padding: 14px 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); height: 118px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between;'>
    <div style='font-size: 13px; font-weight: 600; color: #4B5563;'>⏳ Riesgo Vencimiento (&lt;7d)</div>
    <div style='font-size: 26px; font-weight: 700; color: #111827;'>" & _TextoValor & "</div>
    <div>
        <span style='background-color: " & _Bg & "; color: " & _Txt & "; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 6px;'>
            " & IF(_TieneRiesgo, "Prioridad FEFO ▲", "Sin lotes críticos ✔") & "
        </span>
    </div>
</div>"


// ----------------------------------------------------------------------------
// TARJETA KPI 6: MERMA DEL PERÍODO (RD$)
// ----------------------------------------------------------------------------
HTML_KPI_Merma_RD = 
VAR _Merma = [Ej_Merma_Total_RD]
VAR _TextoValor = 
    IF(_Merma >= 1000000, 
        "RD$ " & FORMAT(_Merma / 1000000, "#,##0.00") & "M",
        "RD$ " & FORMAT(_Merma / 1000, "#,##0") & "K"
    )
RETURN
"<div style='font-family: Segoe UI, sans-serif; background: #FFFFFF; border-radius: 10px; border: 1px solid #E5E7EB; border-top: 5px solid #6D4C41; padding: 14px 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.05); height: 118px; box-sizing: border-box; display: flex; flex-direction: column; justify-content: space-between;'>
    <div style='font-size: 13px; font-weight: 600; color: #4B5563;'>🗑️ Merma Acumulada (RD$)</div>
    <div style='font-size: 26px; font-weight: 700; color: #111827;'>" & _TextoValor & "</div>
    <div>
        <span style='background-color: #EFEBE9; color: #4E342E; font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 6px;'>
            " & FORMAT([Ej_Pct_Merma_vs_Ventas], "0.00%") & " sobre costo venta
        </span>
    </div>
</div>"
*/
