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

## 📖 1. Resumen Ejecutivo del Proyecto

**Gestión de Inventario y Perecederos 360°** es una plataforma analítica End-to-End construida bajo arquitectura modular **Power BI Project (`PBIP` / `PBIR` / `TMDL`)**, diseñada para resolver el control integral de inventario, rotación ABC, vencimientos FEFO, desempeño gerencial por sucursal y telemetría de terminales móviles (MDM) en **Pesos Dominicanos (`RD$`)**.

- **Modelo Semántico:** Constelación de **5 tablas de hechos**, **7 dimensiones**, **1 parámetro dinámico (`Param_Dias_Hueso`)** y **155 medidas DAX/HTML**.
- **Navegación Unificada:** **Portada por defecto (`p0_portada`)** con **7 accesos directos** + **Sidebar lateral sincronizado** con resaltado activo en todas las páginas (`1..6` + `7. Autor`).
- **Visualización Avanzada:** **7 Tooltips Panorámicos HTML/SVG** con **18 fotos reales de productos** (`Img_Producto_Base64`) y **6 fotos reales de gerentes** (`Img_Gerente_Base64`) embebidas en Base64 (100% offline, cero dependencias externas).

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

## ⚙️ 5. Guía Rápida de Uso y Publicación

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
