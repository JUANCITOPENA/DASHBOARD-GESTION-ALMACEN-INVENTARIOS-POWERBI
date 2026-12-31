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

## 📖 1. Introducción y Alcance Enterprise (V3)

**Gestión de Inventario y Perecederos 360°** es una solución integral de **Business Intelligence (BI)** construida bajo arquitectura modular **Power BI Project (`PBIP` + `PBIR` + `TMDL`)**, orientada al control financiero, logístico, sanitario (FEFO), gerencial y de flota móvil (MDM) en **Pesos Dominicanos (`RD$`)**.

- **Modelo Semántico (Constelación de Hechos):** **5 tablas de hechos**, **7 dimensiones**, **1 tabla de parámetros (`Param_Dias_Hueso`)** y **155 medidas DAX/HTML** blindadas contra `BLANK`.
- **15 páginas en total:** **8 páginas principales** (Portada por defecto con 7 accesos + 6 módulos ejecutivos + Página 7 de Autor) y **7 Tooltips Panorámicos HTML/SVG** con **18 fotos reales de productos** y **6 fotos reales de gerentes** embebidas en Base64 (100% offline, carga instantánea).
- **Documentación Ejecutiva:** Informe completo de **40 Preguntas de Negocio BI** en Word y PDF (`docs/40_Preguntas_Negocio_BI_Inventario_Almacen_360.docx/.pdf`).

---

## 🗄️ 2. Diagrama de Base de Datos y Modelo Semántico

<div align="center">
  <img src="assets/DIAGRAMA_DB.png" alt="Diagrama de Base de Datos DW Inventario Perecederos" width="100%" style="border-radius: 12px;" />
</div>

| Tabla | Tipo | Filas | Descripción |
| :--- | :---: | :---: | :--- |
| `Fact_Inventario_Stock` | Hechos | 162 | Stock actual, en tránsito, consumo diario, valor costo/venta, `EstatusStock` y `VentanaCaducidad`. |
| `Fact_Movimientos_Merma` | Hechos | 2,232 | Histórico anual de Ventas, Merma por Vencimiento y Merma por Daño (`RD$` y unidades). |
| `Fact_Snapshots_Inventario` | Hechos | 2,592 | Cierres diarios de stock físico/comprometido/bloqueado/ERP, clasificación XYZ, quiebres ROP y Dead Stock. |
| `Fact_Operaciones_Sucursales` | Hechos | 1,800 | Entradas, salidas, despachos, transferencias inter-sucursal, devoluciones, incidencias y `CumplioFillRate`. |
| `Fact_Telemetria_Terminales` | Hechos | 1,200 | Transacciones móviles, estado de sincronización, latencia, colas >30m, desfase de reloj y batería. |
| `Dim_Productos` | Dimensión | 18 | Catálogo de 18 SKUs (13 perecederos, 5 secos), categoría, ABC, costos, precios, `PuntoReorden` y `StockMaximo`. |
| `Dim_Lotes` | Dimensión | 54 | 3 lotes por SKU con `FechaIngreso` y `FechaVencimiento` para control FEFO. |
| `Dim_Sucursales` | Dimensión | 6 | Centros de distribución, hubs y tiendas por provincia y zona. |
| `Dim_Gerentes` | Dimensión | 6 | 6 gerentes responsables por sucursal con metas de Fill Rate, ERI, Rotación y `FotoURL`. |
| `Dim_Terminales_Moviles` | Dimensión | 18 | Flota de terminales móviles, hardware, escáner, impresora, versión App y estado MDM. |
| `Dim_Asignacion_Equipos` | Dimensión | 24 | Historial y asignaciones activas de equipos por ruta/usuario. |
| `Dim_Tiempo` | Dimensión | 730 | Calendario completo 2025–2026 con orden cronológico. |
| `_Medidas` | Medidas | 155 | 10 carpetas temáticas con KPIs DAX, formatos condicionales y componentes `HTML Content`. |

---

## 📊 3. Mapa Completo de las 8 Páginas + Menú de Navegación Unificado

Todas las páginas operan en lienzo **`1440 × 810 px`** sin scroll, con **Sidebar lateral sincronizado** (resaltado activo azul marino por página) y **Portada (`p0_portada`) como página de inicio por defecto**:

| # | Página | Propósito y Visuales Clave |
| :-: | :--- | :--- |
| **0** | **🏠 0. Portada** *(Default)* | Portada ejecutiva con **7 botones de navegación directa** hacia todas las páginas del dashboard (`1..6` + `7. Acerca del Autor`). |
| **1** | **📦 1. Resumen y Stock** | 5 KPIs HTML, gráfico combinado Valor vs. Rotación por Categoría, gráfico circular de `EstatusStock` con **Tooltip `TT_Estatus_Stock_360`** (foto grande `136×136` + tabla Top 4) y tabla detallada por SKU. |
| **2** | **🔄 2. Rotación y ABC** | 5 KPIs HTML, Pareto ABC (`80/15/5`), Matriz de Dispersión *Margen vs. Rotación* y tabla ABC/DOH con formato condicional. |
| **3** | **🍎 3. Perecederos y Merma** | 5 KPIs HTML, gráfico HTML de ventanas de caducidad FEFO (`0–3d`, `4–7d`, `8–15d`, `16–30d`), evolución mensual de merma y tabla FEFO por lote. |
| **4** | **🏢 4. Sucursales y Gerentes** | 5 KPIs HTML, **Podio Top 3 Gerentes** con fotos reales Base64, operaciones por sucursal, incidencias y **Tabla de Ranking Gerencial** (6 filas únicas ordenadas por Score DESC, encabezados de 1 línea, 0 scroll) con **Tooltip `TT_Gerente_Podio_360`**. |
| **5** | **📱 5. Terminales y MDM** | 5 KPIs HTML, sincronización por estado (`EstadoSync`), latencia por evento (`TipoEvento`) y tabla MDM por terminal con **Tooltip `TT_Sucursal_Salud_360`**. |
| **6** | **📋 6. Conclusiones y Acción** | **Panel lateral de 6 KPIs verticales 360°**, **4 tarjetas Storytelling de Hallazgos Críticos** (`🚨 URGENTE`, `⚠️ ATENCIÓN`, `✅ FORTALEZA`, `📡 MDM`) y **Matriz de Decisiones y Plan de Acción Urgente (P0 / P1 / P2)** con métricas reales en vivo y plazos (`24–48h` a `15 días`). |
| **7** | **👤 7. Autor** | Perfil profesional del autor, arquitectura, redes sociales y créditos oficiales. |

---

## ⚡ 4. Resultados Clave y Plan de Acción Urgente (Página 6)

| Prioridad | Frente / Área | Decisión y Acción Inmediata | Plazo |
| :-: | :--- | :--- | :-: |
| **🚨 P0** | **🍎 Perecederos FEFO** | Activar despacho FEFO obligatorio y liquidación táctica (`20–30%`) en lotes con vencimiento `0–7d`. | `24–48h` |
| **🔥 P0** | **📦 Reposición ROP** | Ejecutar transferencias inter-sucursal desde CD Principal para cubrir quiebres en SKUs Clase A. | `48h` |
| **⚠️ P1** | **🏢 Control Incidencias** | Auditar causas raíz de averías/devoluciones en la sucursal de mayor impacto y reforzar recepción. | `7 días` |
| **📡 P1** | **📱 Flota MDM / Sync** | Sincronizar NTP (desfase de reloj), purgar colas `>30m` y reemplazar baterías críticas en ruta. | `5 días` |
| **🦴 P2** | **🔄 Capital / Dead Stock** | Lanzar bundles promocionales y redistribución de inventario lento (`>90d`) para liberar caja. | `15 días` |

---

## 🧮 5. Catálogo de Medidas DAX (155 Medidas en 10 Carpetas)

- **`01. Inventario y Stock`**: `Ej_Valor_Inventario_RD`, `Ej_Valor_Venta_Potencial_RD`, `Ej_Unidades_Stock`, `Ej_Unidades_En_Transito`, `Ej_SKUs_Optimos`, `Ej_SKUs_Criticos_Agotados`, etc.
- **`02. Rotación y ABC`**: `Ej_Rotacion_Anual`, `Ej_Dias_Inventario_DOH`, `Ej_Indice_GMROI`, `Ej_Pareto_Acumulado_Pct`, `Ej_Inventario_Lento_90d_RD`.
- **`03. Perecederos y Merma`**: `Ej_Dias_Para_Vencer`, `Ej_Riesgo_Vencimiento_7d_RD`, `Ej_Riesgo_Vencimiento_Total_15d_RD`, `Ej_Merma_Total_RD`, `Ej_Eficiencia_FEFO_Pct`.
- **`06. HTML Headers y Tooltips`**: `Img_Producto_Base64` (18 SKUs WebP optimizados), `HTML_Tooltip_Producto_360`, `HTML_Tooltip_Categoria`, `HTML_Tooltip_ABC`, `HTML_Tooltip_Merma_Mes`, `HTML_Tooltip_Estatus_Stock`.
- **`07. Sucursales, Gerentes y Rotación`**: `Sucursal Gerente`, `Ranking Gerente`, `Puesto Podio`, `Score Gerencial (0-100)`, `Fill Rate %`, `ERI %`, `GMROI`, `SKUs en Quiebre ROP`, `SKUs Hueso (Dead Stock)`.
- **`08. Terminales Móviles y MDM`**: `Transacciones Móviles`, `Tasa Sincronización %`, `Latencia Promedio (s)`, `Colas Atascadas (>30m)`, `Alertas Desfase Reloj`, `Equipos Batería Crítica` + formatos condicionales `CF_*`.
- **`09. HTML Content V2`**: `Img_Gerente_Base64` (6 fotos reales Base64), `HTML_Podio_Top3_Gerentes`, `HTML_Tooltip_Gerente_Podio_360`, `HTML_Tooltip_Sucursal_Salud_360`.
- **`10. Conclusiones y Storytelling`**: `HTML_Header_P6`, `HTML_P6_KPIs_Verticales`, `HTML_P6_Storytelling_Hallazgos`, `HTML_P6_Plan_Accion_Urgente`.

---

## 📸 6. Galería de Capturas del Dashboard y Tooltips Panorámicos

### Vistas Principales y Módulos
| | |
| :---: | :---: |
| ![Vista 1](assets/Screenshot_1.png) | ![Vista 2](assets/Screenshot_2.png) |
| ![Vista 3](assets/Screenshot_3.png) | ![Vista 4](assets/Screenshot_4.png) |
| ![Vista 5](assets/Screenshot_5.png) | ![Vista 6](assets/Screenshot_6.png) |
| ![Vista 7](assets/Screenshot_7.png) | ![Vista 8](assets/Screenshot_8.png) |
| ![Vista 9](assets/Screenshot_9.png) | ![Vista 10](assets/Screenshot_10.png) |
| ![Vista 11](assets/Screenshot_11.png) | ![Vista 12](assets/Screenshot_12.png) |

### Tooltips Panorámicos HTML/SVG (`780×540` / `880×580` / `940×640`)
| | |
| :---: | :---: |
| ![Tooltip Producto 360](docs/capturas/tt_01_producto_360.png) | ![Tooltip Categoría](docs/capturas/tt_02_categoria_detalle.png) |
| ![Tooltip ABC](docs/capturas/tt_03_abc_impacto.png) | ![Tooltip Merma Mensual](docs/capturas/tt_04_merma_mensual.png) |

---

## ⚙️ 7. Guía Rápida de Uso y Publicación

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/JUANCITOPENA/DASHBOARD-GESTION-ALMACEN-INVENTARIOS-POWERBI.git
   ```
2. **Abrir en Power BI Desktop:**
   - Abre `Inv_PBIP/Inv.pbip`.
   - Si cambias la carpeta, actualiza el parámetro `OrigenExcel` en *Transformar datos → Editar parámetros* apuntando a `DW_Inventario_Perecederos.xlsx` y haz clic en **Actualizar**.
3. **Publicar en Power BI Service:**
   - Todas las imágenes (18 productos + 6 gerentes) están embebidas en Base64 dentro del modelo, garantizando carga 100% offline/online sin enlaces rotos.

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
