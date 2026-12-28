<div align="center">

<img src="docs/capturas/00_portada.jpg" alt="Portada Gestión de Inventario y Perecederos 360°" width="100%" style="border-radius: 12px;" />

# 📦 Gestión de Inventario, Rotación ABC y Productos Perecederos (FEFO) 360°

### 🚀 Dashboard Ejecutivo End-to-End en Power BI (`PBIP` / `PBIR` / `TMDL` / `DAX` / `HTML Content`)

[![Power BI](https://img.shields.io/badge/Power%20BI-Desktop%20%7C%20PBIP%20%7C%20PBIR-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![Ver Demo en Vivo](https://img.shields.io/badge/🌐%20VER%20DASHBOARD%20EN%20VIVO-Power%20BI%20Interactivo-2E7D32?style=for-the-badge)](https://app.powerbi.com/view?r=eyJrIjoiYTM1ZjJiNzEtOWY1Yi00ZDVlLTkyMDMtYWI2N2RkYjZkNjZkIiwidCI6IjMwOTE4NjllLTFiNWMtNDlhNy1iZWQwLTA1ODJiMjBlYzg0NSIsImMiOjJ9)
[![TMDL](https://img.shields.io/badge/Modelado-TMDL%20Star%20Schema-1E3A8A?style=for-the-badge&logo=microsoft&logoColor=white)](#)
[![DAX](https://img.shields.io/badge/DAX-78%20Medidas%20Profesionales-00ACC1?style=for-the-badge)](#)
[![HTML Content](https://img.shields.io/badge/UI%2FUX-HTML%20Content%20%2B%20Fotos%20HD-E53935?style=for-the-badge&logo=html5&logoColor=white)](#)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-DW%20%2B%20Excel-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](#)
[![Moneda](https://img.shields.io/badge/Moneda-RD%24%20(Pesos%20Dominicanos)-2E7D32?style=for-the-badge)](#)

### 🌐 [👉 Abrir Dashboard Interactivo en Vivo (Power BI Service)](https://app.powerbi.com/view?r=eyJrIjoiYTM1ZjJiNzEtOWY1Yi00ZDVlLTkyMDMtYWI2N2RkYjZkNjZkIiwidCI6IjMwOTE4NjllLTFiNWMtNDlhNy1iZWQwLTA1ODJiMjBlYzg0NSIsImMiOjJ9)

</div>

---

## 📖 1. Introducción y Presentación

**Gestión de Inventario y Perecederos 360°** es una solución integral de **Business Intelligence (BI)** diseñada bajo arquitectura moderna **Power BI Project (`PBIP` + `PBIR` + `TMDL`)**, orientada al control financiero, operativo y sanitario de almacenes y supermercados con productos **perecederos y secos** en **Pesos Dominicanos (`RD$`)**.

El proyecto combina un **Modelo Estrella (Kimball)** limpio y auditado (`0 nulos`), **78 medidas DAX** blindadas contra `BLANK`, **15 tarjetas KPI dinámicas en `HTML Content`**, un **gráfico personalizado HTML de ventanas de caducidad**, **4 Tooltips Panorámicos (`780 × 540 px`)** con **18 fotos HD reales de productos** incrustadas en WebP Base64 (100% offline), una **Portada Ejecutiva** y una **Página de Autor** lista para publicación en **Power BI Service**.

---

## 🎯 2. Problemas de Negocio que Resuelve

| # | 🚨 Problema Operativo / Financiero | ✅ Solución Implementada en el Dashboard |
| :-: | :--- | :--- |
| **1** | **Quiebres de stock y sobrestock oculto** | Monitoreo por SKU vs. `PuntoReorden` y `StockMaximo` con semáforos dinámicos (`Óptimo`, `Bajo Stock`, `Crítico`, `Agotado`, `Sobrestock`). |
| **2** | **Capital inmovilizado (>90 días)** | Cálculo automático de **Rotación Anual (`x`)**, **Días de Inventario (`DOH`)**, **Inventario Lento (`>90d`)** e **Índice `GMROI`**. |
| **3** | **Falta de priorización de compras** | **Clasificación ABC / Pareto** (`Clase A 80%`, `Clase B 15%`, `Clase C 5%`) + Matriz de Dispersión *Rotación vs. Margen Bruto*. |
| **4** | **Pérdidas por vencimiento (Merma)** | Control **FEFO** (*First Expired, First Out*) por lote y fecha de vencimiento en 4 ventanas críticas: `0-3d`, `4-7d`, `8-15d` y `16-30d`. |
| **5** | **Tooltips nativos poco legibles** | **4 Tooltips Panorámicos (`780 × 540 px`)** con fotos HD reales de los 18 productos, barras de capacidad y tablas ejecutivas integradas. |

---

## 🛠️ 3. Stack Tecnológico y Sistema de Diseño

- **Motor BI:** Microsoft Power BI Desktop (`PBIP` / `PBIR v3.4.0` / `TMDL`).
- **Origen de Datos:** `DW_Inventario_Perecederos.xlsx` (parámetro compartido `OrigenExcel`) + Script DDL/DML completo en `DW_Inventario_Perecederos_Completo.sql` para SQL Server.
- **Visuales Personalizados:** `HTML Content` (AppSource — *Daniel Marsh-Patrick*) para encabezados, 15 tarjetas KPI, barras apiladas FEFO, 4 Tooltips panorámicos y página de Autor.
- **Catálogo Visual:** 18 fotografías HD de productos (`imagenes_productos/SKU-*.png`), optimizadas en WebP Base64 dentro del modelo (`Img_Producto_Base64`) para carga instantánea sin dependencias externas.

### 🎨 Paleta Semántica Corporativa (WCAG AA/AAA)
| Rol Visual | Color Hex | Uso Principal |
| :--- | :---: | :--- |
| 🔵 **Primario Corporativo** | `#1E3A8A` / `#1E88E5` | Navegación activa, encabezados, barras de valor de inventario. |
| 🩵 **Secundario / Rotación** | `#00ACC1` | Rotación anual (`x`), GMROI y acentos analíticos. |
| 🟢 **Óptimo / Mejora** | `#2E7D32` (`#E6F4EA`) | Stock óptimo, eficiencia FEFO y variaciones positivas. |
| 🟡 **Alerta / Clase A / 8-15d** | `#F59E0B` (`#FEF3C7`) | Bajo stock, productos Clase A y ventana preventiva. |
| 🔴 **Crítico / Vence <7d / Merma** | `#E53935` (`#FCE8E6`) | Agotados, liquidación inmediata (`0-3d`) y mermas. |
| ⚪ **Lienzo y Contenedores** | `#F4F6F9` / `#FFFFFF` | Fondo gris claro corporativo con tarjetas blancas redondeadas (`10px`). |

---

## 🗄️ 4. Arquitectura del Modelo Estrella (`DW_Inventario_Perecederos`)

```mermaid
erDiagram
    Dim_Tiempo ||--o{ Fact_Inventario_Stock : "FechaKey (1:*)"
    Dim_Sucursales ||--o{ Fact_Inventario_Stock : "SucursalKey (1:*)"
    Dim_Productos ||--o{ Fact_Inventario_Stock : "ProductoKey (1:*)"
    Dim_Lotes ||--o{ Fact_Inventario_Stock : "LoteKey (1:*)"

    Dim_Tiempo ||--o{ Fact_Movimientos_Merma : "FechaKey (1:*)"
    Dim_Sucursales ||--o{ Fact_Movimientos_Merma : "SucursalKey (1:*)"
    Dim_Productos ||--o{ Fact_Movimientos_Merma : "ProductoKey (1:*)"
    Dim_Lotes ||--o{ Fact_Movimientos_Merma : "LoteKey (1:*)"
```

| Tabla | Tipo | Filas | Nulos | Descripción |
| :--- | :---: | :---: | :---: | :--- |
| `Fact_Inventario_Stock` | Hechos | 162 | 0 | Foto de stock actual, en tránsito, consumo diario, valor costo y venta potencial + columnas calculadas `EstatusStock` y `VentanaCaducidad`. |
| `Fact_Movimientos_Merma` | Hechos | 2,232 | 0 | Histórico anual de `Venta`, `Merma Vencimiento` y `Merma Daño` en unidades y `RD$`. |
| `Dim_Productos` | Dimensión | 18 | 0 | Catálogo de 18 SKUs (13 perecederos, 5 secos), categoría, clase ABC, costos, precios, `PuntoReorden` y `StockMaximo`. |
| `Dim_Lotes` | Dimensión | 54 | 0 | Trazabilidad de lotes con `FechaIngreso` y `FechaVencimiento` para control FEFO. |
| `Dim_Sucursales` | Dimensión | 6 | 0 | Centros de distribución y tiendas por provincia y zona. |
| `Dim_Tiempo` | Dimensión | 730 | 0 | Calendario marcado como tabla de fechas (`MesNombre` y `MesCorto` ordenados por `MesNumero`). |
| `_Medidas` | Medidas | 78 medidas | — | Carpeta centralizada de todas las métricas DAX y componentes `HTML Content`. |

---

## 📊 5. Estructura de Páginas del Dashboard (`1440 × 810 px`)

1. **`🏠 0. Portada`:** Portada corporativa empaquetada en `RegisteredResources` con 4 botones ejecutivos de acceso directo a cada módulo.
2. **`📦 1. Resumen y Stock`:** 5 KPIs HTML, Combo *Rotación vs. Valor por Categoría*, Donut *Estatus de Stock (% SKUs)* y tabla *Monitoreo Detallado de Stock y Alertas de Vencimiento*.
3. **`🔄 2. Rotación y ABC`:** 5 KPIs HTML, Combo *Pareto ABC (Consumo y % Acumulado)*, Dispersión *Matriz de Rotación vs. Margen Bruto por SKU* y tabla *Detalle de Artículos y Clasificación ABC*.
4. **`🍎 3. Perecederos y Merma`:** 5 KPIs HTML, Barras Horizontales Apiladas HTML *Inventario en Riesgo por Ventana de Caducidad y Categoría*, Combo *Evolución Mensual de Merma (`RD$`) y % Sobre Costo* y tabla *Monitoreo FEFO de Lotes Críticos*.
5. **`👤 4. Autor`:** Página profesional del autor con menú lateral claro semi-redondeado (`pageNavigator`) y 5 iconos HD de redes sociales clickeables.

---

## 🧮 6. Diccionario Completo de Métricas DAX (78 Medidas)

> Todas las agregaciones están blindadas con `COALESCE(..., 0)` y `DIVIDE(..., ..., 0)` para garantizar **0 errores y 0 `BLANK`** ante cualquier combinación de filtros.

### 6.1 Stock y Valorización (Página 1)
| Medida DAX | Fórmula / Lógica | Dónde se usa |
| :--- | :--- | :--- |
| `Ej_Valor_Inventario_RD` | `COALESCE(SUM(Fact_Inventario_Stock[ValorCostoTotal_RD]), 0)` | KPI 1 Pág. 1, Combo Categoría, Tablas, Tooltips. |
| `Ej_Valor_Venta_Potencial_RD` | `COALESCE(SUM(Fact_Inventario_Stock[ValorVentaPotencial_RD]), 0)` | Tooltip 360° de Producto. |
| `Ej_Unidades_Stock` | `COALESCE(SUM(Fact_Inventario_Stock[StockActual]), 0)` | Tablas Pág. 1, 2 y 3, Tooltips. |
| `Ej_Unidades_En_Transito` | `COALESCE(SUM(Fact_Inventario_Stock[StockEnTransito]), 0)` | Tooltip 360° de Producto. |
| `Ej_Total_SKUs_Catalogo` | `COALESCE(DISTINCTCOUNT(Dim_Productos[ProductoKey]), 0)` | Donut Estatus Stock, KPIs, Tooltips. |
| `Ej_SKUs_Criticos_Agotados` | SKUs donde `StockActual <= RELATED(Dim_Productos[PuntoReorden])` | KPI 4 Pág. 1 (`Stock Crítico / Agotado`). |
| `Ej_SKUs_Optimos` | `MAX(0, [Ej_Total_SKUs_Catalogo] - [Ej_SKUs_Criticos_Agotados] - [Ej_SKUs_Sobrestock])` | Salud de Stock y Tooltip Categoría. |

### 6.2 Rotación, Cobertura, GMROI y Pareto ABC (Página 2)
| Medida DAX | Fórmula / Lógica | Dónde se usa |
| :--- | :--- | :--- |
| `Ej_Costo_Ventas_Anual_RD` | `CALCULATE(SUM(Fact_Movimientos_Merma[MontoCosto_RD]), TipoMovimiento = "Venta")` | Pareto ABC, Tabla Pág. 2, Tooltips. |
| `Ej_Margen_Bruto_Pct` | `DIVIDE([Ej_Margen_Bruto_Anual_RD], [Ej_Ventas_Brutas_Anual_RD], 0)` | Eje X Matriz de Dispersión Pág. 2, Tooltips. |
| `Ej_Rotacion_Anual` | `DIVIDE([Ej_Costo_Ventas_Anual_RD], [Ej_Valor_Inventario_RD], 0)` | KPI 2 Pág. 1, KPI 1 Pág. 2, Combo, Dispersión, Tablas. |
| `Ej_Dias_Inventario_DOH` | `DIVIDE(365, [Ej_Rotacion_Anual], 0)` | KPI 3 Pág. 1 y Pág. 2, Tabla ABC. |
| `Ej_Indice_GMROI` | `DIVIDE([Ej_Margen_Bruto_Anual_RD], [Ej_Valor_Inventario_RD], 0)` | KPI 5 Pág. 2, Tabla ABC, Tooltips. |
| `Ej_Pareto_Acumulado_Pct` | Consumo acumulado por Clase ABC / Consumo total seleccionado | Línea % Acumulado Pareto ABC (Pág. 2). |
| `Ej_Inventario_Lento_90d_RD` | Valor inventario donde `StockActual / ConsumoPromedioDiario > 90` | KPI 4 Pág. 2 (`Inventario Lento >90d`). |

### 6.3 Perecederos, Ventanas FEFO y Mermas (Página 3)
| Medida DAX | Fórmula / Lógica | Dónde se usa |
| :--- | :--- | :--- |
| `Ej_Dias_Para_Vencer` | `MAX(0, DATEDIFF([Ej_Fecha_Corte_Actual], MIN(Dim_Lotes[FechaVencimiento]), DAY))` | Tablas Pág. 1 y Pág. 3, Semáforo FEFO. |
| `Ej_Riesgo_Vencimiento_0_3d_RD` | Valor perecedero con `<= 3` días para vencer | Barras Apiladas FEFO (rojo `#E53935`). |
| `Ej_Riesgo_Vencimiento_4_7d_RD` | Valor perecedero entre `4` y `7` días para vencer | Barras Apiladas FEFO (naranja `#F97316`). |
| `Ej_Riesgo_Vencimiento_8_15d_RD` | Valor perecedero entre `8` y `15` días para vencer | KPI 2 Pág. 3 y Barras FEFO (amarillo `#FACC15`). |
| `Ej_Riesgo_Vencimiento_16_30d_RD` | Valor perecedero entre `16` y `30` días para vencer | Barras Apiladas FEFO (celeste `#38BDF8`). |
| `Ej_Merma_Vencimiento_RD` / `Ej_Merma_Dano_RD` | Costo de merma separado por causa (`Merma Vencimiento` vs. `Merma Daño`) | Tooltip Merma Mensual y `Ej_Merma_Total_RD`. |
| `Ej_Pct_Merma_vs_Ventas` | `DIVIDE([Ej_Merma_Total_RD], [Ej_Costo_Ventas_Anual_RD], 0)` | KPI 4 Pág. 3 y Línea Combo Merma Mensual. |
| `Ej_Eficiencia_FEFO_Pct` | `1 - DIVIDE([Ej_Riesgo_Vencimiento_7d_RD], InvPerecedero, 0)` | KPI 5 Pág. 3 (`Eficiencia FEFO`). |

### 6.4 Semáforos y Formato Condicional para Tablas Nativas
- `Ej_Tabla_Estatus_Stock` (+ `_BgColor` / `_FontColor`): Muestra `🟢 Óptimo`, `🟡 Bajo Stock`, `🔴 Crítico`, `🔴 Agotado` o `🔵 Sobrestock` (y `"—"` en la fila Total).
- `Ej_Tabla_Clase_ABC_Badge` (+ `_BgColor`): Muestra `🅰️ Clase A - Alta`, `🅱️ Clase B - Media`, `🅲 Clase C - Baja`.
- `Ej_Tabla_Estado_Movimiento`: Clasifica en `🟢 Alta Rotación` (`>=8x`), `🟡 Moderado` (`>=4x`), `🔴 Lento Movimiento`.
- `Ej_Tabla_Alerta_FEFO` (+ `_BgColor` / `_FontColor`): Muestra acción sugerida (`Liquidar`, `Promoción`, `Monitorear`, `Fresco`).

---

## 🎨 7. Medidas `HTML Content` y Dónde Usar Cada Una

| Componente | Medidas DAX | Ubicación en el Reporte |
| :--- | :--- | :--- |
| **Encabezados** | `HTML_Header_Pagina1`, `HTML_Header_Pagina2`, `HTML_Header_Pagina3` | Franja superior izquierda de Págs. 1, 2 y 3 (logo + fecha de corte dinámica). |
| **15 Tarjetas KPI** | `HTML_P1_KPI1..5`, `HTML_P2_KPI1..5`, `HTML_P3_KPI1..5` | Fila superior de KPIs en las 3 páginas (borde superior semántico + badge de variación). |
| **Gráfico Barras FEFO** | `HTML_P3_Barras_Caducidad_Categoria` | Visual izquierdo central de Página 3 (barras apiladas horizontales `0-3d`, `4-7d`, `8-15d`, `16-30d`). |
| **Fotos de Productos** | `Img_Producto_Base64` | Catálogo WebP HD Base64 de los 18 SKUs consumido automáticamente por los 4 Tooltips. |
| **Página de Autor** | `HTML_Pagina_Autor_JPV`, `HTML_Header_P9`, `HTML_Sidebar_Header` | Página `👤 4. Autor` con menú lateral claro semi-redondeado. |

---

## 🔎 8. Los 4 Tooltips Panorámicos (`780 × 540 px`) con Fotos HD Reales

Cada tooltip está diseñado a **`780 × 540 px`** con `padding` inferior generoso (`24px`), tipografía XXL (`18–22px`) y fotografías reales HD de los 18 productos integradas vía `Img_Producto_Base64`:

---

### 8.1 `HTML_Tooltip_Producto_360` (`TT_Producto_Lote_360`)
- **Dónde se usa:** Asignado a las **3 Tablas Principales** (Págs. 1, 2 y 3) y al **Gráfico de Dispersión ABC** (Pág. 2).
- **Qué muestra:** Foto protagonista **`196×196 px`**, SKU, Categoría/Subcategoría, tipo (Perecedero/Seco), Clase ABC, Valor Stock, Venta Potencial, Rotación/DOH/Margen, barra de capacidad con marcador rojo de Punto de Reorden, comparativa Consumo Anual vs. Merma (`RD$`) y semáforo FEFO.

<div align="center">
  <img src="docs/capturas/tt_01_producto_360.png" alt="Tooltip Producto 360°" width="760" style="border-radius: 12px;" />
</div>

---

### 8.2 `HTML_Tooltip_Categoria` (`TT_Categoria_Detalle`)
- **Dónde se usa:** Asignado al gráfico combinado **`Rotación vs. Valor de Inventario por Categoría`** (Página 1).
- **Qué muestra:** 4 tarjetas KPI de la categoría (**Valor Stock**, **Consumo Anual**, **Rotación Anual**, **Margen Bruto** + **GMROI**) y tabla ejecutiva con **fotos `68×68 px`** del Top 3 productos por valor.

<div align="center">
  <img src="docs/capturas/tt_02_categoria_detalle.png" alt="Tooltip Categoría Detalle" width="760" style="border-radius: 12px;" />
</div>

---

### 8.3 `HTML_Tooltip_ABC` (`TT_ABC_Impacto`)
- **Dónde se usa:** Asignado al gráfico combinado **`Clasificación ABC: Valor de Consumo y % Acumulado`** (Página 2).
- **Qué muestra:** Header dinámico por Clase (`A` Ámbar, `B` Azul, `C` Gris), 4 KPIs (**Consumo Anual**, **% Acum. Pareto**, **Rotación Media**, **GMROI**) y tabla con **fotos `68×68 px`** + barra proporcional de consumo del Top 3 productos de esa clase.

<div align="center">
  <img src="docs/capturas/tt_03_abc_impacto.png" alt="Tooltip Clasificación ABC" width="760" style="border-radius: 12px;" />
</div>

---

### 8.4 `HTML_Tooltip_Merma_Mes` (`TT_Merma_Mensual`)
- **Dónde se usa:** Asignado al gráfico combinado **`Evolución Mensual de Merma (RD$) y % Sobre Costo`** (Página 3).
- **Qué muestra:** Desglose mensual entre **Merma por Vencimiento (`RD$`)** vs. **Merma por Daño (`RD$`)**, porcentaje sobre costo y tabla con **fotos `68×68 px`** del Top 3 productos con mayor merma en el período.

<div align="center">
  <img src="docs/capturas/tt_04_merma_mensual.png" alt="Tooltip Merma Mensual" width="760" style="border-radius: 12px;" />
</div>

---

## ⚙️ 9. Guía Rápida de Uso y Publicación

1. **Clonar o descargar el repositorio:**
   ```bash
   git clone https://github.com/JUANCITOPENA/DASHBOARD-GESTION-ALMACEN-INVENTARIOS-POWERBI.git
   ```
2. **Abrir en Power BI Desktop:**
   - Abre el archivo `Inv_PBIP/Inv.pbip`.
   - Si moviste la carpeta de ubicación, actualiza el parámetro `OrigenExcel` en *Transformar datos → Editar parámetros* apuntando a `DW_Inventario_Perecederos.xlsx` y haz clic en **Actualizar**.
3. **Publicar en Power BI Service:**
   - Todas las imágenes (portada + 5 iconos sociales) están registradas en `RegisteredResources` y las 18 fotos de productos viven en `Img_Producto_Base64`, por lo que puedes publicar con **1 clic** sin enlaces rotos.

---

## 📁 10. Estructura del Repositorio

```text
📦 DASHBOARD-GESTION-ALMACEN-INVENTARIOS-POWERBI
├── 📄 README.md                                  # Manual y documentación técnica completa
├── 📄 .gitignore                                 # Exclusiones de archivos temporales y muestras
├── 📊 DW_Inventario_Perecederos.xlsx             # Dataset maestro auditado (0 nulos)
├── 🗄️ DW_Inventario_Perecederos_Completo.sql     # Script SQL Server DDL/DML completo
├── 🖼️ imagenes_productos/                        # 18 fotografías HD nombradas por SKU (SKU-*.png)
├── 📸 docs/capturas/                             # Portada y recursos visuales del README
└── ⚡ Inv_PBIP/                                  # Proyecto Power BI (PBIP / PBIR / TMDL)
    ├── Inv.pbip
    ├── Inv.SemanticModel/                        # 7 tablas TMDL + 78 medidas DAX/HTML
    └── Inv.Report/                               # 9 páginas (5 principales + 4 Tooltips 780x540)
```

---

<div align="center">

## 👨‍💻 Autor y Arquitectura

### **Ing. Juancito Peña Vizcaíno**
**Arquitecto Digital • Business Intelligence, Data Engineering & Inteligencia Artificial**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Juancito%20Peña-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/juancitopena/)
[![GitHub](https://img.shields.io/badge/GitHub-JUANCITOPENA-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/JUANCITOPENA)
[![YouTube](https://img.shields.io/badge/YouTube-Juancito%20Peña-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@JuancitoPenaV)

*Desarrollado bajo estándares Enterprise de Modelado Tabular (Kimball), Gobernanza TMDL/PBIR Zero-Frown y Storytelling Ejecutivo con Datos.*

⭐ **Si este proyecto te resultó útil, dale una estrella en GitHub!**

</div>
