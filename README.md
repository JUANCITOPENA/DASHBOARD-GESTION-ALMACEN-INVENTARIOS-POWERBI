<div align="center">

<img src="docs/capturas/00_portada.jpg" alt="Portada Gestión de Inventario y Perecederos 360°" width="100%" style="border-radius: 12px;" />

# 📦 Gestión de Inventario, Rotación ABC, Perecederos (FEFO), Sucursales & MDM 360°

### 🚀 Dashboard Ejecutivo Enterprise End-to-End en Power BI (`PBIP` / `PBIR` / `TMDL` / `DAX` / `HTML Content`)

[![Power BI](https://img.shields.io/badge/Power%20BI-Desktop%20%7C%20PBIP%20%7C%20PBIR-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![Ver Demo en Vivo](https://img.shields.io/badge/🌐%20VER%20DASHBOARD%20EN%20VIVO-Power%20BI%20Interactivo-2E7D32?style=for-the-badge)](https://app.powerbi.com/view?r=eyJrIjoiYTM1ZjJiNzEtOWY1Yi00ZDVlLTkyMDMtYWI2N2RkYjZkNjZkIiwidCI6IjMwOTE4NjllLTFiNWMtNDlhNy1iZWQwLTA1ODJiMjBlYzg0NSIsImMiOjJ9)
[![TMDL](https://img.shields.io/badge/Modelado-Constelación%205%20Hechos%20%2B%207%20Dims-1E3A8A?style=for-the-badge&logo=microsoft&logoColor=white)](#)
[![DAX](https://img.shields.io/badge/DAX-155%20Medidas%20Profesionales-00ACC1?style=for-the-badge)](#)
[![HTML Content](https://img.shields.io/badge/UI%2FUX-8%20Páginas%20%2B%207%20Tooltips%20HTML%2FSVG-E53935?style=for-the-badge&logo=html5&logoColor=white)](#)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-DW%20V2%20%2B%20Excel%201%3A1-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](#)
[![Moneda](https://img.shields.io/badge/Moneda-RD%24%20(Pesos%20Dominicanos)-2E7D32?style=for-the-badge)](#)

### 🌐 [👉 Abrir Dashboard Interactivo en Vivo (Power BI Service)](https://app.powerbi.com/view?r=eyJrIjoiYTM1ZjJiNzEtOWY1Yi00ZDVlLTkyMDMtYWI2N2RkYjZkNjZkIiwidCI6IjMwOTE4NjllLTFiNWMtNDlhNy1iZWQwLTA1ODJiMjBlYzg0NSIsImMiOjJ9)

</div>

---

## 📖 1. Caso de Portafolio: Data Analytics & Data Science Aplicado a Retail y Cadena de Suministro

> **Perfil del Proyecto:** Solución analítica End-to-End diseñada con estándar de **Data Analyst & Data Scientist Senior** para transformar datos transaccionales de almacén, perecederos, sucursales y telemetría móvil en **decisiones ejecutivas medibles en Pesos Dominicanos (`RD$`)**.

### 🚨 1.1 El Problema de Negocio
En operaciones de retail y distribución con productos **perecederos y secos**, la rentabilidad suele erosionarse de forma silenciosa por cinco puntos ciegos simultáneos:
1. **Pérdidas por caducidad (Merma):** falta de control **FEFO** (*First Expired, First Out*) por lote y ventana de vencimiento (`0–3d`, `4–7d`, `8–15d`).
2. **Quiebres de stock vs. capital atrapado:** desbalance entre SKUs Clase A agotados (pérdida de venta) y productos sin movimiento (`>90 días` / *Dead Stock*) que inmovilizan liquidez.
3. **Ceguera gerencial por sucursal:** ausencia de un índice objetivo para comparar el rendimiento real de cada gerente (Fill Rate, exactitud de inventario ERI, rotación y costo de incidencias).
4. **Fallas ocultas en la operación móvil (MDM):** escáneres y terminales con colas atascadas (`>30m`), desfase de reloj (NTP) o batería crítica que generan descuadres entre el inventario físico y el ERP.
5. **Reportes estáticos sin capacidad de acción:** dashboards sobrecargados con scroll, sin contexto visual del producto/responsable ni prioridades claras de ejecución.

### 💡 1.2 ¿Por Qué Esta Solución? (Enfoque Técnico & Analítico)
En lugar de un reporte descriptivo convencional, se diseñó una **arquitectura analítica modular y versionable (`PBIP` / `PBIR` / `TMDL`)** que une ingeniería de datos, modelado estadístico/financiero y storytelling ejecutivo:
- **Ingeniería y Modelado (Kimball Constelación):** 5 tablas de hechos + 7 dimensiones + 1 parámetro dinámico (`Param_Dias_Hueso`), auditados 1:1 entre **SQL Server** (`DW_Inventario_Perecederos_V2_Terminales_Gerentes.sql`) y **Excel** (`OrigenExcel`).
- **Analítica Avanzada en DAX (155 Medidas):** clasificación **ABC / Pareto (`80/15/5`)**, rentabilidad **GMROI**, cobertura **DOH**, exactitud **ERI %**, **Score Gerencial compuesto (`0–100`)** y alertas FEFO por lote.
- **Experiencia Ejecutiva Zero-Friction:** 8 páginas sin scroll (`1440×810`), portada de inicio por defecto con 7 accesos, sidebar sincronizado y **7 Tooltips Panorámicos HTML/SVG** con **18 fotos reales de productos** y **6 fotos reales de gerentes** embebidas en Base64 (100% offline).

### 🔍 1.3 Qué Descubrimos (Principales Hallazgos)
- **Presión inmediata en perecederos (FEFO):** los lotes en ventana crítica (`0–7 días`) concentran un riesgo financiero inmediato que requiere despacho prioritario y liquidación táctica en 24–48 horas para evitar merma total.
- **Concentración de incidencias operativas:** el costo de incidencias y averías se concentra desproporcionadamente en sucursales específicas, señalando oportunidades claras de auditoría en recepción y cadena de frío.
- **Brecha de desempeño gerencial:** el ranking ponderado (`Score 0–100`) evidencia un benchmark interno claro (gerente líder en Fill Rate, ERI y rotación) cuyas prácticas pueden replicarse para reducir quiebres ROP en más de un 25%.
- **Riesgo silencioso en telemetría MDM:** los equipos con desfase de reloj y colas de sincronización `>30m` explican parte de la fricción operativa entre almacén físico y ERP.

### 🏆 1.4 Qué Logramos (Impacto y Entregables)
| Dimensión | Entregable / Logro Clave | Valor para el Negocio |
| :--- | :--- | :--- |
| **📊 Visibilidad 360°** | 8 páginas ejecutivas + 7 Tooltips panorámicos HTML/SVG | Diagnóstico completo en segundos sin salir del lienzo ni usar scroll. |
| **🧮 Rigor Analítico** | 155 medidas DAX blindadas (`COALESCE`/`DIVIDE`) + 5 tablas de hechos | Cero inconsistencias numéricas; métricas financieras (`RD$`) listas para auditoría. |
| **⚡ Acción Inmediata** | Página 6 dedicada a **Conclusiones, Storytelling y Plan P0/P1/P2** | Convierte hallazgos en decisiones concretas con responsables y plazos (`24–48h` a `15d`). |
| **📑 Documentación Pro** | Informe ejecutivo de **40 Preguntas de Negocio BI** (Word y PDF) | Trazabilidad completa desde el dato crudo en SQL hasta la junta directiva. |

---

## 🗄️ 2. Arquitectura de Datos y Diagrama de Base de Datos

<div align="center">
  <img src="assets/DIAGRAMA_DB.png" alt="Diagrama de Base de Datos DW Inventario Perecederos" width="100%" style="border-radius: 12px;" />
</div>

- **De dónde vienen los datos:** Generados y auditados 1:1 en **SQL Server** (`DW_Inventario_Perecederos_V2_Terminales_Gerentes.sql`) y exportados a `DW_Inventario_Perecederos.xlsx`, conectados mediante el parámetro compartido `OrigenExcel` en `expressions.tmdl`.
- **Cómo se construyó:** Esquema en Constelación (Kimball) con **23 relaciones** (21 activas + 2 inactivas controladas para `SucursalDestinoKey` y `Fact_Telemetria_Terminales.SucursalKey`).
- **Qué decisión habilita:** Permite cruzar en una sola vista el **valor financiero del inventario**, la **caducidad por lote (FEFO)**, el **desempeño de cada gerente** y la **salud técnica de los escáneres móviles MDM**.

| Tabla | Tipo | Filas | Rol en el Análisis |
| :--- | :---: | :---: | :--- |
| `Fact_Inventario_Stock` | Hechos | 162 | Stock actual, tránsito, consumo diario, valor costo/venta, `EstatusStock` y `VentanaCaducidad`. |
| `Fact_Movimientos_Merma` | Hechos | 2,232 | Histórico anual de Ventas, Merma por Vencimiento y Merma por Daño (`RD$` y unidades). |
| `Fact_Snapshots_Inventario` | Hechos | 2,592 | Cierres diarios (stock físico/comprometido/bloqueado/ERP), clasificación XYZ, quiebres ROP y Dead Stock. |
| `Fact_Operaciones_Sucursales` | Hechos | 1,800 | Entradas, salidas, despachos, transferencias inter-sucursal, devoluciones, incidencias y `CumplioFillRate`. |
| `Fact_Telemetria_Terminales` | Hechos | 1,200 | Transacciones móviles, estado de sincronización, latencia, colas >30m, desfase de reloj y batería. |
| `Dim_Productos` / `Dim_Lotes` | Dimensión | 18 / 54 | Catálogo de 18 SKUs (13 perecederos, 5 secos) y 3 lotes por SKU para control FEFO. |
| `Dim_Sucursales` / `Dim_Gerentes` | Dimensión | 6 / 6 | 6 sucursales y 6 gerentes con metas de Fill Rate, ERI, Rotación y fotos reales. |
| `Dim_Terminales_Moviles` / `Dim_Asignacion_Equipos` | Dimensión | 18 / 24 | Flota de terminales móviles, estado MDM, versión App y asignaciones por ruta. |
| `Dim_Tiempo` / `_Medidas` | Dim / DAX | 730 / 155 | Calendario 2025–2026 + 10 carpetas con 155 medidas DAX y componentes HTML/SVG. |

---

## 📊 3. Recorrido Detallado por Cada Página del Dashboard

### 🏠 Página 0 — Portada Ejecutiva (Página de Inicio por Defecto)
<div align="center">
  <img src="assets/Screenshot_1.png" alt="Portada Ejecutiva con Menú de 7 Páginas" width="95%" style="border-radius: 12px;" />
</div>

- **Qué tiene:** Portada corporativa `1440×810` con **7 botones interactivos** (`1. Resumen y Stock`, `2. Rotación y ABC`, `3. Perecederos y Merma`, `4. Sucursales y Gerentes`, `5. Terminales y MDM`, `6. Conclusiones y Acción` y `7. Acerca del Autor`).
- **Cómo se construyó:** Configurada como `activePageName: "p0_portada"` en `pages.json` con botones nativos `actionButton` vinculados por `navigationSection`.
- **Valor de negocio:** Acceso inmediato tipo aplicación ejecutiva para dirección general y gerencia de operaciones sin exposición a menús técnicos.

---

### 📦 Página 1 — Resumen Ejecutivo y Control de Stock
<div align="center">
  <img src="assets/Screenshot_2.png" alt="Página 1 Resumen y Stock" width="95%" style="border-radius: 12px;" />
</div>

- **Qué tiene:** 5 tarjetas KPI en `HTML Content` (**Valor Inventario RD$**, **Rotación Anual**, **Días de Inventario DOH**, **Stock Crítico/Agotado**, **Riesgo Vencimiento 15d**), gráfico combinado *Valor vs. Rotación por Categoría*, gráfico circular de `EstatusStock` con **Tooltip `TT_Estatus_Stock_360`** y tabla operativa por SKU.
- **De dónde vienen los datos:** `Fact_Inventario_Stock`, `Dim_Productos`, `Dim_Lotes` y `Dim_Sucursales`.
- **Hallazgos y decisiones:** Permite identificar de inmediato qué SKUs están por debajo del `PuntoReorden` o en sobrestock, activar órdenes de compra urgentes o redistribuir stock en tránsito hacia sucursales con quiebre.

---

### 🔄 Página 2 — Rotación de Inventario, Clasificación ABC y Rentabilidad (GMROI)
<div align="center">
  <img src="assets/Screenshot_3.png" alt="Página 2 Rotación y ABC" width="95%" style="border-radius: 12px;" />
</div>

- **Qué tiene:** 5 KPIs HTML (**Rotación Promedio**, **SKUs Clase A**, **Cobertura DOH**, **Inventario Lento >90d**, **GMROI**), curva de **Pareto ABC (`80/15/5`)**, matriz de dispersión *Margen Bruto % vs. Rotación* y tabla detallada con badges ABC.
- **Cómo se construyó:** Medidas DAX `Ej_Pareto_Acumulado_Pct`, `Ej_Indice_GMROI`, `Ej_Inventario_Lento_90d_RD` y formato condicional dinámico.
- **Hallazgos y decisiones:** Detecta productos estrella (alta rotación + alto margen) para proteger su disponibilidad y señala inventario inmovilizado (`>90 días`) para lanzar liquidaciones o bundles promocionales que liberen capital de trabajo.

---

### 🍎 Página 3 — Control de Perecederos, Ventanas FEFO y Mermas
<div align="center">
  <img src="assets/Screenshot_4.png" alt="Página 3 Perecederos y Merma" width="95%" style="border-radius: 12px;" />
</div>

- **Qué tiene:** 5 KPIs HTML (**Riesgo 0–7d**, **Próximos a Vencer 8–15d**, **Merma del Mes**, **% Merma vs. Ventas**, **Eficiencia FEFO %**), gráfico personalizado HTML de barras de caducidad por categoría (`HTML_P3_Barras_Caducidad_Categoria`), tendencia mensual de mermas y tabla de trazabilidad por lote.
- **De dónde vienen los datos:** `Fact_Movimientos_Merma`, `Fact_Inventario_Stock` y `Dim_Lotes` (3 lotes por SKU con fechas reales de vencimiento).
- **Hallazgos y decisiones:** Prioriza el despacho **FEFO (First Expired, First Out)** en lotes con vencimiento `0–3d` y `4–7d`, reduciendo la merma por caducidad mediante descuentos relámpago antes de que el producto pierda valor comercial.

---

### 🏢 Página 4 — Desempeño de Sucursales, Ranking Gerencial y Transferencias
<div align="center">
  <img src="assets/Screenshot_5.png" alt="Página 4 Sucursales y Gerentes" width="95%" style="border-radius: 12px;" />
</div>

- **Qué tiene:** 5 KPIs HTML V2, **Podio Top 3 Gerentes** (`HTML_Podio_Top3_Gerentes` con fotos reales Base64), gráfico de Entradas/Salidas/Despachos vs. Fill Rate %, incidencias por tipo y **Tabla de Ranking Gerencial** (6 filas únicas por `Dim_Gerentes[NombreGerente]`, medida `Sucursal Gerente`, encabezados en 1 línea, 0 scroll y formatos condicionales `CF_P4_*`).
- **Cómo se construyó:** `Score Gerencial (0-100)` pondera `Fill Rate %` (35%), `ERI %` (25%), `Rotación` (25%) y `Merma Operativa` (15%), generando `Ranking Gerente` (`#1` al `#6`) y `Puesto Podio`.
- **Hallazgos y decisiones:** Permite premiar al gerente líder del ranking, replicar sus prácticas operativas en sucursales rezagadas y auditar de inmediato la sucursal con mayor costo de incidencias (`RD$`).

---

### 📱 Página 5 — Terminales Móviles, Telemetría y Salud MDM
<div align="center">
  <img src="assets/Screenshot_6.png" alt="Página 5 Terminales y MDM" width="95%" style="border-radius: 12px;" />
</div>

- **Qué tiene:** 5 KPIs HTML (**Transacciones Móviles**, **Tasa Sincronización %**, **Latencia Promedio (s)**, **Colas Atascadas >30m**, **Alertas Desfase Reloj / Batería Crítica**), distribución por `EstadoSync`, latencia por `TipoEvento` y tabla de flota por terminal (`Dim_Terminales_Moviles`).
- **De dónde vienen los datos:** `Fact_Telemetria_Terminales`, `Dim_Terminales_Moviles` y `Dim_Asignacion_Equipos`.
- **Hallazgos y decisiones:** Identifica equipos con batería crítica, desfase de reloj (NTP) o colas de sincronización atascadas `>30m`, previniendo discrepancias entre el stock físico en almacén y el ERP.

---

### 📋 Página 6 — Conclusiones Ejecutivas, Storytelling y Plan de Acción Urgente
<div align="center">
  <img src="assets/Screenshot_P6_Conclusiones.png" alt="Página 6 Conclusiones Ejecutivas y Plan de Acción Urgente" width="95%" style="border-radius: 12px;" />
</div>
- **Qué tiene:**
  - **Panel Lateral de 6 KPIs Verticales 360°** (`HTML_P6_KPIs_Verticales`) con semáforos dinámicos en vivo.
  - **4 Tarjetas Storytelling de Hallazgos Clave** (`HTML_P6_Storytelling_Hallazgos`): `🚨 URGENTE` Caducidad FEFO, `⚠️ ATENCIÓN` Sucursal con mayor incidencia, `✅ FORTALEZA` Gerente líder del ranking y `📡 MDM` Integridad de terminales móviles.
  - **Matriz de Decisiones y Plan de Acción Urgente (P0 / P1 / P2)** (`HTML_P6_Plan_Accion_Urgente`) con métricas reales en vivo, colores condicionales por severidad y plazos de ejecución.
- **Decisiones inmediatas que dispara:**

| Prioridad | Frente / Área | Decisión y Acción Inmediata | Plazo |
| :-: | :--- | :--- | :-: |
| **🚨 P0** | **🍎 Perecederos FEFO** | Activar despacho FEFO obligatorio y liquidación táctica (`20–30%`) en lotes `0–7d`. | `24–48h` |
| **🔥 P0** | **📦 Reposición ROP** | Emitir transferencias inter-sucursal desde CD Principal para cubrir quiebres en SKUs Clase A. | `48h` |
| **⚠️ P1** | **🏢 Control Incidencias** | Auditar causas raíz de averías/devoluciones en sucursales críticas y reforzar recepción. | `7 días` |
| **📡 P1** | **📱 Flota MDM / Sync** | Sincronizar NTP, purgar colas `>30m` y reemplazar baterías críticas en terminales de ruta. | `5 días` |
| **🦴 P2** | **🔄 Capital / Dead Stock** | Lanzar bundles promocionales y redistribución de inventario lento (`>90d`). | `15 días` |

---

### 👤 Página 7 — Acerca del Autor y Arquitectura
<div align="center">
  <img src="assets/Screenshot_7.png" alt="Página 7 Acerca del Autor" width="95%" style="border-radius: 12px;" />
</div>
- **Qué tiene:** Perfil técnico del autor, enlaces interactivos a LinkedIn, GitHub y YouTube, y créditos de arquitectura.

---

## 🔍 4. Tooltips Panorámicos HTML/SVG (Explicación, Datos y Decisiones)

### 4.1 `TT_Producto_Lote_360` (`HTML_Tooltip_Producto_360` — `780 × 540 px`)
<div align="center">
  <img src="docs/capturas/tt_01_producto_360.png" alt="Tooltip Producto 360" width="760" style="border-radius: 12px;" />
</div>

- **Dónde se usa:** Tablas de SKUs en Páginas 1, 2 y 3, y Matriz de Dispersión (Página 2).
- **Qué muestra y de dónde viene:** Foto real HD del producto (`Img_Producto_Base64`), SKU, categoría, clase ABC, alerta FEFO, barra de capacidad (Stock vs. Reorden vs. Máximo), Valor de Inventario, Venta Potencial, Rotación, DOH, Margen y GMROI.
- **Decisión que habilita:** Evaluar en 2 segundos si un SKU requiere compra urgente, traslado o liquidación sin salir de la tabla.

---

### 4.2 `TT_Categoria_Detalle` (`HTML_Tooltip_Categoria` — `780 × 540 px`)
<div align="center">
  <img src="docs/capturas/tt_02_categoria_detalle.png" alt="Tooltip Categoría Detalle" width="760" style="border-radius: 12px;" />
</div>

- **Dónde se usa:** Gráfico combinado *Valor de Inventario y Rotación por Categoría* (Página 1).
- **Qué muestra y de dónde viene:** KPIs consolidados de la categoría + tabla `TOPN(3)` con fotos reales, stock, rotación y valor en `RD$` de los 3 productos de mayor peso.
- **Decisión que habilita:** Detectar qué productos específicos explican la acumulación de capital o baja rotación dentro de una categoría.

---

### 4.3 `TT_ABC_Impacto` (`HTML_Tooltip_ABC` — `780 × 540 px`)
<div align="center">
  <img src="docs/capturas/tt_03_abc_impacto.png" alt="Tooltip Clasificación ABC" width="760" style="border-radius: 12px;" />
</div>

- **Dónde se usa:** Gráfico de Pareto *Clasificación ABC* (Página 2).
- **Qué muestra y de dónde viene:** Header dinámico por Clase (`A`, `B`, `C`), Consumo Anual, % Acumulado Pareto, Rotación Media, GMROI y Top 3 productos con barra proporcional.
- **Decisión que habilita:** Concentrar presupuesto de reposición y controles de inventario cíclico en los SKUs Clase A que generan el 80% del consumo.

---

### 4.4 `TT_Merma_Mensual` (`HTML_Tooltip_Merma_Mes` — `780 × 540 px`)
<div align="center">
  <img src="docs/capturas/tt_04_merma_mensual.png" alt="Tooltip Merma Mensual" width="760" style="border-radius: 12px;" />
</div>

- **Dónde se usa:** Gráfico de *Evolución Mensual de Merma* (Página 3).
- **Qué muestra y de dónde viene:** Desglose mensual entre **Merma por Vencimiento (`RD$`)** vs. **Merma por Daño (`RD$`)**, % sobre costo y Top 3 productos con mayor pérdida ese mes.
- **Decisión que habilita:** Distinguir si un pico de merma se debió a mala rotación (vencimiento) o a fallos de manipulación/cadena de frío (daño).

---

### 4.5 `TT_Estatus_Stock_360` (`HTML_Tooltip_Estatus_Stock` — `880 × 580 px`)
<div align="center">
  <img src="assets/Screenshot_TT_Estatus_Stock.png" alt="Tooltip Estatus de Stock 360" width="760" style="border-radius: 12px;" />
</div>
- **Dónde se usa:** Gráfico circular de `EstatusStock` (Página 1).
- **Qué muestra y de dónde viene:** Semáforo del estatus seleccionado, tarjeta destacada con **foto grande (`136×136 px`)** del producto principal de ese estatus + tabla Top 4 con foto, stock, días reales para vencer (`CALCULATE([Ej_Dias_Para_Vencer], Fact_Inventario_Stock)`) y valor en `RD$`.
- **Decisión que habilita:** Ver al instante los productos más críticos dentro de cada porción del gráfico circular (Óptimo, Bajo Stock, Crítico).

---

### 4.6 `TT_Gerente_Podio_360` (`HTML_Tooltip_Gerente_Podio_360` — `940 × 640 px`)
<div align="center">
  <img src="assets/Screenshot_TT_Gerente_Podio.png" alt="Tooltip Gerente Podio 360" width="760" style="border-radius: 12px;" />
</div>
- **Dónde se usa:** Tabla de Ranking Gerencial y gráfico de Operaciones por Sucursal (Página 4).
- **Qué muestra y de dónde viene:** Foto real Base64 del gerente (`Img_Gerente_Base64`), puesto en el podio (`#1` a `#6`), Score Gerencial, Fill Rate, ERI, Rotación, GMROI, Top 3 productos de mayor salida con foto real y pulso de incidencias/quiebres.
- **Decisión que habilita:** Revisión 1-a-1 de desempeño gerencial con soporte visual completo en comités ejecutivos.

---

### 4.7 `TT_Sucursal_Salud_360` (`HTML_Tooltip_Sucursal_Salud_360` — `940 × 600 px`)
<div align="center">
  <img src="assets/Screenshot_TT_Sucursal_Salud.png" alt="Tooltip Sucursal Salud 360" width="760" style="border-radius: 12px;" />
</div>
- **Dónde se usa:** Gráfico de Incidencias (Página 4) y gráficos/tabla de Terminales MDM (Página 5).
- **Qué muestra y de dónde viene:** Sucursal y gerente real (con resolución dinámica de sucursal de mayor impacto según contexto MDM o Incidencias), foto real Base64, stock disponible real, comprometido/bloqueado, costo de incidencias y tasa de sincronización MDM.
- **Decisión que habilita:** Detectar rápidamente qué sucursal y responsable concentran incidencias o fallas de sincronización móvil.

---

## 🧮 5. Diccionario Completo de Medidas DAX y HTML Content (155 Medidas)

Todas las **155 medidas** del modelo viven centralizadas en la tabla `_Medidas` (`Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl`), organizadas en **11 carpetas temáticas**, blindadas con `COALESCE`/`DIVIDE` y formateadas bajo estándar corporativo (`RD$ #,##0`, `0.0%`, `0.0"x"`).

### 📂 01. Stock y Valorizacion (12 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`Ej_Valor_Inventario_RD`** | `"RD$ "#,##0` | Valor total del inventario actual al costo en Pesos Dominicanos (`RD$`). |
| **`Ej_Valor_Venta_Potencial_RD`** | `"RD$ "#,##0` | Valor potencial de venta del inventario actual a precio de lista (`RD$`). |
| **`Ej_Unidades_Stock`** | `#,##0` | Unidades totales disponibles en inventario. |
| **`Ej_Unidades_En_Transito`** | `#,##0` | Unidades de inventario actualmente en tránsito hacia almacenes/sucursales. |
| **`Ej_Total_SKUs_Catalogo`** | `#,##0` | Medida analítica DAX de la carpeta `01. Stock y Valorizacion`. |
| **`Ej_Total_SKUs_Con_Stock`** | `#,##0` | Medida analítica DAX de la carpeta `01. Stock y Valorizacion`. |
| **`Ej_SKUs_Agotados`** | `#,##0` | Conteo o porcentaje de SKUs clasificados por estado de inventario (Ej_SKUs_Agotados). |
| **`Ej_SKUs_Bajo_Stock`** | `#,##0` | Conteo o porcentaje de SKUs clasificados por estado de inventario (Ej_SKUs_Bajo_Stock). |
| **`Ej_SKUs_Criticos_Agotados`** | `#,##0` | Conteo o porcentaje de SKUs clasificados por estado de inventario (Ej_SKUs_Criticos_Agotados). |
| **`Ej_SKUs_Sobrestock`** | `#,##0` | Conteo o porcentaje de SKUs clasificados por estado de inventario (Ej_SKUs_Sobrestock). |
| **`Ej_SKUs_Optimos`** | `#,##0` | Conteo o porcentaje de SKUs clasificados por estado de inventario (Ej_SKUs_Optimos). |
| **`Ej_Pct_Stock_Optimo`** | `0.0%` | Conteo o porcentaje de SKUs clasificados por estado de inventario (Ej_Pct_Stock_Optimo). |

<details><summary>📜 Ver fórmulas DAX de <b>01. Stock y Valorizacion</b> (12 medidas)</summary>

```dax
-- Ej_Valor_Inventario_RD  [Formato: "RD$ "#,##0]
Ej_Valor_Inventario_RD = COALESCE(SUM(Fact_Inventario_Stock[ValorCostoTotal_RD]), 0)

-- Ej_Valor_Venta_Potencial_RD  [Formato: "RD$ "#,##0]
Ej_Valor_Venta_Potencial_RD = COALESCE(SUM(Fact_Inventario_Stock[ValorVentaPotencial_RD]), 0)

-- Ej_Unidades_Stock  [Formato: #,##0]
Ej_Unidades_Stock = COALESCE(SUM(Fact_Inventario_Stock[StockActual]), 0)

-- Ej_Unidades_En_Transito  [Formato: #,##0]
Ej_Unidades_En_Transito = COALESCE(SUM(Fact_Inventario_Stock[StockEnTransito]), 0)

-- Ej_Total_SKUs_Catalogo  [Formato: #,##0]
Ej_Total_SKUs_Catalogo = COALESCE(DISTINCTCOUNT(Dim_Productos[ProductoKey]), 0)

-- Ej_Total_SKUs_Con_Stock  [Formato: #,##0]
Ej_Total_SKUs_Con_Stock = COALESCE(CALCULATE(DISTINCTCOUNT(Fact_Inventario_Stock[ProductoKey]), Fact_Inventario_Stock[StockActual] > 0), 0)

-- Ej_SKUs_Agotados  [Formato: #,##0]
Ej_SKUs_Agotados = COALESCE(CALCULATE(DISTINCTCOUNT(Fact_Inventario_Stock[ProductoKey]), Fact_Inventario_Stock[StockActual] = 0), 0)

-- Ej_SKUs_Bajo_Stock  [Formato: #,##0]
Ej_SKUs_Bajo_Stock = COALESCE(CALCULATE(DISTINCTCOUNT(Fact_Inventario_Stock[ProductoKey]), FILTER(Fact_Inventario_Stock, Fact_Inventario_Stock[StockActual] > 0 && Fact_Inventario_Stock[StockActual] <= RELATED(Dim_Productos[PuntoReorden]))), 0)

-- Ej_SKUs_Criticos_Agotados  [Formato: #,##0]
Ej_SKUs_Criticos_Agotados = COALESCE(CALCULATE(DISTINCTCOUNT(Fact_Inventario_Stock[ProductoKey]), FILTER(Fact_Inventario_Stock, Fact_Inventario_Stock[StockActual] <= RELATED(Dim_Productos[PuntoReorden]))), 0)

-- Ej_SKUs_Sobrestock  [Formato: #,##0]
Ej_SKUs_Sobrestock = COALESCE(CALCULATE(DISTINCTCOUNT(Fact_Inventario_Stock[ProductoKey]), FILTER(Fact_Inventario_Stock, Fact_Inventario_Stock[StockActual] > RELATED(Dim_Productos[StockMaximo]))), 0)

-- Ej_SKUs_Optimos  [Formato: #,##0]
Ej_SKUs_Optimos = MAX(0, [Ej_Total_SKUs_Catalogo] - [Ej_SKUs_Criticos_Agotados] - [Ej_SKUs_Sobrestock])

-- Ej_Pct_Stock_Optimo  [Formato: 0.0%]
Ej_Pct_Stock_Optimo = DIVIDE([Ej_SKUs_Optimos], [Ej_Total_SKUs_Catalogo], 0)

```
</details>

### 📂 02. Rotacion y ABC (14 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`Ej_Costo_Ventas_Anual_RD`** | `"RD$ "#,##0` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_Ventas_Brutas_Anual_RD`** | `"RD$ "#,##0` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_Margen_Bruto_Anual_RD`** | `"RD$ "#,##0` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_Margen_Bruto_Pct`** | `0.0%` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_Rotacion_Anual`** | `0.0"x"` | Índice de rotación de inventario (`Costo Ventas / Inventario Promedio`) en veces (`x`). |
| **`Ej_Dias_Inventario_DOH`** | `0" días"` | Días de inventario en mano (cobertura estimada según ritmo de consumo). |
| **`Ej_Indice_GMROI`** | `0.00"x"` | Retorno bruto sobre la inversión en inventario (`Margen Bruto / Inventario Promedio`). |
| **`Ej_SKUs_Clase_A`** | `#,##0` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_SKUs_Clase_B`** | `#,##0` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_SKUs_Clase_C`** | `#,##0` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_Pct_Catalogo_Clase_A`** | `0.0%` | Medida analítica DAX de la carpeta `02. Rotacion y ABC`. |
| **`Ej_Consumo_Acumulado_Pareto_RD`** | `"RD$ "#,##0` | Cálculo de consumo acumulado y porcentaje Pareto para clasificación ABC. |
| **`Ej_Pareto_Acumulado_Pct`** | `0.0%` | Cálculo de consumo acumulado y porcentaje Pareto para clasificación ABC. |
| **`Ej_Inventario_Lento_90d_RD`** | `"RD$ "#,##0` | Inventario sin movimiento / Dead Stock según umbral de días (`Param_Dias_Hueso` / >90d). |

<details><summary>📜 Ver fórmulas DAX de <b>02. Rotacion y ABC</b> (14 medidas)</summary>

```dax
-- Ej_Costo_Ventas_Anual_RD  [Formato: "RD$ "#,##0]
Ej_Costo_Ventas_Anual_RD = COALESCE(CALCULATE(SUM(Fact_Movimientos_Merma[MontoCosto_RD]), Fact_Movimientos_Merma[TipoMovimiento] = "Venta"), 0)

-- Ej_Ventas_Brutas_Anual_RD  [Formato: "RD$ "#,##0]
Ej_Ventas_Brutas_Anual_RD = COALESCE(CALCULATE(SUM(Fact_Movimientos_Merma[MontoVenta_RD]), Fact_Movimientos_Merma[TipoMovimiento] = "Venta"), 0)

-- Ej_Margen_Bruto_Anual_RD  [Formato: "RD$ "#,##0]
Ej_Margen_Bruto_Anual_RD = [Ej_Ventas_Brutas_Anual_RD] - [Ej_Costo_Ventas_Anual_RD]

-- Ej_Margen_Bruto_Pct  [Formato: 0.0%]
Ej_Margen_Bruto_Pct = DIVIDE([Ej_Margen_Bruto_Anual_RD], [Ej_Ventas_Brutas_Anual_RD], 0)

-- Ej_Rotacion_Anual  [Formato: 0.0"x"]
Ej_Rotacion_Anual = DIVIDE([Ej_Costo_Ventas_Anual_RD], [Ej_Valor_Inventario_RD], 0)

-- Ej_Dias_Inventario_DOH  [Formato: 0" días"]
Ej_Dias_Inventario_DOH = DIVIDE(365, [Ej_Rotacion_Anual], 0)

-- Ej_Indice_GMROI  [Formato: 0.00"x"]
Ej_Indice_GMROI = DIVIDE([Ej_Margen_Bruto_Anual_RD], [Ej_Valor_Inventario_RD], 0)

-- Ej_SKUs_Clase_A  [Formato: #,##0]
Ej_SKUs_Clase_A = COALESCE(CALCULATE(DISTINCTCOUNT(Dim_Productos[ProductoKey]), Dim_Productos[ClasificacionABC] = "A"), 0)

-- Ej_SKUs_Clase_B  [Formato: #,##0]
Ej_SKUs_Clase_B = COALESCE(CALCULATE(DISTINCTCOUNT(Dim_Productos[ProductoKey]), Dim_Productos[ClasificacionABC] = "B"), 0)

-- Ej_SKUs_Clase_C  [Formato: #,##0]
Ej_SKUs_Clase_C = COALESCE(CALCULATE(DISTINCTCOUNT(Dim_Productos[ProductoKey]), Dim_Productos[ClasificacionABC] = "C"), 0)

-- Ej_Pct_Catalogo_Clase_A  [Formato: 0.0%]
Ej_Pct_Catalogo_Clase_A = DIVIDE([Ej_SKUs_Clase_A], [Ej_Total_SKUs_Catalogo], 0)

-- Ej_Consumo_Acumulado_Pareto_RD  [Formato: "RD$ "#,##0]
Ej_Consumo_Acumulado_Pareto_RD = VAR _ConsumoActual = [Ej_Costo_Ventas_Anual_RD]
			RETURN
			CALCULATE(
			    [Ej_Costo_Ventas_Anual_RD],
			    FILTER(
			        ALLSELECTED(Dim_Productos[ClasificacionABC]),
			        [Ej_Costo_Ventas_Anual_RD] >= _ConsumoActual
			    )
			)

-- Ej_Pareto_Acumulado_Pct  [Formato: 0.0%]
Ej_Pareto_Acumulado_Pct = VAR _TotalConsumo = CALCULATE([Ej_Costo_Ventas_Anual_RD], ALLSELECTED(Dim_Productos))
			RETURN
			DIVIDE([Ej_Consumo_Acumulado_Pareto_RD], _TotalConsumo, 0)

-- Ej_Inventario_Lento_90d_RD  [Formato: "RD$ "#,##0]
Ej_Inventario_Lento_90d_RD = COALESCE(
			    CALCULATE(
			        [Ej_Valor_Inventario_RD],
			        FILTER(
			            Fact_Inventario_Stock,
			            DIVIDE(Fact_Inventario_Stock[StockActual], Fact_Inventario_Stock[ConsumoPromedioDiario], 0) > 90
			        )
			    ),
			    0
			)

```
</details>

### 📂 03. Perecederos y Merma (16 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`Ej_Fecha_Corte_Actual`** | `Short Date` | Medida analítica DAX de la carpeta `03. Perecederos y Merma`. |
| **`Ej_Dias_Para_Vencer`** | `0" días"` | Medida analítica DAX de la carpeta `03. Perecederos y Merma`. |
| **`Ej_Riesgo_Vencimiento_0_3d_RD`** | `"RD$ "#,##0` | Valor en riesgo (`RD$`) de lotes perecederos próximos a vencer (Ej_Riesgo_Vencimiento_0_3d_RD). |
| **`Ej_Riesgo_Vencimiento_4_7d_RD`** | `"RD$ "#,##0` | Valor en riesgo (`RD$`) de lotes perecederos próximos a vencer (Ej_Riesgo_Vencimiento_4_7d_RD). |
| **`Ej_Riesgo_Vencimiento_7d_RD`** | `"RD$ "#,##0` | Valor en riesgo (`RD$`) de lotes perecederos próximos a vencer (Ej_Riesgo_Vencimiento_7d_RD). |
| **`Ej_Riesgo_Vencimiento_8_15d_RD`** | `"RD$ "#,##0` | Valor en riesgo (`RD$`) de lotes perecederos próximos a vencer (Ej_Riesgo_Vencimiento_8_15d_RD). |
| **`Ej_Riesgo_Vencimiento_16_30d_RD`** | `"RD$ "#,##0` | Valor en riesgo (`RD$`) de lotes perecederos próximos a vencer (Ej_Riesgo_Vencimiento_16_30d_RD). |
| **`Ej_Riesgo_Vencimiento_Total_15d_RD`** | `"RD$ "#,##0` | Valor en riesgo (`RD$`) de lotes perecederos próximos a vencer (Ej_Riesgo_Vencimiento_Total_15d_RD). |
| **`Ej_Merma_Vencimiento_RD`** | `"RD$ "#,##0` | Métrica de merma operativa / por vencimiento o daño (Ej_Merma_Vencimiento_RD). |
| **`Ej_Merma_Dano_RD`** | `"RD$ "#,##0` | Métrica de merma operativa / por vencimiento o daño (Ej_Merma_Dano_RD). |
| **`Ej_Merma_Total_RD`** | `"RD$ "#,##0` | Métrica de merma operativa / por vencimiento o daño (Ej_Merma_Total_RD). |
| **`Ej_Merma_Mes_Actual_RD`** | `"RD$ "#,##0` | Métrica de merma operativa / por vencimiento o daño (Ej_Merma_Mes_Actual_RD). |
| **`Ej_Merma_Mes_Anterior_RD`** | `"RD$ "#,##0` | Métrica de merma operativa / por vencimiento o daño (Ej_Merma_Mes_Anterior_RD). |
| **`Ej_Pct_Merma_vs_Ventas`** | `0.00%` | Métrica de merma operativa / por vencimiento o daño (Ej_Pct_Merma_vs_Ventas). |
| **`Ej_Pct_Merma_vs_Inventario`** | `0.00%` | Métrica de merma operativa / por vencimiento o daño (Ej_Pct_Merma_vs_Inventario). |
| **`Ej_Eficiencia_FEFO_Pct`** | `0.0%` | Indicador de control y eficiencia FEFO (*First Expired, First Out*) (Ej_Eficiencia_FEFO_Pct). |

<details><summary>📜 Ver fórmulas DAX de <b>03. Perecederos y Merma</b> (16 medidas)</summary>

```dax
-- Ej_Fecha_Corte_Actual  [Formato: Short Date]
Ej_Fecha_Corte_Actual = COALESCE(MAX(Dim_Tiempo[Fecha]), DATE(2026, 12, 28))

-- Ej_Dias_Para_Vencer  [Formato: 0" días"]
Ej_Dias_Para_Vencer = VAR _FecVenc = MIN(Dim_Lotes[FechaVencimiento])
			VAR _Corte = [Ej_Fecha_Corte_Actual]
			RETURN
			IF(ISBLANK(_FecVenc), 0, MAX(0, DATEDIFF(_Corte, _FecVenc, DAY)))

-- Ej_Riesgo_Vencimiento_0_3d_RD  [Formato: "RD$ "#,##0]
Ej_Riesgo_Vencimiento_0_3d_RD = COALESCE(CALCULATE([Ej_Valor_Inventario_RD], FILTER(Fact_Inventario_Stock, DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) <= 3 && RELATED(Dim_Productos[EsPerecedero]) = 1)), 0)

-- Ej_Riesgo_Vencimiento_4_7d_RD  [Formato: "RD$ "#,##0]
Ej_Riesgo_Vencimiento_4_7d_RD = COALESCE(CALCULATE([Ej_Valor_Inventario_RD], FILTER(Fact_Inventario_Stock, DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) >= 4 && DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) <= 7 && RELATED(Dim_Productos[EsPerecedero]) = 1)), 0)

-- Ej_Riesgo_Vencimiento_7d_RD  [Formato: "RD$ "#,##0]
Ej_Riesgo_Vencimiento_7d_RD = [Ej_Riesgo_Vencimiento_0_3d_RD] + [Ej_Riesgo_Vencimiento_4_7d_RD]

-- Ej_Riesgo_Vencimiento_8_15d_RD  [Formato: "RD$ "#,##0]
Ej_Riesgo_Vencimiento_8_15d_RD = COALESCE(CALCULATE([Ej_Valor_Inventario_RD], FILTER(Fact_Inventario_Stock, DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) >= 8 && DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) <= 15 && RELATED(Dim_Productos[EsPerecedero]) = 1)), 0)

-- Ej_Riesgo_Vencimiento_16_30d_RD  [Formato: "RD$ "#,##0]
Ej_Riesgo_Vencimiento_16_30d_RD = COALESCE(CALCULATE([Ej_Valor_Inventario_RD], FILTER(Fact_Inventario_Stock, DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) >= 16 && DATEDIFF(RELATED(Dim_Tiempo[Fecha]), RELATED(Dim_Lotes[FechaVencimiento]), DAY) <= 30 && RELATED(Dim_Productos[EsPerecedero]) = 1)), 0)

-- Ej_Riesgo_Vencimiento_Total_15d_RD  [Formato: "RD$ "#,##0]
Ej_Riesgo_Vencimiento_Total_15d_RD = [Ej_Riesgo_Vencimiento_7d_RD] + [Ej_Riesgo_Vencimiento_8_15d_RD]

-- Ej_Merma_Vencimiento_RD  [Formato: "RD$ "#,##0]
Ej_Merma_Vencimiento_RD = COALESCE(CALCULATE(SUM(Fact_Movimientos_Merma[MontoCosto_RD]), Fact_Movimientos_Merma[TipoMovimiento] = "Merma Vencimiento"), 0)

-- Ej_Merma_Dano_RD  [Formato: "RD$ "#,##0]
Ej_Merma_Dano_RD = COALESCE(CALCULATE(SUM(Fact_Movimientos_Merma[MontoCosto_RD]), Fact_Movimientos_Merma[TipoMovimiento] = "Merma Daño"), 0)

-- Ej_Merma_Total_RD  [Formato: "RD$ "#,##0]
Ej_Merma_Total_RD = [Ej_Merma_Vencimiento_RD] + [Ej_Merma_Dano_RD]

-- Ej_Merma_Mes_Actual_RD  [Formato: "RD$ "#,##0]
Ej_Merma_Mes_Actual_RD = VAR _UltimoMes = MAX(Fact_Movimientos_Merma[FechaKey])
			RETURN
			COALESCE(CALCULATE([Ej_Merma_Total_RD], Fact_Movimientos_Merma[FechaKey] = _UltimoMes), 0)

-- Ej_Merma_Mes_Anterior_RD  [Formato: "RD$ "#,##0]
Ej_Merma_Mes_Anterior_RD = VAR _UltimoMes = MAX(Fact_Movimientos_Merma[FechaKey])
			VAR _MesAnterior = _UltimoMes - 100
			RETURN
			COALESCE(CALCULATE([Ej_Merma_Total_RD], Fact_Movimientos_Merma[FechaKey] = _MesAnterior), 0)

-- Ej_Pct_Merma_vs_Ventas  [Formato: 0.00%]
Ej_Pct_Merma_vs_Ventas = DIVIDE([Ej_Merma_Total_RD], [Ej_Costo_Ventas_Anual_RD], 0)

-- Ej_Pct_Merma_vs_Inventario  [Formato: 0.00%]
Ej_Pct_Merma_vs_Inventario = DIVIDE([Ej_Merma_Total_RD], [Ej_Valor_Inventario_RD], 0)

-- Ej_Eficiencia_FEFO_Pct  [Formato: 0.0%]
Ej_Eficiencia_FEFO_Pct = VAR _InvPerecedero = COALESCE(CALCULATE([Ej_Valor_Inventario_RD], Dim_Productos[EsPerecedero] = 1), 0)
			RETURN
			IF(_InvPerecedero = 0, 1, MAX(0, 1 - DIVIDE([Ej_Riesgo_Vencimiento_7d_RD], _InvPerecedero, 0)))

```
</details>

### 📂 04. Formato Condicional (9 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`Ej_Tabla_Estatus_Stock`** | `General / Texto` | Medida analítica DAX de la carpeta `04. Formato Condicional`. |
| **`Ej_Tabla_Estatus_Stock_BgColor`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para Ej_Tabla_Estatus_Stock_BgColor. |
| **`Ej_Tabla_Estatus_Stock_FontColor`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para Ej_Tabla_Estatus_Stock_FontColor. |
| **`Ej_Tabla_Clase_ABC_Badge`** | `General / Texto` | Medida analítica DAX de la carpeta `04. Formato Condicional`. |
| **`Ej_Tabla_Clase_ABC_BgColor`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para Ej_Tabla_Clase_ABC_BgColor. |
| **`Ej_Tabla_Estado_Movimiento`** | `General / Texto` | Medida analítica DAX de la carpeta `04. Formato Condicional`. |
| **`Ej_Tabla_Alerta_FEFO`** | `General / Texto` | Indicador de control y eficiencia FEFO (*First Expired, First Out*) (Ej_Tabla_Alerta_FEFO). |
| **`Ej_Tabla_Alerta_FEFO_BgColor`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para Ej_Tabla_Alerta_FEFO_BgColor. |
| **`Ej_Tabla_Alerta_FEFO_FontColor`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para Ej_Tabla_Alerta_FEFO_FontColor. |

<details><summary>📜 Ver fórmulas DAX de <b>04. Formato Condicional</b> (9 medidas)</summary>

```dax
-- Ej_Tabla_Estatus_Stock  [Formato: General / Texto]
Ej_Tabla_Estatus_Stock = IF(
			    NOT HASONEVALUE(Dim_Productos[SKU]),
			    "—",
			    VAR _Stock = [Ej_Unidades_Stock]
			    VAR _Reorden = COALESCE(SUM(Dim_Productos[PuntoReorden]), 0)
			    VAR _Max = COALESCE(SUM(Dim_Productos[StockMaximo]), 0)
			    RETURN
			    SWITCH(TRUE(), _Stock = 0, "🔴 Agotado", _Stock <= (_Reorden * 0.5), "🔴 Crítico", _Stock <= _Reorden, "🟡 Bajo Stock", _Stock > _Max, "🔵 Sobrestock", "🟢 Óptimo")
			)

-- Ej_Tabla_Estatus_Stock_BgColor  [Formato: General / Texto]
Ej_Tabla_Estatus_Stock_BgColor = VAR _Stock = [Ej_Unidades_Stock]
			VAR _Reorden = SUM(Dim_Productos[PuntoReorden])
			VAR _Max = SUM(Dim_Productos[StockMaximo])
			RETURN
			SWITCH(TRUE(), _Stock <= (_Reorden * 0.5), "#FCE8E6", _Stock <= _Reorden, "#FEF3C7", _Stock > _Max, "#E0F2FE", "#E6F4EA")

-- Ej_Tabla_Estatus_Stock_FontColor  [Formato: General / Texto]
Ej_Tabla_Estatus_Stock_FontColor = VAR _Stock = [Ej_Unidades_Stock]
			VAR _Reorden = SUM(Dim_Productos[PuntoReorden])
			VAR _Max = SUM(Dim_Productos[StockMaximo])
			RETURN
			SWITCH(TRUE(), _Stock <= (_Reorden * 0.5), "#C5221F", _Stock <= _Reorden, "#B45309", _Stock > _Max, "#0369A1", "#137333")

-- Ej_Tabla_Clase_ABC_Badge  [Formato: General / Texto]
Ej_Tabla_Clase_ABC_Badge = IF(NOT HASONEVALUE(Dim_Productos[SKU]), "—", VAR _Clase = SELECTEDVALUE(Dim_Productos[ClasificacionABC]) RETURN SWITCH(_Clase, "A", "🅰️ Clase A - Alta", "B", "🅱️ Clase B - Media", "C", "🅲 Clase C - Baja", "Sin Clasificar"))

-- Ej_Tabla_Clase_ABC_BgColor  [Formato: General / Texto]
Ej_Tabla_Clase_ABC_BgColor = VAR _Clase = SELECTEDVALUE(Dim_Productos[ClasificacionABC])
			RETURN
			SWITCH(_Clase, "A", "#FEF3C7", "B", "#E0F2FE", "C", "#F3F4F6", "#FFFFFF")

-- Ej_Tabla_Estado_Movimiento  [Formato: General / Texto]
Ej_Tabla_Estado_Movimiento = IF(NOT HASONEVALUE(Dim_Productos[SKU]), "—", VAR _Rot = [Ej_Rotacion_Anual] RETURN SWITCH(TRUE(), _Rot >= 8, "🟢 Alta Rotación", _Rot >= 4, "🟡 Moderado", "🔴 Lento Movimiento"))

-- Ej_Tabla_Alerta_FEFO  [Formato: General / Texto]
Ej_Tabla_Alerta_FEFO = IF(
			    NOT HASONEVALUE(Dim_Productos[SKU]),
			    "—",
			    VAR _Dias = [Ej_Dias_Para_Vencer]
			    VAR _EsPer = COALESCE(SELECTEDVALUE(Dim_Productos[EsPerecedero]), 0)
			    RETURN
			    IF(_EsPer = 0, "⚪ No Perecedero", SWITCH(TRUE(), _Dias <= 3, "🔴 Vence en " & _Dias & " días - Liquidar", _Dias <= 7, "🟠 Vence en " & _Dias & " días - Promoción", _Dias <= 15, "🟡 Vence en " & _Dias & " días - Monitorear", "
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- Ej_Tabla_Alerta_FEFO_BgColor  [Formato: General / Texto]
Ej_Tabla_Alerta_FEFO_BgColor = VAR _Dias = [Ej_Dias_Para_Vencer]
			VAR _EsPer = SELECTEDVALUE(Dim_Productos[EsPerecedero])
			RETURN
			IF(_EsPer = 0, "#F3F4F6", SWITCH(TRUE(), _Dias <= 3, "#FCE8E6", _Dias <= 7, "#FFEDD5", _Dias <= 15, "#FEF9C3", "#E6F4EA"))

-- Ej_Tabla_Alerta_FEFO_FontColor  [Formato: General / Texto]
Ej_Tabla_Alerta_FEFO_FontColor = VAR _Dias = [Ej_Dias_Para_Vencer]
			VAR _EsPer = SELECTEDVALUE(Dim_Productos[EsPerecedero])
			RETURN
			IF(_EsPer = 0, "#4B5563", SWITCH(TRUE(), _Dias <= 3, "#C5221F", _Dias <= 7, "#C2410C", _Dias <= 15, "#A16207", "#137333"))

```
</details>

### 📂 05. HTML KPIs (15 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`HTML_P1_KPI1_Valor_Inventario`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P1_KPI1_Valor_Inventario. |
| **`HTML_P1_KPI2_Rotacion_Anual`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P1_KPI2_Rotacion_Anual. |
| **`HTML_P1_KPI3_Dias_Inventario`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P1_KPI3_Dias_Inventario. |
| **`HTML_P1_KPI4_Stock_Critico`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P1_KPI4_Stock_Critico. |
| **`HTML_P1_KPI5_Riesgo_Vencimiento_15d`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P1_KPI5_Riesgo_Vencimiento_15d. |
| **`HTML_P2_KPI1_Rotacion_Promedio`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P2_KPI1_Rotacion_Promedio. |
| **`HTML_P2_KPI2_Productos_Clase_A`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P2_KPI2_Productos_Clase_A. |
| **`HTML_P2_KPI3_Dias_Cobertura`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P2_KPI3_Dias_Cobertura. |
| **`HTML_P2_KPI4_Inventario_Lento`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P2_KPI4_Inventario_Lento. |
| **`HTML_P2_KPI5_Indice_GMROI`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P2_KPI5_Indice_GMROI. |
| **`HTML_P3_KPI1_Riesgo_7d`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P3_KPI1_Riesgo_7d. |
| **`HTML_P3_KPI2_Proximos_Vencer_8_15d`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P3_KPI2_Proximos_Vencer_8_15d. |
| **`HTML_P3_KPI3_Merma_Mes`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P3_KPI3_Merma_Mes. |
| **`HTML_P3_KPI4_Pct_Merma_Ventas`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P3_KPI4_Pct_Merma_Ventas. |
| **`HTML_P3_KPI5_Eficiencia_FEFO`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P3_KPI5_Eficiencia_FEFO. |

<details><summary>📜 Ver fórmulas DAX de <b>05. HTML KPIs</b> (15 medidas)</summary>

```dax
-- HTML_P1_KPI1_Valor_Inventario  [Formato: General / Texto]
HTML_P1_KPI1_Valor_Inventario = VAR _Valor = [Ej_Valor_Inventario_RD]
			VAR _VarPct = 0.042
			VAR _TextoValor = IF(_Valor >= 1000000, "RD$ " & FORMAT(_Valor / 1000000, "#,##0.00") & "M", "RD$ " & FORMAT(_Valor / 1000, "#,##0") & "K")
			VAR _Ok = _VarPct >= 0
			VAR _Bg = IF(_Ok, "#E6F4EA", "#FCE8E6")
			VAR _Txt = IF(_Ok, "#137333", "#C5221F")
			VAR _Flecha = IF(_Ok, "▲", "▼")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:1
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P1_KPI2_Rotacion_Anual  [Formato: General / Texto]
HTML_P1_KPI2_Rotacion_Anual = VAR _Rot = [Ej_Rotacion_Anual]
			VAR _Meta = 6.3
			VAR _Dif = _Rot - _Meta
			VAR _Ok = _Dif >= 0
			VAR _Borde = IF(_Ok, "#00ACC1", "#F59E0B")
			VAR _Bg = IF(_Ok, "#E0F7FA", "#FEF3C7")
			VAR _Txt = IF(_Ok, "#006064", "#B45309")
			VAR _Flecha = IF(_Ok, "▲", "▼")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P1_KPI3_Dias_Inventario  [Formato: General / Texto]
HTML_P1_KPI3_Dias_Inventario = VAR _DOH = [Ej_Dias_Inventario_DOH]
			VAR _MetaDOH = 57
			VAR _Dif = _DOH - _MetaDOH
			VAR _Ok = _Dif <= 0
			VAR _Borde = IF(_Ok, "#2E7D32", "#F59E0B")
			VAR _Bg = IF(_Ok, "#E6F4EA", "#FEF3C7")
			VAR _Txt = IF(_Ok, "#137333", "#B45309")
			VAR _Flecha = IF(_Ok, "▼", "▲")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFF
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P1_KPI4_Stock_Critico  [Formato: General / Texto]
HTML_P1_KPI4_Stock_Critico = VAR _Crit = [Ej_SKUs_Criticos_Agotados]
			VAR _Alerta = _Crit > 0
			VAR _Borde = IF(_Alerta, "#F59E0B", "#2E7D32")
			VAR _Bg = IF(_Alerta, "#FEF3C7", "#E6F4EA")
			VAR _Txt = IF(_Alerta, "#B45309", "#137333")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border:1px solid #E5E7EB;border-top:5px soli
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P1_KPI5_Riesgo_Vencimiento_15d  [Formato: General / Texto]
HTML_P1_KPI5_Riesgo_Vencimiento_15d = VAR _Riesgo = [Ej_Riesgo_Vencimiento_Total_15d_RD]
			VAR _TextoValor = IF(_Riesgo >= 1000000, "RD$ " & FORMAT(_Riesgo / 1000000, "#,##0.00") & "M", "RD$ " & FORMAT(_Riesgo / 1000, "#,##0") & "K")
			VAR _Alerta = _Riesgo > 0
			VAR _Borde = IF(_Alerta, "#E53935", "#2E7D32")
			VAR _Bg = IF(_Alerta, "#FCE8E6", "#E6F4EA")
			VAR _Txt = IF(_Alerta, "#C5221F", "#137333")
			RETURN
			"<div style='position:fixed;inset:0;
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P2_KPI1_Rotacion_Promedio  [Formato: General / Texto]
HTML_P2_KPI1_Rotacion_Promedio = VAR _Rot = [Ej_Rotacion_Anual]
			VAR _Meta = 6.3
			VAR _Dif = _Rot - _Meta
			VAR _Ok = _Dif >= 0
			VAR _Borde = IF(_Ok, "#00ACC1", "#F59E0B")
			VAR _Bg = IF(_Ok, "#E0F7FA", "#FEF3C7")
			VAR _Txt = IF(_Ok, "#006064", "#B45309")
			VAR _Flecha = IF(_Ok, "▲", "▼")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P2_KPI2_Productos_Clase_A  [Formato: General / Texto]
HTML_P2_KPI2_Productos_Clase_A = VAR _SkusA = [Ej_SKUs_Clase_A]
			VAR _PctCat = [Ej_Pct_Catalogo_Clase_A]
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border:1px solid #E5E7EB;border-top:5px solid #F59E0B;padding:12px 15px;display:flex;flex-direction:column;justify-content:space-between;'>"
			& "<div style='font-size:13px;font-wei
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P2_KPI3_Dias_Cobertura  [Formato: General / Texto]
HTML_P2_KPI3_Dias_Cobertura = VAR _DOH = [Ej_Dias_Inventario_DOH]
			VAR _MetaDOH = 57
			VAR _Dif = _DOH - _MetaDOH
			VAR _Ok = _Dif <= 0
			VAR _Borde = IF(_Ok, "#2E7D32", "#F59E0B")
			VAR _Bg = IF(_Ok, "#E6F4EA", "#FEF3C7")
			VAR _Txt = IF(_Ok, "#137333", "#B45309")
			VAR _Flecha = IF(_Ok, "▼", "▲")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFF
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P2_KPI4_Inventario_Lento  [Formato: General / Texto]
HTML_P2_KPI4_Inventario_Lento = VAR _Lento = [Ej_Inventario_Lento_90d_RD]
			VAR _TextoValor = IF(_Lento >= 1000000, "RD$ " & FORMAT(_Lento / 1000000, "#,##0.00") & "M", "RD$ " & FORMAT(_Lento / 1000, "#,##0") & "K")
			VAR _TieneLento = _Lento > 0
			VAR _Borde = IF(_TieneLento, "#E53935", "#2E7D32")
			VAR _Bg = IF(_TieneLento, "#FCE8E6", "#E6F4EA")
			VAR _Txt = IF(_TieneLento, "#C5221F", "#137333")
			RETURN
			"<div style='position:fixed;inset
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P2_KPI5_Indice_GMROI  [Formato: General / Texto]
HTML_P2_KPI5_Indice_GMROI = VAR _Gmroi = [Ej_Indice_GMROI]
			VAR _Meta = 2.20
			VAR _Dif = _Gmroi - _Meta
			VAR _Ok = _Dif >= 0
			VAR _Borde = IF(_Ok, "#7B1FA2", "#F59E0B")
			VAR _Bg = IF(_Ok, "#F3E5F5", "#FEF3C7")
			VAR _Txt = IF(_Ok, "#4A148C", "#B45309")
			VAR _Flecha = IF(_Ok, "▲", "▼")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;bord
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P3_KPI1_Riesgo_7d  [Formato: General / Texto]
HTML_P3_KPI1_Riesgo_7d = VAR _Riesgo = [Ej_Riesgo_Vencimiento_7d_RD]
			VAR _TextoValor = IF(_Riesgo >= 1000000, "RD$ " & FORMAT(_Riesgo / 1000000, "#,##0.00") & "M", "RD$ " & FORMAT(_Riesgo / 1000, "#,##0") & "K")
			VAR _Alerta = _Riesgo > 0
			VAR _Borde = IF(_Alerta, "#E53935", "#2E7D32")
			VAR _Bg = IF(_Alerta, "#FCE8E6", "#E6F4EA")
			VAR _Txt = IF(_Alerta, "#C5221F", "#137333")
			RETURN
			"<div style='position:fixed;inset:0;width:1
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P3_KPI2_Proximos_Vencer_8_15d  [Formato: General / Texto]
HTML_P3_KPI2_Proximos_Vencer_8_15d = VAR _Riesgo = [Ej_Riesgo_Vencimiento_8_15d_RD]
			VAR _TextoValor = IF(_Riesgo >= 1000000, "RD$ " & FORMAT(_Riesgo / 1000000, "#,##0.00") & "M", "RD$ " & FORMAT(_Riesgo / 1000, "#,##0") & "K")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border:1px solid #E5E7EB;border-top:5px solid #F59E0B;padding:1
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P3_KPI3_Merma_Mes  [Formato: General / Texto]
HTML_P3_KPI3_Merma_Mes = VAR _MermaAct = [Ej_Merma_Mes_Actual_RD]
			VAR _MermaAnt = [Ej_Merma_Mes_Anterior_RD]
			VAR _VarPct = DIVIDE(_MermaAct - _MermaAnt, _MermaAnt, 0)
			VAR _TextoValor = IF(_MermaAct >= 1000000, "RD$ " & FORMAT(_MermaAct / 1000000, "#,##0.00") & "M", "RD$ " & FORMAT(_MermaAct / 1000, "#,##0") & "K")
			VAR _Mejora = _VarPct <= 0
			VAR _Borde = IF(_Mejora, "#2E7D32", "#E53935")
			VAR _Bg = IF(_Mejora, "#E6F4EA", "#FC
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P3_KPI4_Pct_Merma_Ventas  [Formato: General / Texto]
HTML_P3_KPI4_Pct_Merma_Ventas = VAR _Pct = [Ej_Pct_Merma_vs_Ventas]
			VAR _Meta = 0.0175
			VAR _Dif = _Pct - _Meta
			VAR _Ok = _Dif <= 0
			VAR _Borde = IF(_Ok, "#00ACC1", "#E53935")
			VAR _Bg = IF(_Ok, "#E0F7FA", "#FCE8E6")
			VAR _Txt = IF(_Ok, "#006064", "#C5221F")
			VAR _Flecha = IF(_Ok, "▼", "▲")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P3_KPI5_Eficiencia_FEFO  [Formato: General / Texto]
HTML_P3_KPI5_Eficiencia_FEFO = VAR _Ef = [Ej_Eficiencia_FEFO_Pct]
			VAR _Meta = 0.92
			VAR _Dif = _Ef - _Meta
			VAR _Ok = _Dif >= 0
			VAR _Borde = IF(_Ok, "#2E7D32", "#F59E0B")
			VAR _Bg = IF(_Ok, "#E6F4EA", "#FEF3C7")
			VAR _Txt = IF(_Ok, "#137333", "#B45309")
			VAR _Flecha = IF(_Ok, "▲", "▼")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;bor
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

```
</details>

### 📂 05. Tarjetas HTML Content (2 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`HTML_Header_P9`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para P9. |
| **`HTML_Pagina_Autor_JPV`** | `General / Texto` | Componente visual personalizado HTML/CSS/SVG (HTML_Pagina_Autor_JPV) renderizado en `HTML Content`. |

<details><summary>📜 Ver fórmulas DAX de <b>05. Tarjetas HTML Content</b> (2 medidas)</summary>

```dax
-- HTML_Header_P9  [Formato: General / Texto]
HTML_Header_P9 = "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;background:#FFFFFF;border-radius:10px;border:1px solid #E2E8F0;padding:8px 16px;display:flex;align-items:center;justify-content:space-between;font-family:Segoe UI,sans-serif;'>" &
			"<div style='display:flex;align-items:center;gap:12px;'><div style='width:38px;height:38px;border-radius:8px;background:#0F172A;color:#FFFFFF;display:flex;a
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Pagina_Autor_JPV  [Formato: General / Texto]
HTML_Pagina_Autor_JPV = "<style>@keyframes glowJPV{0%{box-shadow:0 0 0 0 rgba(37,99,235,0.65);}50%{box-shadow:0 0 0 6px rgba(37,99,235,0.18);}100%{box-shadow:0 0 0 0 rgba(37,99,235,0.65);}}</style>" &
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:12px;border:1px solid #E2E8F0;padding:16px 20px;display:grid;grid-template-columns:245px 1.1fr
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

```
</details>

### 📂 06. HTML Headers y Tooltips (11 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`HTML_Header_Pagina1`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para Pagina1. |
| **`HTML_Header_Pagina2`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para Pagina2. |
| **`HTML_Header_Pagina3`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para Pagina3. |
| **`HTML_P3_Barras_Caducidad_Categoria`** | `General / Texto` | Componente visual personalizado HTML/CSS/SVG (HTML_P3_Barras_Caducidad_Categoria) renderizado en `HTML Content`. |
| **`HTML_Tooltip_Estatus_Stock`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (Estatus_Stock) con KPIs, tablas y fotos embebidas. |
| **`HTML_Tooltip_Producto_360`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (Producto_360) con KPIs, tablas y fotos embebidas. |
| **`HTML_Tooltip_Categoria`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (Categoria) con KPIs, tablas y fotos embebidas. |
| **`HTML_Tooltip_Merma_Mes`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (Merma_Mes) con KPIs, tablas y fotos embebidas. |
| **`Img_Producto_Base64`** | `General / Texto` | Devuelve la imagen real WebP Base64 (140×140) de cada uno de los 18 SKUs según `Dim_Productos[SKU]`. |
| **`HTML_Tooltip_ABC`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (ABC) con KPIs, tablas y fotos embebidas. |
| **`HTML_Sidebar_Header`** | `General / Texto` | Componente visual personalizado HTML/CSS/SVG (HTML_Sidebar_Header) renderizado en `HTML Content`. |

<details><summary>📜 Ver fórmulas DAX de <b>06. HTML Headers y Tooltips</b> (11 medidas)</summary>

```dax
-- HTML_Header_Pagina1  [Formato: General / Texto]
HTML_Header_Pagina1 = VAR _Fecha = FORMAT([Ej_Fecha_Corte_Actual], "dd/MM/yyyy")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;display:flex;align-items:center;gap:12px;padding:4px 8px;background:transparent;'>"
			& "<div style='width:42px;height:42px;border-radius:10px;background:linear-gradient(135deg,#1E3A8A,#0284C7);display:flex;align-items:center;justify-
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Header_Pagina2  [Formato: General / Texto]
HTML_Header_Pagina2 = VAR _Fecha = FORMAT([Ej_Fecha_Corte_Actual], "dd/MM/yyyy")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;display:flex;align-items:center;gap:12px;padding:4px 8px;background:transparent;'>"
			& "<div style='width:42px;height:42px;border-radius:10px;background:linear-gradient(135deg,#0F766E,#06B6D4);display:flex;align-items:center;justify-
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Header_Pagina3  [Formato: General / Texto]
HTML_Header_Pagina3 = VAR _Fecha = FORMAT([Ej_Fecha_Corte_Actual], "dd/MM/yyyy")
			RETURN
			"<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;display:flex;align-items:center;gap:12px;padding:4px 8px;background:transparent;'>"
			& "<div style='width:42px;height:42px;border-radius:10px;background:linear-gradient(135deg,#B91C1C,#F97316);display:flex;align-items:center;justify-
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P3_Barras_Caducidad_Categoria  [Formato: General / Texto]
HTML_P3_Barras_Caducidad_Categoria = VAR _Cats = FILTER(VALUES(Dim_Productos[Categoria]), CALCULATE([Ej_Riesgo_Vencimiento_0_3d_RD] + [Ej_Riesgo_Vencimiento_4_7d_RD] + [Ej_Riesgo_Vencimiento_8_15d_RD] + [Ej_Riesgo_Vencimiento_16_30d_RD]) > 0)
			VAR _MaxTot = MAXX(_Cats, CALCULATE([Ej_Riesgo_Vencimiento_0_3d_RD] + [Ej_Riesgo_Vencimiento_4_7d_RD] + [Ej_Riesgo_Vencimiento_8_15d_RD] + [Ej_Riesgo_Vencimiento_16_30d_RD]))
			VAR _Filas = CONCATENATEX(
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Tooltip_Estatus_Stock  [Formato: General / Texto]
HTML_Tooltip_Estatus_Stock = VAR _Est = SELECTEDVALUE(Fact_Inventario_Stock[EstatusStock], "Inventario Consolidado")
			VAR _Col = SWITCH(TRUE(), CONTAINSSTRING(_Est, "Óptimo") || CONTAINSSTRING(_Est, "Optimo"), "#059669", CONTAINSSTRING(_Est, "Bajo"), "#D97706", CONTAINSSTRING(_Est, "Crítico") || CONTAINSSTRING(_Est, "Critico") || CONTAINSSTRING(_Est, "Agotado"), "#DC2626", CONTAINSSTRING(_Est, "Sobre"), "#2563EB", "#0D9488")
			VAR _Bg = SWITC
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Tooltip_Producto_360  [Formato: General / Texto]
HTML_Tooltip_Producto_360 = VAR _Prod = SELECTEDVALUE(Dim_Productos[NombreProducto], "Varios Productos")
			VAR _SKU = SELECTEDVALUE(Dim_Productos[SKU], "-")
			VAR _Cat = SELECTEDVALUE(Dim_Productos[Categoria], "-")
			VAR _Sub = SELECTEDVALUE(Dim_Productos[Subcategoria], "-")
			VAR _ABC = SELECTEDVALUE(Dim_Productos[ClasificacionABC], "-")
			VAR _EsPer = SELECTEDVALUE(Dim_Productos[EsPerecedero], 0)
			VAR _Img = [Img_Producto_Base64]
			VA
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Tooltip_Categoria  [Formato: General / Texto]
HTML_Tooltip_Categoria = VAR _Cat = SELECTEDVALUE(Dim_Productos[Categoria], "Todas las Categorías")
			VAR _SKUs = COALESCE([Ej_Total_SKUs_Catalogo], 0)
			VAR _ValRD = "RD$ " & FORMAT(COALESCE([Ej_Valor_Inventario_RD], 0), "#,##0")
			VAR _ConsRD = "RD$ " & FORMAT(COALESCE([Ej_Costo_Ventas_Anual_RD], 0), "#,##0")
			VAR _Margen = FORMAT(COALESCE([Ej_Margen_Bruto_Pct], 0), "0.0%")
			VAR _Rot = FORMAT(COALESCE([Ej_Rotacion_Anual], 0), "0.0")
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Tooltip_Merma_Mes  [Formato: General / Texto]
HTML_Tooltip_Merma_Mes = VAR _Mes = SELECTEDVALUE(Dim_Tiempo[MesNombre], "Acumulado")
			VAR _Anio = SELECTEDVALUE(Dim_Tiempo[Anio], 2026)
			VAR _MV = COALESCE([Ej_Merma_Vencimiento_RD], 0)
			VAR _MD = COALESCE([Ej_Merma_Dano_RD], 0)
			VAR _MT = MAX(1, _MV + _MD)
			VAR _PV = INT(ROUND(DIVIDE(_MV, _MT, 0) * 100, 0))
			VAR _PD = MAX(0, 100 - _PV)
			VAR _PctVentas = FORMAT(COALESCE([Ej_Pct_Merma_vs_Ventas], 0), "0.00%")
			VAR _TopProds =
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- Img_Producto_Base64  [Formato: General / Texto]
Img_Producto_Base64 = -- SWITCH embebido con imágenes reales en Base64 (18 SKUs WebP) --

-- HTML_Tooltip_ABC  [Formato: General / Texto]
HTML_Tooltip_ABC = VAR _Clase = SELECTEDVALUE(Dim_Productos[ClasificacionABC], "Todas")
			VAR _Titulo = SWITCH(_Clase, "A", "🏆 Clase A — Alta Prioridad (80% Valor)", "B", "📦 Clase B — Prioridad Media (15% Valor)", "C", "🧊 Clase C — Baja Prioridad (5% Valor)", "📊 Clasificación ABC Global")
			VAR _Accent = SWITCH(_Clase, "A", "#F59E0B", "B", "#1E88E5", "C", "#475569", "#1E3A8A")
			VAR _BgBadge = SWITCH(_Clase, "A", "#FEF3C7", "B", "#E
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Sidebar_Header  [Formato: General / Texto]
HTML_Sidebar_Header = "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;display:flex;align-items:center;gap:10px;padding:8px 10px;background:transparent;'>"
			& "<div style='width:34px;height:34px;border-radius:9px;background:linear-gradient(135deg,#1E3A8A,#0284C7);display:flex;align-items:center;justify-content:center;color:#FFFFFF;font-weight:800;font-size:13px;flex-shrink:
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

```
</details>

### 📂 07. Sucursales, Gerentes y Rotación (39 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`Stock Disponible Real (Cierre)`** | `#,##0` | Unidades totales disponibles en inventario. |
| **`Stock Físico (Cierre)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Stock Comprometido (Cierre)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Stock Bloqueado Calidad (Cierre)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Stock En Tránsito (Cierre)`** | `#,##0` | Unidades de inventario actualmente en tránsito hacia almacenes/sucursales. |
| **`ERI %`** | `0.0%` | Exactitud de Registro de Inventario (`1 - |Stock Físico - Stock ERP| / Stock ERP`). |
| **`Rotación Inventario (x)`** | `0.0"x"` | Índice de rotación de inventario (`Costo Ventas / Inventario Promedio`) en veces (`x`). |
| **`DOH (Días Inventario)`** | `0.0` | Días de inventario en mano (cobertura estimada según ritmo de consumo). |
| **`GMROI`** | `0.00` | Retorno bruto sobre la inversión en inventario (`Margen Bruto / Inventario Promedio`). |
| **`SKUs en Quiebre ROP`** | `#,##0` | Conteo o porcentaje de SKUs clasificados por estado de inventario (SKUs en Quiebre ROP). |
| **`SKUs Hueso (Dead Stock)`** | `#,##0` | Inventario sin movimiento / Dead Stock según umbral de días (`Param_Dias_Hueso` / >90d). |
| **`Entradas (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Salidas (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Despachos (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Transferencias Enviadas (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Transferencias Recibidas (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Devoluciones Buen Estado (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Devoluciones Avería/Vencido (Und)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Costo Incidencias (RD$)`** | `#,##0` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`Fill Rate %`** | `0.0%` | Porcentaje de pedidos/operaciones despachados completos a tiempo (`CumplioFillRate`). |
| **`Tasa Merma Operativa %`** | `0.0%` | Métrica de merma operativa / por vencimiento o daño (Tasa Merma Operativa %). |
| **`Score Gerencial (0-100)`** | `0.0` | Puntuación compuesta (0–100) ponderando Fill Rate (35%), ERI (25%), Rotación (25%) y Merma (15%). |
| **`Sucursal Gerente`** | `General / Texto` | Nombre de la sucursal asignada al gerente en el contexto actual (`SELECTEDVALUE`). |
| **`Ranking Gerente`** | `0` | Posición jerárquica (`1` a `6`) de cada gerente ordenada por `Score Gerencial (0-100)`. |
| **`Puesto Podio`** | `General / Texto` | Etiqueta visual con medalla/emoji (`🏆🥇 #1` a `🏅 #6`) derivada de `Ranking Gerente`. |
| **`CF_P4_Txt_Podio`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Bg_Podio`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Txt_Score`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Bg_Score`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Txt_Fill`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Bg_Fill`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Txt_ERI`** | `General / Texto` | Exactitud de Registro de Inventario (`1 - |Stock Físico - Stock ERP| / Stock ERP`). |
| **`CF_P4_Bg_ERI`** | `General / Texto` | Exactitud de Registro de Inventario (`1 - |Stock Físico - Stock ERP| / Stock ERP`). |
| **`CF_P4_Txt_Rot`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Bg_Rot`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Txt_GMROI`** | `General / Texto` | Retorno bruto sobre la inversión en inventario (`Margen Bruto / Inventario Promedio`). |
| **`CF_P4_Bg_GMROI`** | `General / Texto` | Retorno bruto sobre la inversión en inventario (`Margen Bruto / Inventario Promedio`). |
| **`CF_P4_Txt_Inc`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |
| **`CF_P4_Bg_Inc`** | `General / Texto` | Medida analítica DAX de la carpeta `07. Sucursales, Gerentes y Rotación`. |

<details><summary>📜 Ver fórmulas DAX de <b>07. Sucursales, Gerentes y Rotación</b> (39 medidas)</summary>

```dax
-- Stock Disponible Real (Cierre)  [Formato: #,##0]
Stock Disponible Real (Cierre) = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			RETURN COALESCE(CALCULATE(SUM(Fact_Snapshots_Inventario[StockDisponibleReal]), Fact_Snapshots_Inventario[FechaKey] = UltFecha), 0)

-- Stock Físico (Cierre)  [Formato: #,##0]
Stock Físico (Cierre) = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			RETURN COALESCE(CALCULATE(SUM(Fact_Snapshots_Inventario[StockFisico]), Fact_Snapshots_Inventario[FechaKey] = UltFecha), 0)

-- Stock Comprometido (Cierre)  [Formato: #,##0]
Stock Comprometido (Cierre) = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			RETURN COALESCE(CALCULATE(SUM(Fact_Snapshots_Inventario[StockComprometido]), Fact_Snapshots_Inventario[FechaKey] = UltFecha), 0)

-- Stock Bloqueado Calidad (Cierre)  [Formato: #,##0]
Stock Bloqueado Calidad (Cierre) = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			RETURN COALESCE(CALCULATE(SUM(Fact_Snapshots_Inventario[StockBloqueadoCalidad]), Fact_Snapshots_Inventario[FechaKey] = UltFecha), 0)

-- Stock En Tránsito (Cierre)  [Formato: #,##0]
Stock En Tránsito (Cierre) = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			RETURN COALESCE(CALCULATE(SUM(Fact_Snapshots_Inventario[StockEnTransito]), Fact_Snapshots_Inventario[FechaKey] = UltFecha), 0)

-- ERI %  [Formato: 0.0%]
ERI % = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			VAR Fis = CALCULATE(SUM(Fact_Snapshots_Inventario[StockFisico]), Fact_Snapshots_Inventario[FechaKey] = UltFecha)
			VAR Teo = CALCULATE(SUM(Fact_Snapshots_Inventario[StockTeoricoERP]), Fact_Snapshots_Inventario[FechaKey] = UltFecha)
			RETURN COALESCE(1 - DIVIDE(ABS(Fis - Teo), Teo, 0), 0)

-- Rotación Inventario (x)  [Formato: 0.0"x"]
Rotación Inventario (x) = VAR COGS = SUM(Fact_Snapshots_Inventario[CostoVentasPeriodo_RD])
			VAR InvProm = AVERAGEX(VALUES(Fact_Snapshots_Inventario[FechaKey]), CALCULATE(SUM(Fact_Snapshots_Inventario[ValorStockDisponible_RD])))
			RETURN COALESCE(DIVIDE(COGS, InvProm, 0), 0)

-- DOH (Días Inventario)  [Formato: 0.0]
DOH (Días Inventario) = VAR Rot = [Rotación Inventario (x)]
			RETURN COALESCE(DIVIDE(365, Rot, 0), 0)

-- GMROI  [Formato: 0.00]
GMROI = VAR Margen = SUM(Fact_Snapshots_Inventario[MargenBrutoPeriodo_RD])
			VAR InvProm = AVERAGEX(VALUES(Fact_Snapshots_Inventario[FechaKey]), CALCULATE(SUM(Fact_Snapshots_Inventario[ValorStockDisponible_RD])))
			RETURN COALESCE(DIVIDE(Margen, InvProm, 0), 0)

-- SKUs en Quiebre ROP  [Formato: #,##0]
SKUs en Quiebre ROP = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			RETURN COALESCE(CALCULATE(SUM(Fact_Snapshots_Inventario[EnQuiebreROP]), Fact_Snapshots_Inventario[FechaKey] = UltFecha), 0)

-- SKUs Hueso (Dead Stock)  [Formato: #,##0]
SKUs Hueso (Dead Stock) = VAR UltFecha = MAX(Fact_Snapshots_Inventario[FechaKey])
			VAR Umbral = SELECTEDVALUE(Param_Dias_Hueso[DiasHueso], 90)
			RETURN COALESCE(CALCULATE(COUNTROWS(Fact_Snapshots_Inventario), Fact_Snapshots_Inventario[FechaKey] = UltFecha, Fact_Snapshots_Inventario[DiasSinMovimiento] >= Umbral, Fact_Snapshots_Inventario[FechaCreacionSKU] < "2026-11-01"), 0)

-- Entradas (Und)  [Formato: #,##0]
Entradas (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Entrada"), 0)

-- Salidas (Und)  [Formato: #,##0]
Salidas (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Salida"), 0)

-- Despachos (Und)  [Formato: #,##0]
Despachos (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Despacho"), 0)

-- Transferencias Enviadas (Und)  [Formato: #,##0]
Transferencias Enviadas (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Transferencia Enviada"), 0)

-- Transferencias Recibidas (Und)  [Formato: #,##0]
Transferencias Recibidas (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Transferencia Recibida", USERELATIONSHIP(Fact_Operaciones_Sucursales[SucursalDestinoKey], Dim_Sucursales[SucursalKey])), 0)

-- Devoluciones Buen Estado (Und)  [Formato: #,##0]
Devoluciones Buen Estado (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Devolución Buen Estado"), 0)

-- Devoluciones Avería/Vencido (Und)  [Formato: #,##0]
Devoluciones Avería/Vencido (Und) = COALESCE(CALCULATE(SUM(Fact_Operaciones_Sucursales[Unidades]), Fact_Operaciones_Sucursales[TipoOperacion] = "Devolución Avería/Vencido"), 0)

-- Costo Incidencias (RD$)  [Formato: #,##0]
Costo Incidencias (RD$) = COALESCE(SUM(Fact_Operaciones_Sucursales[CostoIncidencia_RD]), 0)

-- Fill Rate %  [Formato: 0.0%]
Fill Rate % = COALESCE(DIVIDE(SUM(Fact_Operaciones_Sucursales[CumplioFillRate]), COUNTROWS(Fact_Operaciones_Sucursales), 0), 0)

-- Tasa Merma Operativa %  [Formato: 0.0%]
Tasa Merma Operativa % = COALESCE(DIVIDE(SUM(Fact_Operaciones_Sucursales[CostoIncidencia_RD]), SUM(Fact_Operaciones_Sucursales[ValorOperacion_RD]), 0), 0)

-- Score Gerencial (0-100)  [Formato: 0.0]
Score Gerencial (0-100) = VAR sFill = MIN(1, DIVIDE([Fill Rate %], 0.96, 0)) * 35
			VAR sERI = MIN(1, DIVIDE([ERI %], 0.99, 0)) * 25
			VAR sRot = MIN(1, DIVIDE([Rotación Inventario (x)], 10, 0)) * 25
			VAR sMerma = MAX(0, 1 - DIVIDE([Tasa Merma Operativa %], 0.10, 0)) * 15
			RETURN COALESCE(ROUND(sFill + sERI + sRot + sMerma, 1), 0)

-- Sucursal Gerente  [Formato: General / Texto]
Sucursal Gerente = SELECTEDVALUE(Dim_Sucursales[NombreSucursal], "")

-- Ranking Gerente  [Formato: 0]
Ranking Gerente = IF(
				HASONEVALUE(Dim_Gerentes[NombreGerente]),
				RANKX(
					ALL(Dim_Gerentes[NombreGerente]),
					[Score Gerencial (0-100)],
					,
					DESC,
					DENSE
				)
			)

-- Puesto Podio  [Formato: General / Texto]
Puesto Podio = VAR r = [Ranking Gerente] RETURN IF(ISBLANK(r), BLANK(), SWITCH(r, 1, "🏆🥇 #1", 2, "🥈 #2", 3, "🥉 #3", "🏅 #" & r))

-- CF_P4_Txt_Podio  [Formato: General / Texto]
CF_P4_Txt_Podio = SWITCH([Ranking Gerente], 1, "#854D0E", 2, "#334155", 3, "#9A3412", "#1E3A8A")

-- CF_P4_Bg_Podio  [Formato: General / Texto]
CF_P4_Bg_Podio = SWITCH([Ranking Gerente], 1, "#FEF9C3", 2, "#E2E8F0", 3, "#FFEDD5", "#EFF6FF")

-- CF_P4_Txt_Score  [Formato: General / Texto]
CF_P4_Txt_Score = VAR v = [Score Gerencial (0-100)] RETURN IF(v >= 90, "#065F46", IF(v >= 80, "#92400E", "#991B1B"))

-- CF_P4_Bg_Score  [Formato: General / Texto]
CF_P4_Bg_Score = VAR v = [Score Gerencial (0-100)] RETURN IF(v >= 90, "#DCFCE7", IF(v >= 80, "#FEF3C7", "#FEE2E2"))

-- CF_P4_Txt_Fill  [Formato: General / Texto]
CF_P4_Txt_Fill = VAR v = [Fill Rate %] RETURN IF(v >= 0.95, "#065F46", IF(v >= 0.92, "#92400E", "#991B1B"))

-- CF_P4_Bg_Fill  [Formato: General / Texto]
CF_P4_Bg_Fill = VAR v = [Fill Rate %] RETURN IF(v >= 0.95, "#DCFCE7", IF(v >= 0.92, "#FEF3C7", "#FEE2E2"))

-- CF_P4_Txt_ERI  [Formato: General / Texto]
CF_P4_Txt_ERI = VAR v = [ERI %] RETURN IF(v >= 0.985, "#065F46", IF(v >= 0.975, "#92400E", "#991B1B"))

-- CF_P4_Bg_ERI  [Formato: General / Texto]
CF_P4_Bg_ERI = VAR v = [ERI %] RETURN IF(v >= 0.985, "#DCFCE7", IF(v >= 0.975, "#FEF3C7", "#FEE2E2"))

-- CF_P4_Txt_Rot  [Formato: General / Texto]
CF_P4_Txt_Rot = VAR v = [Rotación Inventario (x)] RETURN IF(v >= 7.5, "#065F46", IF(v >= 6.0, "#92400E", "#991B1B"))

-- CF_P4_Bg_Rot  [Formato: General / Texto]
CF_P4_Bg_Rot = VAR v = [Rotación Inventario (x)] RETURN IF(v >= 7.5, "#DCFCE7", IF(v >= 6.0, "#FEF3C7", "#FEE2E2"))

-- CF_P4_Txt_GMROI  [Formato: General / Texto]
CF_P4_Txt_GMROI = VAR v = [GMROI] RETURN IF(v >= 1.5, "#065F46", IF(v >= 1.0, "#92400E", "#991B1B"))

-- CF_P4_Bg_GMROI  [Formato: General / Texto]
CF_P4_Bg_GMROI = VAR v = [GMROI] RETURN IF(v >= 1.5, "#DCFCE7", IF(v >= 1.0, "#FEF3C7", "#FEE2E2"))

-- CF_P4_Txt_Inc  [Formato: General / Texto]
CF_P4_Txt_Inc = VAR v = [Costo Incidencias (RD$)] RETURN IF(v <= 350000, "#065F46", IF(v <= 650000, "#92400E", "#991B1B"))

-- CF_P4_Bg_Inc  [Formato: General / Texto]
CF_P4_Bg_Inc = VAR v = [Costo Incidencias (RD$)] RETURN IF(v <= 350000, "#DCFCE7", IF(v <= 650000, "#FEF3C7", "#FEE2E2"))

```
</details>

### 📂 08. Terminales Móviles y MDM (17 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`Transacciones Móviles`** | `#,##0` | Medida analítica DAX de la carpeta `08. Terminales Móviles y MDM`. |
| **`Tasa Sincronización %`** | `0.0%` | Porcentaje de transacciones móviles sincronizadas exitosamente sin error. |
| **`Latencia Promedio (s)`** | `0.0"s"` | Tiempo promedio de latencia (en segundos) de transmisión desde terminales móviles. |
| **`Colas Atascadas (>30m)`** | `#,##0` | Cantidad de transacciones con cola de sincronización atascada >30 minutos. |
| **`Alertas Desfase Reloj`** | `#,##0` | Alertas de terminales con desfase de reloj del sistema (requieren NTP). |
| **`Equipos Batería Crítica`** | `#,##0` | Cantidad de terminales móviles operando en nivel de batería crítica. |
| **`Reintentos Eliminados (ETL)`** | `#,##0` | Medida analítica DAX de la carpeta `08. Terminales Móviles y MDM`. |
| **`CF_Txt_EstadoMDM`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para CF_Txt_EstadoMDM. |
| **`CF_Bg_EstadoMDM`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para CF_Bg_EstadoMDM. |
| **`CF_Txt_Bateria`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para CF_Txt_Bateria. |
| **`CF_Bg_Bateria`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para CF_Bg_Bateria. |
| **`CF_Txt_Sync`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para CF_Txt_Sync. |
| **`CF_Bg_Sync`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para CF_Bg_Sync. |
| **`CF_Txt_Colas`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para CF_Txt_Colas. |
| **`CF_Bg_Colas`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para CF_Bg_Colas. |
| **`CF_Txt_Desfase`** | `General / Texto` | Color de fuente hexadecimal condicional (alto contraste WCAG) para CF_Txt_Desfase. |
| **`CF_Bg_Desfase`** | `General / Texto` | Color de fondo hexadecimal condicional (semáforo) para CF_Bg_Desfase. |

<details><summary>📜 Ver fórmulas DAX de <b>08. Terminales Móviles y MDM</b> (17 medidas)</summary>

```dax
-- Transacciones Móviles  [Formato: #,##0]
Transacciones Móviles = COALESCE(COUNTROWS(Fact_Telemetria_Terminales), 0)

-- Tasa Sincronización %  [Formato: 0.0%]
Tasa Sincronización % = COALESCE(DIVIDE(CALCULATE(COUNTROWS(Fact_Telemetria_Terminales), Fact_Telemetria_Terminales[EstadoSync] = "Sincronizado"), COUNTROWS(Fact_Telemetria_Terminales), 0), 0)

-- Latencia Promedio (s)  [Formato: 0.0"s"]
Latencia Promedio (s) = COALESCE(AVERAGE(Fact_Telemetria_Terminales[LatenciaSegundos]), 0)

-- Colas Atascadas (>30m)  [Formato: #,##0]
Colas Atascadas (>30m) = COALESCE(CALCULATE(COUNTROWS(Fact_Telemetria_Terminales), Fact_Telemetria_Terminales[TiempoColaMinutos] > 30), 0)

-- Alertas Desfase Reloj  [Formato: #,##0]
Alertas Desfase Reloj = COALESCE(CALCULATE(COUNTROWS(Fact_Telemetria_Terminales), Fact_Telemetria_Terminales[DesfaseRelojMin] <> 0), 0)

-- Equipos Batería Crítica  [Formato: #,##0]
Equipos Batería Crítica = COALESCE(CALCULATE(COUNTROWS(Dim_Terminales_Moviles), Dim_Terminales_Moviles[BateriaActualPct] < 20), 0)

-- Reintentos Eliminados (ETL)  [Formato: #,##0]
Reintentos Eliminados (ETL) = COALESCE(SUM(Fact_Telemetria_Terminales[ReintentosEliminados]), 0)

-- CF_Txt_EstadoMDM  [Formato: General / Texto]
CF_Txt_EstadoMDM = SWITCH(SELECTEDVALUE(Dim_Terminales_Moviles[EstadoMDM]), "Activo", "#065F46", "Mantenimiento", "#92400E", "#991B1B")

-- CF_Bg_EstadoMDM  [Formato: General / Texto]
CF_Bg_EstadoMDM = SWITCH(SELECTEDVALUE(Dim_Terminales_Moviles[EstadoMDM]), "Activo", "#DCFCE7", "Mantenimiento", "#FEF3C7", "#FEE2E2")

-- CF_Txt_Bateria  [Formato: General / Texto]
CF_Txt_Bateria = VAR b = AVERAGE(Dim_Terminales_Moviles[BateriaActualPct]) RETURN IF(b < 20, "#991B1B", IF(b < 50, "#92400E", "#065F46"))

-- CF_Bg_Bateria  [Formato: General / Texto]
CF_Bg_Bateria = VAR b = AVERAGE(Dim_Terminales_Moviles[BateriaActualPct]) RETURN IF(b < 20, "#FEE2E2", IF(b < 50, "#FEF3C7", "#DCFCE7"))

-- CF_Txt_Sync  [Formato: General / Texto]
CF_Txt_Sync = VAR s = [Tasa Sincronización %] RETURN IF(s < 0.94, "#991B1B", IF(s < 0.97, "#92400E", "#065F46"))

-- CF_Bg_Sync  [Formato: General / Texto]
CF_Bg_Sync = VAR s = [Tasa Sincronización %] RETURN IF(s < 0.94, "#FEE2E2", IF(s < 0.97, "#FEF3C7", "#DCFCE7"))

-- CF_Txt_Colas  [Formato: General / Texto]
CF_Txt_Colas = VAR c = [Colas Atascadas (>30m)] RETURN IF(c >= 3, "#991B1B", IF(c > 0, "#92400E", "#065F46"))

-- CF_Bg_Colas  [Formato: General / Texto]
CF_Bg_Colas = VAR c = [Colas Atascadas (>30m)] RETURN IF(c >= 3, "#FEE2E2", IF(c > 0, "#FEF3C7", "#DCFCE7"))

-- CF_Txt_Desfase  [Formato: General / Texto]
CF_Txt_Desfase = VAR d = [Alertas Desfase Reloj] RETURN IF(d >= 3, "#991B1B", IF(d > 0, "#92400E", "#065F46"))

-- CF_Bg_Desfase  [Formato: General / Texto]
CF_Bg_Desfase = VAR d = [Alertas Desfase Reloj] RETURN IF(d >= 3, "#FEE2E2", IF(d > 0, "#FEF3C7", "#DCFCE7"))

```
</details>

### 📂 09. HTML Content V2 (16 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`HTML_Header_P4`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para P4. |
| **`HTML_Header_P5`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para P5. |
| **`HTML_KPI_P4_1`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P4_1). |
| **`HTML_KPI_P4_2`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P4_2). |
| **`HTML_KPI_P4_3`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P4_3). |
| **`HTML_KPI_P4_4`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P4_4). |
| **`HTML_KPI_P4_5`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P4_5). |
| **`HTML_Podio_Top3_Gerentes`** | `General / Texto` | Componente visual personalizado HTML/CSS/SVG (HTML_Podio_Top3_Gerentes) renderizado en `HTML Content`. |
| **`HTML_KPI_P5_1`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P5_1). |
| **`HTML_KPI_P5_2`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P5_2). |
| **`HTML_KPI_P5_3`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P5_3). |
| **`HTML_KPI_P5_4`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P5_4). |
| **`HTML_KPI_P5_5`** | `General / Texto` | Tarjeta KPI V2 en HTML/CSS con formato condicional dinámico (HTML_KPI_P5_5). |
| **`Img_Gerente_Base64`** | `General / Texto` | Devuelve la fotografía real JPEG Base64 de cada uno de los 6 gerentes según `Dim_Gerentes[FotoURL]`. |
| **`HTML_Tooltip_Gerente_Podio_360`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (Gerente_Podio_360) con KPIs, tablas y fotos embebidas. |
| **`HTML_Tooltip_Sucursal_Salud_360`** | `General / Texto` | Tooltip panorámico HTML/SVG de gran formato (Sucursal_Salud_360) con KPIs, tablas y fotos embebidas. |

<details><summary>📜 Ver fórmulas DAX de <b>09. HTML Content V2</b> (16 medidas)</summary>

```dax
-- HTML_Header_P4  [Formato: General / Texto]
HTML_Header_P4 = "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:transparent;padding:4px 4px;display:flex;flex-direction:column;justify-content:center;'>"
			& "<div style='font-size:17px;font-weight:800;color:#0F172A;letter-spacing:-0.2px;'>🏢 Sucursales, Gerentes y Rotación 360°</div>"
			& "<div style='font-size:10.5px;color:#64748B;margin-top:2px;'>Desempe
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Header_P5  [Formato: General / Texto]
HTML_Header_P5 = "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:transparent;padding:4px 4px;display:flex;flex-direction:column;justify-content:center;'>"
			& "<div style='font-size:17px;font-weight:800;color:#0F172A;letter-spacing:-0.2px;'>📱 Terminales Móviles (MDM) y Trazabilidad</div>"
			& "<div style='font-size:10.5px;color:#64748B;margin-top:2px;'>Hand
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P4_1  [Formato: General / Texto]
HTML_KPI_P4_1 = VAR Val = [Fill Rate %]
			VAR Col = IF(Val >= 0.95, "#10B981", IF(Val >= 0.92, "#F59E0B", "#EF4444"))
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid " & Col & ";padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppe
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P4_2  [Formato: General / Texto]
HTML_KPI_P4_2 = VAR Val = [GMROI]
			VAR Col = IF(Val >= 1.5, "#10B981", "#F59E0B")
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid " & Col & ";padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>💰 GMROI (Retorno Stock)</di
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P4_3  [Formato: General / Texto]
HTML_KPI_P4_3 = VAR Val = [ERI %]
			VAR Col = IF(Val >= 0.985, "#10B981", "#F59E0B")
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid " & Col & ";padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>📋 Exactitud ERI %</div>"
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P4_4  [Formato: General / Texto]
HTML_KPI_P4_4 = VAR Rot = [Rotación Inventario (x)]
			VAR Doh = [DOH (Días Inventario)]
			VAR Umb = SELECTEDVALUE(Param_Dias_Hueso[DiasHueso], 90)
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid #2563EB;padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P4_5  [Formato: General / Texto]
HTML_KPI_P4_5 = VAR Val = [Costo Incidencias (RD$)]
			VAR Mer = [Tasa Merma Operativa %]
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid #DC2626;padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>⚠️ Costo Incidencias</div
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Podio_Top3_Gerentes  [Formato: General / Texto]
HTML_Podio_Top3_Gerentes = VAR Top3 = TOPN(3, ADDCOLUMNS(SUMMARIZE(Dim_Gerentes, Dim_Gerentes[NombreGerente], Dim_Gerentes[FotoURL], Dim_Gerentes[Edad], Dim_Gerentes[Cargo], Dim_Sucursales[NombreSucursal]), "Score", [Score Gerencial (0-100)], "Fill", [Fill Rate %], "Rot", [Rotación Inventario (x)]), [Score], DESC, Dim_Gerentes[NombreGerente], ASC)
			VAR Filas = CONCATENATEX(Top3,
			    VAR rk = RANKX(Top3, [Score], , DESC, DENSE)
			    VAR
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P5_1  [Formato: General / Texto]
HTML_KPI_P5_1 = VAR Val = [Tasa Sincronización %]
			VAR Col = IF(Val >= 0.97, "#10B981", "#F59E0B")
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid " & Col & ";padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>📡 Tasa Sin
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P5_2  [Formato: General / Texto]
HTML_KPI_P5_2 = VAR Val = [Latencia Promedio (s)]
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid #0284C7;padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>⏱️ Latencia Promedio</div>"
			& "<div style='font-size:22px;font
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P5_3  [Formato: General / Texto]
HTML_KPI_P5_3 = VAR Val = [Colas Atascadas (>30m)]
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid #DC2626;padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>🚨 Colas Atascadas (&gt;30m)</div>"
			& "<div style='font-size:2
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P5_4  [Formato: General / Texto]
HTML_KPI_P5_4 = VAR Val = [Alertas Desfase Reloj]
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid #F59E0B;padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>🕒 Desfase Reloj Móvil</div>"
			& "<div style='font-size:22px;fon
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_KPI_P5_5  [Formato: General / Texto]
HTML_KPI_P5_5 = VAR Val = [Equipos Batería Crítica]
			RETURN "<div style='position:fixed;inset:0;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:#FFFFFF;border-radius:10px;border-left:5px solid #7C3AED;padding:10px 14px;box-shadow:0 2px 6px rgba(15,23,42,0.06);'>"
			& "<div style='font-size:10px;font-weight:700;color:#64748B;text-transform:uppercase;'>🔋 Batería Crítica (&lt;20%)</div>"
			& "<div style='font-size:
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- Img_Gerente_Base64  [Formato: General / Texto]
Img_Gerente_Base64 = -- SWITCH embebido con imágenes reales en Base64 (6 Gerentes JPEG) --

-- HTML_Tooltip_Gerente_Podio_360  [Formato: General / Texto]
HTML_Tooltip_Gerente_Podio_360 = VAR Nom = COALESCE(SELECTEDVALUE(Dim_Gerentes[NombreGerente]), FIRSTNONBLANK(Dim_Gerentes[NombreGerente], 1))
			VAR Foto = [Img_Gerente_Base64]
			VAR Edad = COALESCE(SELECTEDVALUE(Dim_Gerentes[Edad]), MIN(Dim_Gerentes[Edad]))
			VAR Exp = COALESCE(SELECTEDVALUE(Dim_Gerentes[AniosExperiencia]), MIN(Dim_Gerentes[AniosExperiencia]))
			VAR Cargo = COALESCE(SELECTEDVALUE(Dim_Gerentes[Cargo]), FIRSTNONBLANK(Dim_Gerentes
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_Tooltip_Sucursal_Salud_360  [Formato: General / Texto]
HTML_Tooltip_Sucursal_Salud_360 = VAR _Inc = SELECTEDVALUE(Fact_Operaciones_Sucursales[TipoIncidencia], "")
			VAR _SyncEst = SELECTEDVALUE(Fact_Telemetria_Terminales[EstadoSync], "")
			VAR _EvMov = SELECTEDVALUE(Fact_Telemetria_Terminales[TipoEvento], "")
			VAR _EsMDM = (_SyncEst <> "" || _EvMov <> "")
			VAR _TopSucTbl = TOPN(1, VALUES(Dim_Sucursales[NombreSucursal]), IF(_EsMDM, COALESCE([Transacciones Móviles], 0), COALESCE([Costo Incidencias (R
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

```
</details>

### 📂 10. Conclusiones y Storytelling (4 medidas)

| Medida | Formato | Descripción Funcional |
| :--- | :---: | :--- |
| **`HTML_Header_P6`** | `General / Texto` | Encabezado ejecutivo HTML/CSS dinámico con gradiente corporativo y fecha de corte para P6. |
| **`HTML_P6_KPIs_Verticales`** | `General / Texto` | Tarjeta KPI interactiva en HTML/CSS con semáforo condicional para HTML_P6_KPIs_Verticales. |
| **`HTML_P6_Storytelling_Hallazgos`** | `General / Texto` | Componente visual personalizado HTML/CSS/SVG (HTML_P6_Storytelling_Hallazgos) renderizado en `HTML Content`. |
| **`HTML_P6_Plan_Accion_Urgente`** | `General / Texto` | Componente visual personalizado HTML/CSS/SVG (HTML_P6_Plan_Accion_Urgente) renderizado en `HTML Content`. |

<details><summary>📜 Ver fórmulas DAX de <b>10. Conclusiones y Storytelling</b> (4 medidas)</summary>

```dax
-- HTML_Header_P6  [Formato: General / Texto]
HTML_Header_P6 = VAR _Fecha = FORMAT([Ej_Fecha_Corte_Actual], "dd/MM/yyyy")
			RETURN "<div style='position:fixed;inset:0;width:100%;height:100%;box-sizing:border-box;font-family:Segoe UI,sans-serif;background:linear-gradient(90deg,#0F172A 0%,#1E3A8A 55%,#0F766E 100%);color:#FFFFFF;padding:10px 22px;display:flex;justify-content:space-between;align-items:center;border-radius:10px;border-bottom:3px solid #14B8A6;'>"
			& "<div><div sty
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P6_KPIs_Verticales  [Formato: General / Texto]
HTML_P6_KPIs_Verticales = VAR _Val = "RD$ " & FORMAT(COALESCE([Ej_Valor_Inventario_RD], 0), "#,##0")
			VAR _Riesgo = COALESCE([Ej_Riesgo_Vencimiento_Total_15d_RD], 0)
			VAR _RiesgoTxt = "RD$ " & FORMAT(_Riesgo, "#,##0")
			VAR _RiesgoCol = IF(_Riesgo > 1000000, "#DC2626", IF(_Riesgo > 400000, "#D97706", "#059669"))
			VAR _Merma = COALESCE([Ej_Merma_Total_RD], 0)
			VAR _MermaPct = COALESCE([Ej_Pct_Merma_vs_Ventas], 0)
			VAR _MermaCol = IF
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P6_Storytelling_Hallazgos  [Formato: General / Texto]
HTML_P6_Storytelling_Hallazgos = VAR _TopGer = CONCATENATEX(TOPN(1, VALUES(Dim_Gerentes[NombreGerente]), [Score Gerencial (0-100)], DESC), Dim_Gerentes[NombreGerente], "")
			VAR _TopScore = MAXX(VALUES(Dim_Gerentes[NombreGerente]), [Score Gerencial (0-100)])
			VAR _SucInc = CONCATENATEX(TOPN(1, VALUES(Dim_Sucursales[NombreSucursal]), [Costo Incidencias (RD$)], DESC), Dim_Sucursales[NombreSucursal], "")
			VAR _ValInc = MAXX(VALUES(Dim_Sucursales[N
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

-- HTML_P6_Plan_Accion_Urgente  [Formato: General / Texto]
HTML_P6_Plan_Accion_Urgente = VAR _R7 = "RD$ " & FORMAT(COALESCE([Ej_Riesgo_Vencimiento_7d_RD], 0), "#,##0")
			VAR _Quiebres = FORMAT(COALESCE([SKUs en Quiebre ROP], 0), "#,##0") & " SKUs"
			VAR _Inc = "RD$ " & FORMAT(COALESCE([Costo Incidencias (RD$)], 0), "#,##0")
			VAR _Huesos = FORMAT(COALESCE([SKUs Hueso (Dead Stock)], 0), "#,##0") & " SKUs"
			VAR _Colas = FORMAT(COALESCE([Colas Atascadas (>30m)], 0), "#,##0") & " colas"
			RETURN "<div
-- ... (ver definición completa en Inv_PBIP/Inv.SemanticModel/definition/tables/_Medidas.tmdl)

```
</details>

---

## ⚙️ 6. Guía Rápida de Uso y Publicación

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/JUANCITOPENA/DASHBOARD-GESTION-ALMACEN-INVENTARIOS-POWERBI.git
   ```
2. **Abrir en Power BI Desktop:**
   - Abre `Inv_PBIP/Inv.pbip` (abre automáticamente en `🏠 0. Portada`).
   - Si cambias la carpeta local, actualiza el parámetro `OrigenExcel` en *Transformar datos → Editar parámetros* apuntando a `DW_Inventario_Perecederos.xlsx` y haz clic en **Actualizar**.
3. **Publicar en Power BI Service:**
   - Todas las imágenes (18 productos + 6 gerentes) viven en Base64 dentro del modelo (`Img_Producto_Base64` e `Img_Gerente_Base64`), garantizando carga instantánea sin bloqueos ni enlaces rotos.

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
