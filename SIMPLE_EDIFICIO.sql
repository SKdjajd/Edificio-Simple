-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2026-04-15 15:16:54 CLT
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE Bodega 
    ( 
     ID_Bodega                 NUMBER (10)  NOT NULL , 
     Seccion_Bodega_ID_Sec_Bod NUMBER (10)  NOT NULL , 
     DPTO_ID_DPTO              NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Bodega 
    ADD CONSTRAINT Bodega_PK PRIMARY KEY ( ID_Bodega ) ;

CREATE TABLE Cliente_tipo 
    ( 
     Clientes_ID_CLIENTE NUMBER (10)  NOT NULL , 
     Tipo_ID_Tipo        NUMBER (10)  NOT NULL 
    ) 
;

CREATE TABLE Clientes 
    ( 
     ID_CLIENTE         NUMBER (10)  NOT NULL , 
     Nombre             VARCHAR2 (100)  NOT NULL , 
     Apellido_Paterno   VARCHAR2 (100)  NOT NULL , 
     Apellido_materno   VARCHAR2 (100)  NOT NULL , 
     RUN                VARCHAR2 (100)  NOT NULL , 
     Numero_Telefono    VARCHAR2 (100)  NOT NULL , 
     Correo_Electronico VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE Clientes 
    ADD CONSTRAINT Clientes_PK PRIMARY KEY ( ID_CLIENTE ) ;

CREATE TABLE Deuda 
    ( 
     ID_Deuda      NUMBER (22)  NOT NULL , 
     Monto         NUMBER (100,2)  NOT NULL , 
     Estado        VARCHAR2 (100)  NOT NULL , 
     Observaciones VARCHAR2 (200)  NOT NULL , 
     DPTO_ID_DPTO  NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Deuda 
    ADD CONSTRAINT Deuda_PK PRIMARY KEY ( ID_Deuda ) ;

CREATE TABLE Deuda_Giro 
    ( 
     Giros_ID_Giro  NUMBER (10)  NOT NULL , 
     Deuda_ID_Deuda NUMBER (22)  NOT NULL 
    ) 
;

CREATE TABLE DPTO 
    ( 
     ID_DPTO             NUMBER (10)  NOT NULL , 
     Numero_Departamento NUMBER (5)  NOT NULL , 
     Pisos_ID_PISOS      NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE DPTO 
    ADD CONSTRAINT DPTO_PK PRIMARY KEY ( ID_DPTO ) ;

CREATE TABLE Empleados 
    ( 
     ID_Empleado          NUMBER (10)  NOT NULL , 
     Tipo_emp_ID_TIPO_EMP NUMBER (100)  NOT NULL , 
     Nombre               VARCHAR2 (100)  NOT NULL , 
     Apellido_Paterno     VARCHAR2 (100)  NOT NULL , 
     Apellido_materno     VARCHAR2 (100)  NOT NULL , 
     RUN                  VARCHAR2 (100)  NOT NULL , 
     Numero_telefono      VARCHAR2 (100)  NOT NULL , 
     Correo_electronico   VARCHAR2 (100)  NOT NULL , 
     Sueldo               NUMBER (10,2)  NOT NULL , 
     Giros_ID_Giro        NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Empleados 
    ADD CONSTRAINT Empleados_PK PRIMARY KEY ( ID_Empleado ) ;

CREATE TABLE Gastos_comunes 
    ( 
     ID_Gastos          NUMBER (10)  NOT NULL , 
     Fecha              DATE  NOT NULL , 
     Giros_ID_Giro      NUMBER (10)  NOT NULL , 
     Estado             CHAR (1)  NOT NULL , 
     Tipo_GC_ID_Tipo_GC NUMBER (100)  NOT NULL 
    ) 
;

ALTER TABLE Gastos_comunes 
    ADD CONSTRAINT Gastos_comunes_PK PRIMARY KEY ( ID_Gastos ) ;

CREATE TABLE Giros 
    ( 
     ID_Giro      NUMBER (10)  NOT NULL , 
     Tipo_de_giro VARCHAR2 (100)  NOT NULL , 
     Fecha_giro   DATE  NOT NULL , 
     Monto_Giro   NUMBER (10,2)  NOT NULL 
    ) 
;

ALTER TABLE Giros 
    ADD CONSTRAINT Giros_PK PRIMARY KEY ( ID_Giro ) ;

CREATE TABLE Ocupantes 
    ( 
     ID_ocupantes        NUMBER (10)  NOT NULL , 
     Clientes_ID_CLIENTE NUMBER (10)  NOT NULL , 
     ROL                 VARCHAR2 (100) , 
     Fecha_Entrada       DATE , 
     Fecha_Salida        DATE , 
     DPTO_ID_DPTO        NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Ocupantes 
    ADD CONSTRAINT Ocupantes_PK PRIMARY KEY ( ID_ocupantes ) ;

CREATE TABLE Parking 
    ( 
     ID_Estacionamiento        NUMBER (10)  NOT NULL , 
     Pisos_estac_ID_piso_estac NUMBER (2)  NOT NULL , 
     DPTO_ID_DPTO              NUMBER (10)  NOT NULL 
    ) 
;

ALTER TABLE Parking 
    ADD CONSTRAINT EstacionPK PRIMARY KEY ( ID_Estacionamiento ) ;

CREATE TABLE Pisos_DPTO 
    ( 
     ID_PISOS_DPTO  NUMBER (10)  NOT NULL , 
     Numero_Piso    NUMBER (5)  NOT NULL , 
     Torre_ID_TORRE NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE Pisos_DPTO 
    ADD CONSTRAINT Pisos_DPTO_PK PRIMARY KEY ( ID_PISOS_DPTO ) ;

CREATE TABLE Pisos_estac 
    ( 
     ID_piso_estac NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE Pisos_estac 
    ADD CONSTRAINT Pisos_estac_PK PRIMARY KEY ( ID_piso_estac ) ;

CREATE TABLE Seccion_Bodega 
    ( 
     ID_Sec_Bod     NUMBER (10)  NOT NULL , 
     Seccion_Bodega VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE Seccion_Bodega 
    ADD CONSTRAINT Sec_Bodega_PK PRIMARY KEY ( ID_Sec_Bod ) ;

CREATE TABLE Tipo 
    ( 
     ID_Tipo      NUMBER (10)  NOT NULL , 
     Tipo_cliente VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE Tipo 
    ADD CONSTRAINT Tipo_PK PRIMARY KEY ( ID_Tipo ) ;

CREATE TABLE Tipo_emp 
    ( 
     ID_TIPO_EMP NUMBER (100)  NOT NULL , 
     TIPO_EMP    VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE Tipo_emp 
    ADD CONSTRAINT Tipo_emp_PK PRIMARY KEY ( ID_TIPO_EMP ) ;

CREATE TABLE Tipo_GC 
    ( 
     ID_Tipo_GC NUMBER (100)  NOT NULL , 
     Tipo_GC    VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE Tipo_GC 
    ADD CONSTRAINT Tipo_GC_PK PRIMARY KEY ( ID_Tipo_GC ) ;

CREATE TABLE Torre 
    ( 
     ID_TORRE NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE Torre 
    ADD CONSTRAINT Torre_PK PRIMARY KEY ( ID_TORRE ) ;

ALTER TABLE Bodega 
    ADD CONSTRAINT Bodega_DPTO_FK FOREIGN KEY 
    ( 
     DPTO_ID_DPTO
    ) 
    REFERENCES DPTO 
    ( 
     ID_DPTO
    ) 
;

ALTER TABLE Bodega 
    ADD CONSTRAINT Bodega_Seccion_Bodega_FK FOREIGN KEY 
    ( 
     Seccion_Bodega_ID_Sec_Bod
    ) 
    REFERENCES Seccion_Bodega 
    ( 
     ID_Sec_Bod
    ) 
;

ALTER TABLE Cliente_tipo 
    ADD CONSTRAINT Cliente_tipo_Clientes_FK FOREIGN KEY 
    ( 
     Clientes_ID_CLIENTE
    ) 
    REFERENCES Clientes 
    ( 
     ID_CLIENTE
    ) 
;

ALTER TABLE Cliente_tipo 
    ADD CONSTRAINT Cliente_tipo_Tipo_FK FOREIGN KEY 
    ( 
     Tipo_ID_Tipo
    ) 
    REFERENCES Tipo 
    ( 
     ID_Tipo
    ) 
;

ALTER TABLE DPTO 
    ADD CONSTRAINT Departamento_Pisos_FK FOREIGN KEY 
    ( 
     Pisos_ID_PISOS
    ) 
    REFERENCES Pisos_DPTO 
    ( 
     ID_PISOS_DPTO
    ) 
;

ALTER TABLE Deuda 
    ADD CONSTRAINT Deuda_DPTO_FK FOREIGN KEY 
    ( 
     DPTO_ID_DPTO
    ) 
    REFERENCES DPTO 
    ( 
     ID_DPTO
    ) 
;

ALTER TABLE Deuda_Giro 
    ADD CONSTRAINT Deuda_Giro_Deuda_FK FOREIGN KEY 
    ( 
     Deuda_ID_Deuda
    ) 
    REFERENCES Deuda 
    ( 
     ID_Deuda
    ) 
;

ALTER TABLE Deuda_Giro 
    ADD CONSTRAINT Deuda_Giro_Giros_FK FOREIGN KEY 
    ( 
     Giros_ID_Giro
    ) 
    REFERENCES Giros 
    ( 
     ID_Giro
    ) 
;

ALTER TABLE Empleados 
    ADD CONSTRAINT Empleados_Giros_FK FOREIGN KEY 
    ( 
     Giros_ID_Giro
    ) 
    REFERENCES Giros 
    ( 
     ID_Giro
    ) 
;

ALTER TABLE Empleados 
    ADD CONSTRAINT Empleados_Tipo_emp_FK FOREIGN KEY 
    ( 
     Tipo_emp_ID_TIPO_EMP
    ) 
    REFERENCES Tipo_emp 
    ( 
     ID_TIPO_EMP
    ) 
;

ALTER TABLE Gastos_comunes 
    ADD CONSTRAINT Gastos_comunes_Giros_FK FOREIGN KEY 
    ( 
     Giros_ID_Giro
    ) 
    REFERENCES Giros 
    ( 
     ID_Giro
    ) 
;

ALTER TABLE Gastos_comunes 
    ADD CONSTRAINT GC_Tipo_GC_FK FOREIGN KEY 
    ( 
     Tipo_GC_ID_Tipo_GC
    ) 
    REFERENCES Tipo_GC 
    ( 
     ID_Tipo_GC
    ) 
;

ALTER TABLE Ocupantes 
    ADD CONSTRAINT Ocupantes_Clientes_FK FOREIGN KEY 
    ( 
     Clientes_ID_CLIENTE
    ) 
    REFERENCES Clientes 
    ( 
     ID_CLIENTE
    ) 
;

ALTER TABLE Ocupantes 
    ADD CONSTRAINT Ocupantes_DPTO_FK FOREIGN KEY 
    ( 
     DPTO_ID_DPTO
    ) 
    REFERENCES DPTO 
    ( 
     ID_DPTO
    ) 
;

ALTER TABLE Parking 
    ADD CONSTRAINT Parking_DPTO_FK FOREIGN KEY 
    ( 
     DPTO_ID_DPTO
    ) 
    REFERENCES DPTO 
    ( 
     ID_DPTO
    ) 
;

ALTER TABLE Parking 
    ADD CONSTRAINT Parking_Pisos_estac_FK FOREIGN KEY 
    ( 
     Pisos_estac_ID_piso_estac
    ) 
    REFERENCES Pisos_estac 
    ( 
     ID_piso_estac
    ) 
;

ALTER TABLE Pisos_DPTO 
    ADD CONSTRAINT Pisos_Torre_FK FOREIGN KEY 
    ( 
     Torre_ID_TORRE
    ) 
    REFERENCES Torre 
    ( 
     ID_TORRE
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            18
-- CREATE INDEX                             0
-- ALTER TABLE                             33
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
