CREATE SCHEMA IF NOT EXISTS gimnasio DEFAULT CHARACTER SET utf8;
USE gimnasio;

-- TABLA MIEMBRO
CREATE TABLE IF NOT EXISTS MIEMBRO (
    dni VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(15) NOT NULL,
    apellidos VARCHAR(40) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(9) NOT NULL,
    direccion VARCHAR(50) NOT NULL,
    correo_electronico VARCHAR(40) NOT NULL,
    fecha_alta DATE NOT NULL,
    referido VARCHAR(9) NULL,	
    estado ENUM("Activo", "Inactivo") NOT NULL,
    fecha_baja DATE CHECK (estado = 'Activo' AND fecha_baja IS NULL OR estado = 'Inactivo' AND fecha_baja IS NOT NULL)
);

-- TABLA PAGO
CREATE TABLE IF NOT EXISTS PAGO (
    dni_miembro VARCHAR(9),
    monto DECIMAL(10, 2) NOT NULL,
    fecha DATE,
    concepto TEXT NOT NULL,
    metodo_pago ENUM('Transferencia', 'Efectivo', 'Tarjeta'),
	PRIMARY KEY(dni_miembro, fecha),
    CONSTRAINT fk_pago_miembro FOREIGN KEY (dni_miembro) REFERENCES MIEMBRO(dni)
        ON DELETE RESTRICT  
        ON UPDATE CASCADE 
);

-- Tabla CUOTA
CREATE TABLE CUOTA (
    modalidad ENUM('Basica', 'Premium', 'Estudiante') NOT NULL,
    periodicidad ENUM('Mensual', 'Trimestral', 'Anual') NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    PRIMARY KEY(modalidad, periodicidad)
);




-- TABLA MEMBRESIA
CREATE TABLE IF NOT EXISTS MEMBRESIA (
    dni_miembro VARCHAR(9), 
    fecha_alta DATE,
	modalidad ENUM('Basica', 'Premium', 'Estudiante') NOT NULL,
    periodicidad ENUM('Mensual', 'Trimestral', 'Anual') NOT NULL,
    PRIMARY KEY(dni_miembro, fecha_alta),
    CONSTRAINT fk_membresia_miembro FOREIGN KEY (dni_miembro) REFERENCES MIEMBRO(dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (modalidad, periodicidad) REFERENCES CUOTA(modalidad, periodicidad)
		ON DELETE CASCADE
        ON UPDATE CASCADE
);



-- TABLA PROVEEDOR
CREATE TABLE IF NOT EXISTS PROVEEDOR (
    dni VARCHAR(9) PRIMARY KEY,
    nombre VARCHAR(15) NOT NULL,
    apellidos VARCHAR(30) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    correo_electronico VARCHAR(50) NOT NULL,
    direccion VARCHAR(40) NOT NULL
);

CREATE TABLE EMPLEADO (
    dni VARCHAR(9) PRIMARY KEY, 
    nombre VARCHAR(25) NOT NULL,   
    apellidos VARCHAR(30) NOT NULL,  
	telefono VARCHAR(20) NOT NULL,
    turno ENUM("Mañana","Tarde") NOT NULL,  
    salario DECIMAL(10, 2) NOT NULL 
);


-- TABLA RECEPCIONISTA
CREATE TABLE IF NOT EXISTS RECEPCIONISTA (
    dni VARCHAR(9) PRIMARY KEY,
    usuario_sistema VARCHAR(20) NOT NULL,
    FOREIGN KEY (dni) REFERENCES EMPLEADO(dni) 
    ON DELETE CASCADE
    ON UPDATE CASCADE 
);


-- TABLA ENTRENADOR
CREATE TABLE IF NOT EXISTS ENTRENADOR (
    dni VARCHAR(9) PRIMARY KEY,
    especialidad VARCHAR(50),
    FOREIGN KEY (dni) REFERENCES EMPLEADO(dni)
    ON DELETE CASCADE
    ON UPDATE CASCADE 
);


-- TABLA MANTENIMIENTO
CREATE TABLE IF NOT EXISTS MANTENIMIENTO (
    dni VARCHAR(9) PRIMARY KEY,
    FOREIGN KEY (dni) REFERENCES EMPLEADO(dni)
    ON DELETE CASCADE
    ON UPDATE CASCADE 
);

-- TABLA ATIENDE
CREATE TABLE IF NOT EXISTS ATIENDE (
    dni_recepcionista VARCHAR(9),
    dni_miembro VARCHAR(9),
    motivo VARCHAR(50) NOT NULL,
    descripcion VARCHAR(100),
    fecha DATE,
    hora TIME,
    PRIMARY KEY(dni_recepcionista, dni_miembro, fecha, hora),
    CONSTRAINT fk_dni_recepcionista FOREIGN KEY (dni_recepcionista) REFERENCES RECEPCIONISTA(dni)
        ON DELETE CASCADE  
        ON UPDATE CASCADE,  
    CONSTRAINT fk_dni_miembro FOREIGN KEY (dni_miembro) REFERENCES MIEMBRO(dni)
        ON DELETE CASCADE  
        ON UPDATE CASCADE  
);

-- TABLA RUTINA
CREATE TABLE IF NOT EXISTS RUTINA (
    tipo VARCHAR(50),
    nivel ENUM("Principiante", "Intermedio", "Avanzado"), 
    PRIMARY KEY(tipo, nivel)
);


-- TABLA ASIGNA
CREATE TABLE IF NOT EXISTS ASIGNA (
    dni_miembro VARCHAR(9),
    tipo VARCHAR(50),
    nivel ENUM("Principiante", "Intermedio", "Avanzado"), 
    dni_entrenador VARCHAR(9),
    fecha_comienzo DATE,
    estado ENUM("En progreso","Completada", "Suspendida"),
    duracion_semana INT,
    PRIMARY KEY(dni_miembro, tipo, nivel, fecha_comienzo),
    CONSTRAINT fk_asigna_rutina FOREIGN KEY (tipo, nivel) REFERENCES RUTINA(tipo, nivel)
        ON DELETE CASCADE  
        ON UPDATE CASCADE,  
    CONSTRAINT fk_asigna_miembro FOREIGN KEY (dni_miembro) REFERENCES MIEMBRO(dni)
        ON DELETE CASCADE  
        ON UPDATE CASCADE,  
    CONSTRAINT fk_asigna_entrenador FOREIGN KEY (dni_entrenador) REFERENCES ENTRENADOR(dni)
        ON DELETE CASCADE  
        ON UPDATE CASCADE  
);



-- TABLA SALA
CREATE TABLE IF NOT EXISTS SALA (
    nombre_sala VARCHAR(25) PRIMARY KEY,
    dni_mantenimiento VARCHAR(9),
    capacidad INT,
    CONSTRAINT fk_sala_mantenimiento FOREIGN KEY (dni_mantenimiento) REFERENCES MANTENIMIENTO(dni)
        ON DELETE SET NULL  
        ON UPDATE CASCADE  
);

-- TABLA EQUIPO
CREATE TABLE IF NOT EXISTS EQUIPO (
    numero TINYINT,
    nombre VARCHAR(20),
    nombre_sala VARCHAR(25) NOT NULL,
    marca VARCHAR(20) NOT NULL,
    estado ENUM("Roto", "En reparacion", "En buen estado")NOT NULL,
    importe INT NOT NULL,
    fecha DATE NOT NULL,
    dni_proveedor VARCHAR(9) NOT NULL,
    PRIMARY KEY(numero, nombre),
    CONSTRAINT fk_equipo_sala FOREIGN KEY (nombre_sala) REFERENCES SALA(nombre_sala)
        ON DELETE CASCADE  
        ON UPDATE CASCADE,  
    CONSTRAINT fk_equipo_proveedor FOREIGN KEY (dni_proveedor) REFERENCES PROVEEDOR(dni)
        ON DELETE CASCADE  
        ON UPDATE CASCADE  
);

-- TABLA MAQUINA
CREATE TABLE IF NOT EXISTS MAQUINA (
	numero TINYINT,
    nombre VARCHAR(20),
    tipo_maquina ENUM("Cardio", "Compuesta", "Aislamiento", "Mixta") NOT NULL,
    tipo_carga ENUM("Integrada","Discos"),
    limite_peso DECIMAL(10, 2) DEFAULT NULL CHECK (limite_peso >= 0),
    PRIMARY KEY(numero, nombre),
    CONSTRAINT fk_equipo_maquina FOREIGN KEY (numero, nombre) REFERENCES EQUIPO(numero, nombre)
        ON DELETE CASCADE  
        ON UPDATE CASCADE  
);


-- TABLA PESO_LIBRE
CREATE TABLE IF NOT EXISTS PESO_LIBRE (
	numero TINYINT,
    nombre VARCHAR(20),
    material VARCHAR(15) NOT NULL,
    peso DECIMAL(10, 4) NOT NULL CHECK (peso >= 0),
	PRIMARY KEY(numero, nombre),
    CONSTRAINT fk_equipo_libre FOREIGN KEY (numero, nombre) REFERENCES EQUIPO(numero, nombre)
        ON DELETE CASCADE  
        ON UPDATE CASCADE  
);

CREATE TABLE CLASE (
    nombre VARCHAR(25) ,
	sala VARCHAR(25) NOT NULL,
    descripcion TEXT,
    PRIMARY KEY(nombre,sala),
    CONSTRAINT fk_clase_sala FOREIGN KEY (sala) REFERENCES SALA(nombre_sala)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE SESION (
    nombre_clase VARCHAR(50),
	sala VARCHAR(25),
    fecha DATE,
    hora_inicio TIME,
    hora_fin TIME NOT NULL,
	duracion INT GENERATED ALWAYS AS (TIMESTAMPDIFF(MINUTE, hora_inicio, hora_fin)) STORED,
    PRIMARY KEY (nombre_clase, sala, fecha, hora_inicio),
    CONSTRAINT fk_sesion_clase FOREIGN KEY (nombre_clase) REFERENCES CLASE(nombre)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
	CONSTRAINT fk_sesion_sala FOREIGN KEY (sala) REFERENCES SALA(nombre_sala)
        ON DELETE RESTRICT
        ON UPDATE CASCADE

);


CREATE TABLE IMPARTE (
    nombre_clase VARCHAR(50) NOT NULL,
	sala VARCHAR(25),
    fecha DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    dni_entrenador VARCHAR(9) NOT NULL,
    PRIMARY KEY (nombre_clase, sala, fecha, hora_inicio, dni_entrenador),
    CONSTRAINT fk_imparte_sesion FOREIGN KEY (nombre_clase, sala, fecha, hora_inicio) REFERENCES SESION(nombre_clase, sala, fecha, hora_inicio)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_imparte_entrenador FOREIGN KEY (dni_entrenador) REFERENCES ENTRENADOR(dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


CREATE TABLE ASISTE_A (
    dni_miembro VARCHAR(9),
    nombre_clase VARCHAR(50),
    sala VARCHAR(25),
    fecha DATE,
    hora_inicio TIME,
    calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
    comentarios TEXT,
    PRIMARY KEY (dni_miembro, nombre_clase, sala, fecha, hora_inicio),
    CONSTRAINT fk_asist_miembro FOREIGN KEY (dni_miembro) REFERENCES MIEMBRO(dni)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_asist_sesion FOREIGN KEY (nombre_clase, sala, fecha, hora_inicio) REFERENCES SESION(nombre_clase, sala, fecha, hora_inicio)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- TABLA REPARA
CREATE TABLE IF NOT EXISTS REPARA (
    dni_mantenimiento VARCHAR(9),
    numero_maquina TINYINT,
    nombre_maquina VARCHAR(20),
    descripcion VARCHAR(100),
    fecha DATE,
    PRIMARY KEY (dni_mantenimiento, numero_maquina, nombre_maquina, fecha),
    CONSTRAINT fk_reparacion_maquina FOREIGN KEY (numero_maquina, nombre_maquina) REFERENCES MAQUINA(numero, nombre)
		ON DELETE CASCADE  
        ON UPDATE CASCADE,
    CONSTRAINT fk_reparacion_mantenimiento FOREIGN KEY (dni_mantenimiento) REFERENCES MANTENIMIENTO(dni)
        ON DELETE CASCADE  
        ON UPDATE CASCADE  
);


########
-- Modificacion
ALTER TABLE MIEMBRO
ADD CONSTRAINT chk_fecha_baja CHECK (fecha_baja >= fecha_alta);

ALTER TABLE EQUIPO
ADD CONSTRAINT chk_importe CHECK (importe >= 0);


ALTER TABLE REPARACION
MODIFY COLUMN descripcion VARCHAR(255);


ALTER TABLE PESO_LIBRE
DROP COLUMN material,
ADD COLUMN material ENUM("Hierro","Caucho") NOT NULL;

