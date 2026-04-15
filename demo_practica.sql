-- DEMO PRÁCTICA: Edificio Simple
-- INSERTs, ejemplos triggers simulados (ANSI), queries verificación

-- 1. Datos Maestros (IDs manuales para portabilidad)
INSERT INTO Torre VALUES (1), (2);  -- Torres A, B
INSERT INTO Pisos_DPTO VALUES (1, 1, 1), (2, 2, 1), (3, 1, 2);  -- Pisos
INSERT INTO DPTO VALUES (1, 101, 1), (2, 102, 1), (3, 201, 2);  -- Dptos

INSERT INTO Seccion_Bodega VALUES (1, 'Bodega A'), (2, 'Bodega B');
INSERT INTO Bodega VALUES (1, 1, 1), (2, 2, 2);  -- Bodegas por dpto

INSERT INTO Tipo VALUES (1, 'Propietario'), (2, 'Arrendatario');
INSERT INTO Clientes VALUES 
(1, 'Juan', 'Pérez', 'Gómez', '12345678-9', '912345678', 'juan@email.com'),
(2, 'María', 'López', 'Rojas', '98765432-1', '998765432', 'maria@email.com');

INSERT INTO Cliente_tipo VALUES (1,1), (2,2);

INSERT INTO Ocupantes VALUES 
(1, 1, 'Propietario', '2023-01-01', NULL, 1),
(2, 2, 'Arrendatario', '2023-06-01', NULL, 2);

INSERT INTO Tipo_emp VALUES (1, 'Administrador'), (2, 'Portero');
INSERT INTO Giros VALUES 
(1, 'Pago Sueldo', '2024-01-15', 500000.00),
(2, 'Pago Sueldo', '2024-02-15', 450000.00);

INSERT INTO Empleados VALUES 
(1, 1, 'Carlos', 'García', 'López', '11111111-1', '911111111', 'carlos@email.com', 800000.00, 1);

INSERT INTO Deuda VALUES 
(1, 150000.00, 'Pendiente', 'Gastos comunes atrasados', 1),
(2, 200000.00, 'Pagada', 'Deuda enero', 2);

INSERT INTO Deuda_Giro VALUES (1,1), (2,2);

INSERT INTO Tipo_GC VALUES (1, 'Luz'), (2, 'Agua');
INSERT INTO Gastos_comunes VALUES 
(1, '2024-01-20', 1, 'P', 1),
(2, '2024-02-20', 2, 'P', 2);

-- 2. Trigger Simulado (ANSI - usar BEFORE INSERT en DB real)
-- Ejemplo: Auto-asignar deuda si ocupante nuevo sin giro
-- En Oracle/SQL Server: CREATE TRIGGER...

-- 3. QUERIES PRÁCTICAS (Ver efectos)
SELECT 'Dptos Ocupados' AS Demo, COUNT(*) FROM Ocupantes;
SELECT d.Numero_Departamento, SUM(de.Monto) AS Total_Deuda 
FROM DPTO d LEFT JOIN Deuda de ON d.ID_DPTO = de.DPTO_ID_DPTO GROUP BY d.Numero_Departamento;
SELECT e.Nombre, g.Monto_Giro FROM Empleados e JOIN Giros g ON e.Giros_ID_Giro = g.ID_Giro;
SELECT 'Gastos Comunes Pendientes' AS Estado, COUNT(*) FROM Gastos_comunes WHERE Estado = 'P';

-- Demo INSERT nuevo: Nuevo ocupante + deuda auto (simular trigger)
INSERT INTO Ocupantes (ID_ocupantes, Clientes_ID_CLIENTE, ROL, Fecha_Entrada, DPTO_ID_DPTO) 
VALUES (3, 1, 'Familiar', '2024-03-01', 3);
-- Simular trigger: INSERT INTO Deuda (ID_Deuda, Monto, Estado, Observaciones, DPTO_ID_DPTO) VALUES (3, 50000, 'Pendiente', 'Auto-generada', 3);

SELECT 'INSERT Nuevo Verificado' AS Resultado, COUNT(*) FROM Ocupantes;

