# 🏢 Gestión de Edificio Simple

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Oracle](https://img.shields.io/badge/DB-Oracle%20|%20SQL%20Server%20|%20PG-red.svg)]()

## 📋 Descripción
Sistema completo de gestión para edificio residencial. Modela torres, pisos, departamentos, ocupantes, empleados, giros, deudas, bodegas, parking y gastos comunes.

**Tablas Principales**:
- `DPTO`, `Ocupantes`, `Clientes`, `Deuda`, `Giros`, `Empleados`, `Bodega`, `Parking`, `Gastos_comunes`.

## 🚀 Requisitos
- Base de datos: **Oracle 11g+**, **SQL Server**, **PostgreSQL 12+**, **MySQL 8+**.
- Cliente SQL: SQL*Plus, sqlcmd, psql.

## 📖 Instrucciones Paso a Paso

### 1. Crear Esquema (DDL Portable)
```bash
# Oracle/SQL Server/PostgreSQL
sqlplus user/pass@host @schema_universal.sql
# SQL Server: sqlcmd -S server -U user -P pass -i schema_universal.sql
# PostgreSQL: psql -U user -d db -f schema_universal.sql
```

### 2. Ejecutar Demo Práctica
```bash
sqlplus user/pass@host @demo_practica.sql
```
**Verás**:
- 10+ INSERTs (dptos, clientes, deudas, giros).
- Queries que muestran relaciones (deudas por dpto, ocupantes).

### 3. Verificar Funcionalidad
```sql
-- Ejemplo práctica
SELECT d.Numero_Departamento, COUNT(o.ID_ocupantes) AS Ocupantes, COALESCE(SUM(de.Monto), 0) AS Deuda_Total
FROM DPTO d 
LEFT JOIN Ocupantes o ON d.ID_DPTO = o.DPTO_ID_DPTO 
LEFT JOIN Deuda de ON d.ID_DPTO = de.DPTO_ID_DPTO 
GROUP BY d.Numero_Departamento;
```

### 4. Agregar Datos Reales
- Usa `INSERT` en `Clientes`, `Ocupantes`, `Deuda`.
- Simula triggers para auto-deudas.

## 🛠️ Mejoras Sugeridas
- Agregar **IDENTITY** en PKs (SQL Server/PG).
- Triggers: Auto-deuda en nuevo ocupante.
- Views: `vw_Deudas_Pendientes`.

## 📊 Diagrama ER Interactivo
Abre [`diagrama_relaciones.html`](diagrama_relaciones.html) en navegador:

**HTML completo con Mermaid.js** (zoom/export PNG).


## 🤝 Contribuir
1. Fork repo.
2. Crear branch `feature/nueva-tabla`.
3. PR.


