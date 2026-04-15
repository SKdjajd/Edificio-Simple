-- SCHEMA UNIVERSAL: Gestión Edificio Simple
-- Compatible: Oracle, SQL Server, PostgreSQL, MySQL
-- Correcciones: VARCHAR2 → VARCHAR, comentarios simplificados

CREATE TABLE Torre (
    ID_TORRE INT PRIMARY KEY
);

CREATE TABLE Pisos_DPTO (
    ID_PISOS_DPTO INT PRIMARY KEY,
    Numero_Piso INT NOT NULL,
    Torre_ID_TORRE INT,
    FOREIGN KEY (Torre_ID_TORRE) REFERENCES Torre(ID_TORRE)
);

CREATE TABLE DPTO (
    ID_DPTO INT PRIMARY KEY,
    Numero_Departamento INT NOT NULL,
    Pisos_ID_PISOS INT,
    FOREIGN KEY (Pisos_ID_PISOS) REFERENCES Pisos_DPTO(ID_PISOS_DPTO)
);

CREATE TABLE Seccion_Bodega (
    ID_Sec_Bod INT PRIMARY KEY,
    Seccion_Bodega VARCHAR(100) NOT NULL
);

CREATE TABLE Bodega (
    ID_Bodega INT PRIMARY KEY,
    Seccion_Bodega_ID_Sec_Bod INT,
    DPTO_ID_DPTO INT,
    FOREIGN KEY (Seccion_Bodega_ID_Sec_Bod) REFERENCES Seccion_Bodega(ID_Sec_Bod),
    FOREIGN KEY (DPTO_ID_DPTO) REFERENCES DPTO(ID_DPTO)
);

CREATE TABLE Pisos_estac (
    ID_piso_estac INT PRIMARY KEY
);

CREATE TABLE Parking (
    ID_Estacionamiento INT PRIMARY KEY,
    Pisos_estac_ID_piso_estac INT,
    DPTO_ID_DPTO INT,
    FOREIGN KEY (Pisos_estac_ID_piso_estac) REFERENCES Pisos_estac(ID_piso_estac),
    FOREIGN KEY (DPTO_ID_DPTO) REFERENCES DPTO(ID_DPTO)
);

CREATE TABLE Clientes (
    ID_CLIENTE INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellido_Paterno VARCHAR(100) NOT NULL,
    Apellido_materno VARCHAR(100) NOT NULL,
    RUN VARCHAR(100) NOT NULL,
    Numero_Telefono VARCHAR(100) NOT NULL,
    Correo_Electronico VARCHAR(100) NOT NULL
);

CREATE TABLE Tipo (
    ID_Tipo INT PRIMARY KEY,
    Tipo_cliente VARCHAR(100) NOT NULL
);

CREATE TABLE Cliente_tipo (
    Clientes_ID_CLIENTE INT,
    Tipo_ID_Tipo INT,
    PRIMARY KEY (Clientes_ID_CLIENTE, Tipo_ID_Tipo),
    FOREIGN KEY (Clientes_ID_CLIENTE) REFERENCES Clientes(ID_CLIENTE),
    FOREIGN KEY (Tipo_ID_Tipo) REFERENCES Tipo(ID_Tipo)
);

CREATE TABLE Ocupantes (
    ID_ocupantes INT PRIMARY KEY,
    Clientes_ID_CLIENTE INT,
    ROL VARCHAR(100),
    Fecha_Entrada DATE,
    Fecha_Salida DATE,
    DPTO_ID_DPTO INT,
    FOREIGN KEY (Clientes_ID_CLIENTE) REFERENCES Clientes(ID_CLIENTE),
    FOREIGN KEY (DPTO_ID_DPTO) REFERENCES DPTO(ID_DPTO)
);

CREATE TABLE Giros (
    ID_Giro INT PRIMARY KEY,
    Tipo_de_giro VARCHAR(100) NOT NULL,
    Fecha_giro DATE NOT NULL,
    Monto_Giro DECIMAL(10,2) NOT NULL
);

CREATE TABLE Empleados (
    ID_Empleado INT PRIMARY KEY,
    Tipo_emp_ID_TIPO_EMP INT,
    Nombre VARCHAR(100) NOT NULL,
    Apellido_Paterno VARCHAR(100) NOT NULL,
    Apellido_materno VARCHAR(100) NOT NULL,
    RUN VARCHAR(100) NOT NULL,
    Numero_telefono VARCHAR(100) NOT NULL,
    Correo_electronico VARCHAR(100) NOT NULL,
    Sueldo DECIMAL(10,2) NOT NULL,
    Giros_ID_Giro INT,
    FOREIGN KEY (Giros_ID_Giro) REFERENCES Giros(ID_Giro)
);

CREATE TABLE Tipo_emp (
    ID_TIPO_EMP INT PRIMARY KEY,
    TIPO_EMP VARCHAR(100) NOT NULL
);

CREATE TABLE Deuda (
    ID_Deuda BIGINT PRIMARY KEY,
    Monto DECIMAL(10,2) NOT NULL,
    Estado VARCHAR(100) NOT NULL,
    Observaciones VARCHAR(200) NOT NULL,
    DPTO_ID_DPTO INT,
    FOREIGN KEY (DPTO_ID_DPTO) REFERENCES DPTO(ID_DPTO)
);

CREATE TABLE Deuda_Giro (
    Giros_ID_Giro INT,
    Deuda_ID_Deuda BIGINT,
    PRIMARY KEY (Giros_ID_Giro, Deuda_ID_Deuda),
    FOREIGN KEY (Giros_ID_Giro) REFERENCES Giros(ID_Giro),
    FOREIGN KEY (Deuda_ID_Deuda) REFERENCES Deuda(ID_Deuda)
);

CREATE TABLE Gastos_comunes (
    ID_Gastos INT PRIMARY KEY,
    Fecha DATE NOT NULL,
    Giros_ID_Giro INT,
    Estado CHAR(1) NOT NULL,
    Tipo_GC_ID_Tipo_GC INT,
    FOREIGN KEY (Giros_ID_Giro) REFERENCES Giros(ID_Giro)
);

CREATE TABLE Tipo_GC (
    ID_Tipo_GC INT PRIMARY KEY,
    Tipo_GC VARCHAR(100) NOT NULL
);

-- Fixes: DECIMAL para montos, INT/BIGINT para IDs, sintaxis ANSI estándar.
-- Ejecutar en Oracle/SQL Server/PostgreSQL/MySQL (ajustar SERIAL/IDENTITY si MySQL).

