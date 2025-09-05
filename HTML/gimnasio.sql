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


-- INSERT MIEMBROS
INSERT INTO MIEMBRO (dni, nombre, apellidos, fecha_nacimiento, telefono, direccion, correo_electronico, fecha_alta, estado, fecha_baja) VALUES
('49408919V', 'Roldán', 'Adán Vidal', '1992-08-08', '618354242', 'Paseo Judith Solsona', 'roldán.87@gmail.com', '2024-07-04', 'Activo', NULL),
('20666769G', 'Cristina', 'Elorza Urrutia', '1966-10-26', '663577115', 'Vial Manolo Prada Puerta', 'cristina.16@gmail.com', '2024-08-11', 'Activo', NULL),
('92273426R', 'Susana', 'Serrano Tur', '1994-10-01', '669486173', 'Acceso Arsenio Casanovas', 'susana.1@gmail.com', '2024-08-30', 'Activo', NULL),
('97216555V', 'Marcos', 'Vilar Valentín', '1981-07-08', '662007785', 'Plaza de Dominga Catalán', 'marcos.15@gmail.com', '2024-09-27', 'Activo', NULL),
('22262846B', 'Epifanio', 'Cuesta Miranda', '1984-11-05', '623450959', 'Via Florina Comas', 'epifanio.46@gmail.com', '2024-07-11', 'Activo', NULL),
('62353184D', 'Tere', 'Santana Ávila', '1988-08-30', '658195566', 'Pasaje de Herminio Izaguirre', 'tere.69@gmail.com', '2024-09-11', 'Activo', NULL),
('81036346V', 'Jenny', 'Gonzalo Peralta', '1979-03-29', '678485042', 'Pasadizo de Encarnita Planas Apt.', 'jenny.55@gmail.com', '2024-12-13', 'Activo', NULL),
('76812574T', 'Pío', 'Robles Asenjo', '1963-04-03', '610567850', 'Ronda Tamara Saavedra', 'pío.78@gmail.com', '2024-09-04', 'Activo', NULL),
('52520712V', 'Manu', 'Abella Pons', '1998-05-18', '678227590', 'Cuesta de Curro Manrique Apt.', 'manu.30@gmail.com', '2024-08-13', 'Activo', NULL),
('66622721C', 'Fátima', 'Pozo Mármol', '1973-02-25', '668164749', 'Avenida de Pilar Cerezo Puerta', 'fátima.70@gmail.com', '2024-08-10', 'Activo', NULL),
('57133882N', 'Amada', 'Ferrando Calvet', '1968-12-27', '650200943', 'Via Geraldo Sebastián Piso', 'amada.31@gmail.com', '2024-07-08', 'Activo', NULL),
('73821342U', 'Marco', 'Arroyo Oliver', '1989-06-11', '621413134', 'Alameda Ibán Jáuregui Apt.', 'marco.52@gmail.com', '2024-09-28', 'Activo', NULL),
('10620071F', 'Román', 'Diez Frutos', '1971-11-07', '670025741', 'Cuesta de Manuel Vergara', 'román.12@gmail.com', '2024-11-03', 'Activo', NULL),
('25997234Y', 'Vicente', 'Saura Folch', '1972-06-12', '699184968', 'Pasaje de Amalia Miralles', 'vicente.94@gmail.com', '2024-12-19', 'Activo', NULL),
('20521929V', 'Manu', 'Solsona Egea', '1991-06-05', '670266556', 'Glorieta de Ceferino Sancho', 'manu.6@gmail.com', '2024-11-02', 'Activo', NULL),
('73382988B', 'Eligia', 'Amigó Bolaños', '1998-04-20', '656996742', 'Ronda de Estela Cabo', 'eligia.61@gmail.com', '2024-09-02', 'Activo', NULL),
('63878133G', 'Augusto', 'Almagro Coello', '1992-05-24', '678909756', 'Glorieta Verónica Larrañaga', 'augusto.49@gmail.com', '2024-07-27', 'Activo', NULL),
('21272498H', 'Susana', 'Carnero Lamas', '1973-07-06', '637241719', 'Plaza Samuel Izaguirre Apt.', 'susana.20@gmail.com', '2024-10-21', 'Activo', NULL),
('53644171R', 'Abilio', 'Mora Vázquez', '1961-02-15', '669776639', 'Paseo de Eutropio Vega Apt.', 'abilio.23@gmail.com', '2024-08-05', 'Activo', NULL),
('22600989K', 'Nicanor', 'Acero Pacheco', '1963-09-08', '629054233', 'Paseo Calisto Pons Piso', 'nicanor.85@gmail.com', '2024-07-06', 'Activo', NULL),
('44359459L', 'Elba', 'Campos Santamaría', '2001-08-21', '676273988', 'Glorieta Candela Araujo', 'elba.18@gmail.com', '2024-09-03', 'Activo', NULL),
('87910499O', 'Celia', 'Campoy Arellano', '1976-10-01', '694547816', 'Urbanización Sol Téllez', 'celia.61@gmail.com', '2024-12-06', 'Activo', NULL),
('84860906C', 'Faustino', 'Pintor Martínez', '1985-02-03', '638233228', 'Pasadizo de José María Santos Puerta', 'faustino.22@gmail.com', '2024-12-19', 'Activo', NULL),
('38907020E', 'Iker', 'Reyes Azcona', '2001-07-19', '618748539', 'Rambla Carmela Tello Apt.', 'iker.5@gmail.com', '2024-07-14', 'Activo', NULL),
('74995224Y', 'Manu', 'Catalán Pacheco', '1980-08-07', '659023244', 'Acceso José Manuel Ramírez', 'manu.47@gmail.com', '2024-07-18', 'Activo', NULL),
('31812970A', 'Morena', 'Tolosa Segovia', '1999-09-20', '666082754', 'Glorieta Leocadio Pinto Apt.', 'morena.79@gmail.com', '2024-07-02', 'Activo', NULL),
('97365377S', 'Aura', 'Cabezas Berenguer', '1959-12-31', '687958894', 'Camino de Celestina Gibert', 'aura.2@gmail.com', '2024-07-30', 'Activo', NULL),
('40400294M', 'Reinaldo', 'Alfonso Gomis', '1962-10-26', '698429329', 'Calle Hernando Luque', 'reinaldo.56@gmail.com', '2024-08-17', 'Activo', NULL),
('90250591S', 'Nacho', 'Porcel Arranz', '1991-08-04', '635771373', 'Pasadizo Ventura Manzanera', 'nacho.74@gmail.com', '2024-10-10', 'Activo', NULL),
('23990193E', 'Alba', 'Marcos Sacristán', '1973-01-16', '628943289', 'Pasaje Josefa Marin Apt.', 'alba.54@gmail.com', '2024-09-20', 'Activo', NULL),
('71985552Q', 'Carlito', 'Ribas Abascal', '1987-09-01', '628382550', 'Cuesta Florencio Roca Apt.', 'carlito.53@gmail.com', '2024-07-22', 'Activo', NULL),
('42222003N', 'Ámbar', 'Ríos Borrell', '1979-08-02', '690929600', 'Plaza de Juan Bautista Saez', 'ámbar.54@gmail.com', '2024-07-05', 'Activo', NULL),
('73471936Z', 'Sonia', 'Álvaro Puig', '1970-05-14', '653322180', 'Urbanización Dan Prada Apt.', 'sonia.85@gmail.com', '2024-11-17', 'Activo', NULL),
('61069024K', 'Eliana', 'Ferrández Oliver', '1994-05-19', '688526261', 'Acceso de Samanta Querol', 'eliana.88@gmail.com', '2024-07-04', 'Activo', NULL),
('91664876U', 'Nacho', 'Salmerón Villalonga', '1998-08-01', '643419037', 'Acceso Liliana Llabrés', 'nacho.22@gmail.com', '2024-12-25', 'Activo', NULL),
('89982983J', 'Aitana', 'Valencia Toro', '1974-05-21', '613048183', 'Cañada de Guiomar Agullo', 'aitana.80@gmail.com', '2024-09-29', 'Activo', NULL),
('56685730M', 'Consuelo', 'Ródenas Orozco', '1965-04-27', '614001117', 'Plaza Aura Mesa', 'consuelo.47@gmail.com', '2024-10-25', 'Activo', NULL),
('70085559Y', 'Erasmo', 'Heras Clemente', '1996-04-12', '635530653', 'Pasadizo Manolo Azcona Apt.', 'erasmo.45@gmail.com', '2024-09-29', 'Activo', NULL),
('84414382Z', 'Crescencia', 'Aparicio Vélez', '2006-03-19', '670891037', 'Acceso Joaquina Mármol', 'crescencia.41@gmail.com', '2024-11-06', 'Activo', NULL),
('77049520Z', 'Modesta', 'Coello Baeza', '1970-04-28', '666765318', 'Avenida de Guadalupe Bustamante Puerta', 'modesta.25@gmail.com', '2024-07-31', 'Inactivo', '2024-12-22'),
('65976536V', 'Rafael', 'Torralba Cifuentes', '2005-08-10', '660329057', 'Via de Dalila Sala', 'rafael.58@gmail.com', '2024-12-19', 'Activo', NULL),
('32104425P', 'Juan Francisco', 'Téllez Roldan', '1980-03-03', '656977049', 'Avenida de Onofre Miralles Piso', 'juan francisco.57@gmail.com', '2024-07-14', 'Activo', NULL),
('54366766P', 'Hilda', 'Porcel Moreno', '1987-07-23', '616540004', 'Ronda de Asdrubal Medina', 'hilda.70@gmail.com', '2024-10-02', 'Activo', NULL),
('47736040V', 'Armida', 'Uriarte Casanovas', '1992-11-13', '672577163', 'Pasadizo de Otilia Casanovas', 'armida.12@gmail.com', '2024-07-05', 'Activo', NULL),
('62955721D', 'Judith', 'Marti Barbero', '1964-06-26', '686440633', 'Cañada Daniel Carrasco', 'judith.7@gmail.com', '2024-08-19', 'Activo', NULL),
('17326011X', 'Heriberto', 'Goicoechea Fernández', '1963-01-15', '679326716', 'Vial de Atilio Pozuelo', 'heriberto.88@gmail.com', '2024-11-18', 'Activo', NULL),
('97227573Y', 'Sonia', 'Escalona Alarcón', '2006-06-04', '636241660', 'C. Alonso Viña 7 Apt. 64', 'sonia.63@gmail.com', '2024-11-06', 'Activo', NULL),
('14883602B', 'Martina', 'Anguita Cuervo', '1965-06-28', '668312251', 'Cuesta Edelmira Tapia 65 Apt. 59', 'martina.55@gmail.com', '2024-09-24', 'Activo', NULL),
('18607864L', 'Itziar', 'León Ortega', '1993-12-06', '631087399', 'Avenida Anna Rivero 3 Apt. 62', 'itziar.26@gmail.com', '2024-12-16', 'Activo', NULL),
('59854299F', 'Olga', 'Trillo Pagès', '1982-06-28', '670132972', 'Cuesta Juan José Raya 2, Ciudad', 'olga.21@gmail.com', '2024-12-02', 'Activo', NULL),
('87949651G', 'Claudia', 'Ayuso Mancebo', '1995-01-08', '671974477', 'Acceso Rosalina Coloma 45', 'claudia.87@gmail.com', '2024-08-18', 'Activo', NULL),
('75366790U', 'Fabiola', 'Mora Abad', '1992-08-17', '646004850', 'Via de Rosaura Cardona 10', 'fabiola.8@gmail.com', '2024-12-27', 'Activo', NULL),
('85425351P', 'Albino', 'Posada Amador', '1972-03-06', '683709530', 'Plaza Adalberto Pinto 78', 'albino.77@gmail.com', '2024-12-22', 'Activo', NULL),
('11894841Z', 'Margarita', 'Alcántara Conesa', '1981-12-02', '689095311', 'Paseo Edelmiro Estévez 25', 'margarita.45@gmail.com', '2024-11-10', 'Activo', NULL),
('64005584W', 'Domitila', 'Manso Borrell', '1970-10-07', '616045663', 'Paseo Hilda Quintanilla 573 Piso 2', 'domitila.92@gmail.com', '2024-10-02', 'Activo', NULL),
('77608882L', 'Inocencio', 'Arnaiz Valle', '1988-12-03', '692366230', 'Cuesta de Cirino Gonzalo 232', 'inocencio.76@gmail.com', '2024-08-17', 'Activo', NULL),
('75634968E', 'Odalis', 'Marín Diego', '1988-10-29', '625431840', 'Urbanización Blas Yuste 54 Piso 5', 'odalis.44@gmail.com', '2024-12-05', 'Activo', NULL),
('11679526T', 'Marcial', 'Mancebo Delgado', '1969-06-04', '649393305', 'Vial Fabián Amor 7', 'marcial.90@gmail.com', '2024-10-24', 'Activo', NULL),
('21176202K', 'Perlita', 'Robledo Enríquez', '2003-09-21', '698163109', 'Acceso de María Pilar Morata 94 Piso 5', 'perlita.95@gmail.com', '2024-12-21', 'Activo', NULL),
('63603967N', 'Jordán', 'Boada Baños', '1983-10-21', '644725970', 'Vial Silvio Echeverría 14 Piso 6', 'jordán.97@gmail.com', '2024-12-20', 'Activo', NULL),
('96540292X', 'Lupe', 'Tejero Barranco', '2003-08-27', '666909628', 'Callejón Inmaculada Vall 31', 'lupe.41@gmail.com', '2024-07-06', 'Inactivo', '2024-10-30'),
('84756262G', 'Gerónimo', 'Domínguez Fernández', '2002-10-18', '635934114', 'Pasadizo de Ángeles Pastor 358', 'gerónimo.15@gmail.com', '2024-12-28', 'Activo', NULL),
('58299159R', 'Florentina', 'Agudo Puig', '1963-05-28', '659212080', 'Cañada de Dolores Iriarte 77 Puerta 7', 'florentina.25@gmail.com', '2024-10-23', 'Inactivo', '2024-12-15'),
('80557224I', 'Luís', 'Villalba Sainz', '1965-05-15', '622796691', 'C. de Adelardo Cerezo 272', 'luís.6@gmail.com', '2024-10-26', 'Inactivo', '2024-12-29'),
('46978171S', 'Sandra', 'Puerta Morales', '1985-01-15', '617781153', 'Callejón de Vicenta Pallarès 46 Apt. 51', 'sandra.56@gmail.com', '2024-07-20', 'Activo', NULL),
('43917512W', 'Loreto', 'Vilar Armengol', '1996-08-07', '652237165', 'Urbanización Eliseo Barba 88 Puerta 9', 'loreto.66@gmail.com', '2024-11-01', 'Activo', NULL),
('22466443P', 'Zaida', 'Montserrat Guijarro', '2005-01-20', '664516906', 'Camino de Pedro Cabrera 8 Piso 9', 'zaida.46@gmail.com', '2024-07-10', 'Activo', NULL);

INSERT INTO MIEMBRO (dni, nombre, apellidos, fecha_nacimiento, telefono, direccion, correo_electronico, fecha_alta, referido, estado, fecha_baja) VALUES
('87835593B', 'Fidel', 'Zurita Milla', '1997-01-27', '670546713', 'Cuesta de Faustino Pintor 2 Piso 0', 'fidel.64@gmail.com', '2024-09-03', '10620071F', 'Inactivo', '2024-12-18'),
('53623387I', 'Eli', 'Chamorro Egea', '1992-11-25', '687669483', 'Calle Hilario Valera 378', 'eli.74@gmail.com', '2024-10-11', '11679526T', 'Activo', NULL),
('43776826J', 'Carlos', 'Pablo Mayol', '1966-10-06', '620834142', 'Urbanización Sancho Dávila 93', 'carlos.81@gmail.com', '2024-09-17', '11894841Z', 'Activo', NULL),
('99699754C', 'Germán', 'Torrens Campos', '1966-06-13', '651312183', 'Cuesta Fabián Cornejo 565', 'germán.48@gmail.com', '2024-08-01', '14883602B', 'Activo', NULL),
('11739777C', 'Amílcar', 'Gárate Clavero', '2000-09-13', '633318374', 'Paseo Néstor Tovar 70', 'amílcar.99@gmail.com', '2024-12-23', '17326011X', 'Activo', NULL),
('77272699J', 'Domingo', 'Escobar Bayona', '1959-10-10', '684986551', 'Paseo de Maristela Aguirre 28', 'domingo.16@gmail.com', '2024-07-18', '18607864L', 'Inactivo', '2024-11-25'),
('58927545A', 'Salomé', 'Carrasco Millán', '1967-09-15', '656636381', 'C. Ana Chamorro 26 Piso 0', 'salomé.16@gmail.com', '2024-09-30', '20521929V', 'Activo', NULL),
('64377418V', 'Fanny', 'Gras Amat', '1999-09-12', '648037238', 'Cuesta Nacio Abril 61 Puerta 8', 'fanny.32@gmail.com', '2024-08-09', '20666769G', 'Activo', NULL),
('90565519H', 'Jordán', 'Madrigal Ripoll', '2000-02-05', '675223686', 'Pasaje Eduardo Portero 44 Apt. 18', 'jordán.94@gmail.com', '2024-11-23', '21176202K', 'Activo', NULL),
('45274925S', 'José María', 'Arrieta Arribas', '2003-05-22', '688707456', 'Paseo Jose Ramón Suarez 6 Apt. 15', 'josé maría.5@gmail.com', '2024-10-07', '21272498H', 'Inactivo', '2024-12-30'),
('39438776W', 'Delia', 'Jimenez Pavón', '1999-03-07', '692849146', 'Pasadizo Joaquín Gonzalez 60', 'delia.83@gmail.com', '2024-07-14', '22262846B', 'Activo', NULL),
('44334003B', 'Juana', 'Arévalo Grau', '2004-03-26', '647836446', 'Camino Clarisa Prada 7 Piso 7', 'juana.31@gmail.com', '2024-08-15', '22466443P', 'Activo', NULL),
('24769344Z', 'Rubén', 'Cano Maestre', '1972-05-08', '691803781', 'Glorieta Lina Ros 42', 'rubén.64@gmail.com', '2024-07-13', '22600989K', 'Activo', NULL);


INSERT INTO CUOTA (modalidad, periodicidad, precio) VALUES
('Basica', 'Mensual', 24.99),
('Basica', 'Trimestral', 69.99),
('Basica', 'Anual', 249.99),
('Premium', 'Mensual', 34.99),
('Premium', 'Trimestral', 89.99),
('Premium', 'Anual', 299.99),
('Estudiante', 'Mensual', 19.99),
('Estudiante', 'Trimestral', 54.99),
('Estudiante', 'Anual', 199.99);



INSERT INTO MEMBRESIA (dni_miembro, fecha_alta, modalidad, periodicidad) VALUES
('49408919V', '2024-07-04', 'Basica', 'Mensual'),
('20666769G', '2024-08-11', 'Estudiante', 'Mensual'),
('92273426R', '2024-08-30', 'Premium', 'Trimestral'),
('97216555V', '2024-09-27', 'Estudiante', 'Anual'),
('22262846B', '2024-07-11', 'Premium', 'Mensual'),
('62353184D', '2024-09-11', 'Premium', 'Trimestral'),
('81036346V', '2024-12-13', 'Basica', 'Trimestral'),
('76812574T', '2024-09-04', 'Premium', 'Trimestral'),
('52520712V', '2024-08-13', 'Premium', 'Mensual'),
('66622721C', '2024-08-10', 'Estudiante', 'Trimestral'),
('57133882N', '2024-07-08', 'Premium', 'Anual'),
('73821342U', '2024-09-28', 'Estudiante', 'Anual'),
('10620071F', '2024-12-19', 'Premium', 'Trimestral'),
('25997234Y', '2024-11-02', 'Premium', 'Trimestral'),
('20521929V', '2024-09-02', 'Basica', 'Trimestral'),
('73382988B', '2024-07-27', 'Estudiante', 'Trimestral'),
('63878133G', '2024-10-21', 'Estudiante', 'Trimestral'),

('21272498H', '2024-08-05', 'Premium', 'Mensual'),
('53644171R', '2024-07-06', 'Basica', 'Trimestral'),
('22600989K', '2024-09-03', 'Basica', 'Mensual'),
('44359459L', '2024-12-06', 'Basica', 'Anual'),
('87910499O', '2024-12-19', 'Estudiante', 'Anual'),
('84860906C', '2024-07-14', 'Estudiante', 'Trimestral'),
('38907020E', '2024-07-04', 'Estudiante', 'Anual'),
('74995224Y', '2024-12-25', 'Premium', 'Trimestral'),
('31812970A', '2024-09-29', 'Premium', 'Anual'),
('97365377S', '2024-10-25', 'Estudiante', 'Trimestral'),
('40400294M', '2024-09-29', 'Basica', 'Mensual'),
('90250591S', '2024-11-06', 'Basica', 'Trimestral'),
('23990193E', '2024-12-22', 'Estudiante', 'Mensual'),
('71985552Q', '2024-12-02', 'Basica', 'Trimestral'),
('42222003N', '2024-12-27', 'Basica', 'Trimestral'),
('73471936Z', '2024-12-22', 'Basica', 'Trimestral'),
('61069024K', '2024-11-10', 'Estudiante', 'Mensual'),
('91664876U', '2024-10-02', 'Basica', 'Trimestral'),
('89982983J', '2024-08-17', 'Premium', 'Trimestral'),
('56685730M', '2024-12-05', 'Estudiante', 'Anual'),
('70085559Y', '2024-10-24', 'Basica', 'Trimestral'),
('84414382Z', '2024-12-21', 'Premium', 'Anual'),
('77049520Z', '2024-12-20', 'Premium', 'Anual'),
('65976536V', '2024-10-30', 'Estudiante', 'Trimestral'),
('32104425P', '2024-12-28', 'Premium', 'Anual'),
('54366766P', '2024-10-23', 'Estudiante', 'Trimestral'),
('47736040V', '2024-12-15', 'Basica', 'Trimestral'),
('62955721D', '2024-12-29', 'Estudiante', 'Trimestral'),
('17326011X', '2024-07-20', 'Estudiante', 'Trimestral'),
('97227573Y', '2024-11-01', 'Premium', 'Anual'),
('14883602B', '2024-07-10', 'Premium', 'Anual'),
('18607864L', '2024-09-03', 'Estudiante', 'Trimestral'),
('59854299F', '2024-10-11', 'Premium', 'Mensual'),
('87949651G', '2024-09-17', 'Basica', 'Trimestral'),
('75366790U', '2024-08-01', 'Premium', 'Anual'),
('85425351P', '2024-12-23', 'Premium', 'Mensual'),
('11894841Z', '2024-07-18', 'Premium', 'Trimestral'),
('64005584W', '2024-09-30', 'Basica', 'Mensual'),
('77608882L', '2024-08-09', 'Basica', 'Anual'),
('75634968E', '2024-11-23', 'Estudiante', 'Trimestral'),
('11679526T', '2024-10-07', 'Estudiante', 'Trimestral'),
('21176202K', '2024-07-14', 'Premium', 'Mensual'),
('63603967N', '2024-08-15', 'Estudiante', 'Trimestral'),
('96540292X', '2024-07-13', 'Basica', 'Trimestral'),
('84756262G', '2024-07-22', 'Estudiante', 'Trimestral'),
('58299159R', '2024-07-05', 'Premium', 'Trimestral'),
('80557224I', '2024-11-17', 'Basica', 'Anual'),
('46978171S', '2024-07-04', 'Estudiante', 'Trimestral'),
('43917512W', '2024-12-25', 'Estudiante', 'Anual'),
('22466443P', '2024-09-29', 'Premium', 'Trimestral'),
('87835593B', '2024-10-11', 'Premium', 'Trimestral'),
('53623387I', '2024-09-17', 'Estudiante', 'Trimestral'),
('43776826J', '2024-08-01', 'Estudiante', 'Trimestral'),
('99699754C', '2024-12-23', 'Premium', 'Mensual'),
('11739777C', '2024-07-18', 'Basica', 'Mensual'),
('77272699J', '2024-09-30', 'Premium', 'Trimestral'),
('58927545A', '2024-08-09', 'Basica', 'Mensual'),
('64377418V', '2024-11-23', 'Premium', 'Mensual'),
('90565519H', '2024-10-07', 'Estudiante', 'Trimestral'),
('45274925S', '2024-07-14', 'Basica', 'Mensual'),
('39438776W', '2024-08-15', 'Basica', 'Mensual'),
('44334003B', '2024-07-13', 'Basica', 'Anual'),
('24769344Z', '2024-07-14', 'Premium', 'Trimestral');


INSERT INTO MEMBRESIA (dni_miembro, fecha_alta, modalidad, periodicidad) VALUES
('49408919V', '2024-09-10', 'Premium', 'Anual'),
('20666769G', '2024-10-05', 'Estudiante', 'Trimestral'),
('92273426R', '2024-11-01', 'Basica', 'Mensual'),
('97216555V', '2024-08-25', 'Estudiante', 'Mensual'),
('22262846B', '2024-10-22', 'Premium', 'Trimestral'),
('62353184D', '2024-11-15', 'Basica', 'Anual'),
('81036346V', '2024-11-20', 'Premium', 'Mensual'),
('76812574T', '2024-09-13', 'Basica', 'Trimestral'),
('52520712V', '2024-08-25', 'Estudiante', 'Mensual'),
('66622721C', '2024-10-18', 'Estudiante', 'Trimestral'),
('57133882N', '2024-09-30', 'Basica', 'Mensual'),
('73821342U', '2024-11-05', 'Premium', 'Mensual'),
('10620071F', '2024-12-10', 'Estudiante', 'Anual'),
('25997234Y', '2024-10-15', 'Premium', 'Trimestral'),
('20521929V', '2024-12-05', 'Estudiante', 'Anual');



-- INSERT PAGOS
INSERT INTO PAGO (dni_miembro, monto, fecha, concepto, metodo_pago) VALUES 
('49408919V', 24.99, '2024-07-29', 'Mensualidad de gimnasio', 'Efectivo'),
('49408919V', 24.99, '2024-08-29', 'Mensualidad de gimnasio', 'Transferencia'),
('49408919V', 24.99, '2024-09-29', 'Mensualidad de gimnasio', 'Tarjeta'),
('49408919V', 24.99, '2024-10-29', 'gimnasio', 'Efectivo'),
('49408919V', 24.99, '2024-11-29', 'gimnasio', 'Transferencia'),
('49408919V', 24.99, '2024-12-29', 'Mensualidad de gimnasio', 'Tarjeta'),
('20666769G', 19.99, '2024-07-14', 'Mensualidad de gimnasio', 'Efectivo'),
('20666769G', 19.99, '2024-08-14', 'Mensualidad de gimnasio', 'Transferencia'),
('20666769G', 19.99, '2024-09-14', 'Mensualidad', 'Tarjeta'),
('20666769G', 19.99, '2024-10-14', 'Mensualidad de gimnasio', 'Efectivo'),
('20666769G', 19.99, '2024-11-14', 'gimnasio', 'Transferencia'),
('20666769G', 19.99, '2024-12-14', 'Mensualidad de gimnasio', 'Tarjeta'),
('92273426R', 89.99, '2024-07-04', 'Mensualidad de gimnasio', 'Efectivo'),
('92273426R', 89.99, '2024-10-04', 'Mensualidad de gimnasio', 'Transferencia'),
('97216555V', 199.99, '2024-11-01', 'Mensualidad de gimnasio', 'Tarjeta'),
('22262846B', 34.99, '2024-07-10', 'gimnasio', 'Efectivo'),
('22262846B', 34.99, '2024-08-10', 'Mensualidad de gimnasio', 'Transferencia'),
('22262846B', 34.99, '2024-09-10', 'Mensualidad de gimnasio', 'Tarjeta'),
('22262846B', 34.99, '2024-10-10', 'Mensualidad de gimnasio', 'Efectivo'),
('22262846B', 34.99, '2024-11-10', 'gimnasio', 'Transferencia'),
('22262846B', 34.99, '2024-12-10', 'Mensualidad de gimnasio', 'Tarjeta'),
('62353184D', 89.99, '2024-07-15', 'Mensualidad de gimnasio', 'Efectivo'),
('62353184D', 89.99, '2024-10-15', 'Mensualidad de gimnasio', 'Transferencia'),
('81036346V', 69.99, '2024-07-30', 'Mensualidad de gimnasio', 'Tarjeta'),
('81036346V', 69.99, '2024-10-30', 'Mensualidad de gimnasio', 'Efectivo'),
('76812574T', 89.99, '2024-07-05', 'Mensualidad', 'Transferencia'),
('76812574T', 89.99, '2024-10-05', 'Mensualidad gimnasio', 'Tarjeta'),
('52520712V', 34.99, '2024-07-04', 'Mensualidad', 'Efectivo'),
('52520712V', 34.99, '2024-08-04', 'Mensualidad', 'Transferencia'),
('52520712V', 34.99, '2024-09-04', 'Mensualidad de gimnasio', 'Tarjeta'),
('52520712V', 34.99, '2024-10-04', 'gimnasio', 'Efectivo'),
('52520712V', 34.99, '2024-11-04', 'Mensualidad de gimnasio', 'Transferencia'),
('52520712V', 34.99, '2024-12-04', 'Mensualidad de gimnasio', 'Tarjeta'),
('66622721C', 54.99, '2024-07-24', 'gimnasio', 'Efectivo'),
('66622721C', 54.99, '2024-10-24', 'Mensualidad de gimnasio', 'Transferencia'),
('57133882N', 299.99, '2024-08-06', 'gimnasio', 'Tarjeta'),
('73821342U', 199.99, '2024-07-18', 'Mensualidad de gimnasio', 'Efectivo'),
('10620071F', 89.99, '2024-07-18', 'Mensualidad de gimnasio', 'Transferencia'),
('10620071F', 89.99, '2024-10-18', 'Mensualidad ', 'Tarjeta'),
('25997234Y', 89.99, '2024-07-09', 'Mensualidad gimnasio', 'Efectivo'),
('25997234Y', 89.99, '2024-10-09', 'Mensualidad de gimnasio', 'Transferencia'),
('20521929V', 69.99, '2024-07-07', 'Mensualidad de gimnasio', 'Tarjeta'),
('20521929V', 69.99, '2024-10-07', 'Mensualidad de gimnasio', 'Efectivo'),
('73382988B', 54.99, '2024-07-25', 'Mensualidad gimnasio', 'Transferencia'),
('73382988B', 54.99, '2024-10-25', 'Mensualidad', 'Tarjeta'),
('63878133G', 54.99, '2024-07-19', 'Mensualidad', 'Efectivo'),
('63878133G', 54.99, '2024-10-19', 'Mensualidad', 'Transferencia'),
('21272498H', 34.99, '2024-10-19','Mensualidad de gimnasio', 'Tarjeta'),
('21272498H', 34.99, '2024-08-13', 'Mensualidad', 'Efectivo'),
('21272498H', 34.99, '2024-09-13', 'Mensualidad de gimnasio', 'Transferencia'),
('21272498H', 34.99, '2024-10-13', 'gimnasio', 'Tarjeta'),
('21272498H', 34.99, '2024-11-13', 'Mensualidad de gimnasio', 'Efectivo'),
('21272498H', 34.99, '2024-12-13', 'Mensualidad de gimnasio', 'Transferencia'),
('53644171R', 69.99, '2024-07-28', 'Mensualidad de gimnasio', 'Tarjeta'),
('53644171R', 69.99, '2024-10-28', 'gimnasio', 'Efectivo'),
('22600989K', 24.99, '2024-07-07', 'Mensualidad de gimnasio', 'Transferencia'),
('22600989K', 24.99, '2024-08-07', 'Mensualidad de gimnasio', 'Tarjeta'),
('22600989K', 24.99, '2024-09-07', 'Mensualidad de gimnasio', 'Efectivo'),
('22600989K', 24.99, '2024-10-07', 'gimnasio', 'Transferencia'),
('22600989K', 24.99, '2024-11-07', 'Mensualidad de gimnasio', 'Tarjeta'),
('22600989K', 24.99, '2024-12-07', 'Mensualidad gimnasio', 'Efectivo'),
('44359459L', 249.99, '2024-11-23', 'Mensualidad ', 'Transferencia'),
('87910499O', 199.99, '2024-07-17', 'Mensualidad de gimnasio', 'Tarjeta'),
('84860906C', 54.99, '2025-12-19', 'gimnasio', 'Efectivo'),
('38907020E', 199.99, '2024-11-26', 'Mensualidad de gimnasio', 'Transferencia'),
('74995224Y', 89.99, '2024-07-18', 'Mensualidad de gimnasio', 'Tarjeta'),
('74995224Y', 89.99, '2024-10-10', 'Mensualidad de gimnasio', 'Efectivo'),
('31812970A', 299.99, '2024-10-06', 'Mensualidad de gimnasio', 'Transferencia'),
('97365377S', 54.99, '2024-10-15', 'Mensualidad de gimnasio', 'Tarjeta'),
('40400294M', 24.99, '2024-11-17', 'Mensualidad de gimnasio', 'Efectivo'),
('40400294M', 24.99, '2024-12-17', 'Mensualidad de gimnasio', 'Transferencia'),
('90250591S', 54.99, '2024-08-03', 'Mensualidad de gimnasio', 'Tarjeta'),
('90250591S', 54.99, '2024-11-03', 'Mensualidad de gimnasio', 'Efectivo'),
('23990193E', 299.99, '2024-08-29', 'Mensualidad de gimnasio', 'Transferencia'),
('71985552Q', 19.99, '2024-08-10', 'Mensualidad de gimnasio', 'Tarjeta'),
('71985552Q', 19.99, '2024-09-10', 'Mensualidad de gimnasio', 'Efectivo'),
('22466443P', 19.99, '2024-10-10', 'Mensualidad de gimnasio', 'Transferencia'),
('22466443P', 89.99, '2024-11-10', 'Mensualidad de gimnasio', 'Tarjeta'),
('22466443P', 89.99, '2024-12-10', 'Membresía anual', 'Efectivo'),
('42222003N', 69.99, '2024-07-05', 'Mensualidad de gimnasio', 'Transferencia'),
('42222003N', 69.99, '2024-10-05', 'Mensualidad de gimnasio', 'Tarjeta'),
('73471936Z', 69.99, '2024-11-17', 'Membresía trimestral', 'Efectivo'),
('61069024K', 19.99, '2024-09-19', 'Mensualidad básica', 'Transferencia'),
('61069024K', 19.99, '2024-10-19', 'Mensualidad básica', 'Tarjeta'),
('61069024K', 19.99, '2024-11-19', 'Mensualidad básica', 'Efectivo'),
('61069024K', 19.99, '2024-12-19', 'Mensualidad básica', 'Transferencia'),
('91664876U', 19.99, '2024-08-19', 'Mensualidad básica', 'Tarjeta'),
('91664876U', 19.99, '2024-09-19', 'Mensualidad básica', 'Efectivo'),
('91664876U', 19.99, '2024-10-19', 'Mensualidad básica', 'Transferencia'),
('91664876U', 19.99, '2024-11-19', 'Mensualidad básica', 'Tarjeta'),
('91664876U', 19.99, '2024-12-19', 'Mensualidad básica', 'Efectivo'),
('89982983J', 89.99, '2024-09-29', 'Membresía premium', 'Transferencia'),
('89982983J', 89.99, '2024-12-29', 'Membresía premium', 'Tarjeta'),
('56685730M', 199.99, '2024-12-05', 'Membresía anual', 'Efectivo'),
('70085559Y', 69.99, '2024-09-29', 'Mensualidad de gimnasio', 'Transferencia'),
('70085559Y', 69.99, '2024-12-29', 'Mensualidad de gimnasio', 'Tarjeta'),
('84414382Z', 89.99, '2024-11-27', 'Membresía trimestral', 'Efectivo'),
('77049520Z', 299.99, '2024-11-21', 'Membresía anual', 'Transferencia'),
('65976536V', 54.99, '2024-12-19', 'Mensualidad básica', 'Tarjeta'),
('32104425P', 299.99, '2024-11-20', 'Membresía anual', 'Efectivo'),
('54366766P', 54.99, '2024-10-02', 'Mensualidad básica', 'Transferencia'),
('47736040V', 69.99, '2024-07-05', 'Mensualidad de gimnasio', 'Tarjeta'),
('47736040V', 69.99, '2024-10-05', 'Mensualidad de gimnasio', 'Efectivo'),
('62955721D', 54.99, '2024-08-19', 'Mensualidad básica', 'Transferencia'),
('62955721D', 54.99, '2024-12-19', 'Mensualidad básica', 'Tarjeta'),
('17326011X', 54.99, '2024-11-18', 'Mensualidad básica', 'Efectivo'),
('97227573Y', 299.99, '2024-08-10', 'Membresía anual', 'Transferencia'),
('14883602B', 299.99, '2024-11-28', 'Membresía anual', 'Tarjeta'),
('18607864L', 54.99, '2024-12-16', 'Mensualidad básica', 'Efectivo'),
('59854299F', 89.99, '2024-12-02', 'Membresía trimestral', 'Transferencia'),
('87949651G', 24.99, '2024-08-18', 'Mensualidad básica', 'Tarjeta'),
('87949651G', 24.99, '2024-09-18', 'Mensualidad básica', 'Efectivo'),
('87949651G', 24.99, '2024-10-18', 'Mensualidad básica', 'Transferencia'),
('87949651G', 24.99, '2024-11-18', 'Mensualidad básica', 'Tarjeta'),
('87949651G', 24.99, '2024-12-18', 'Mensualidad básica', 'Efectivo'),
('75366790U', 299.99, '2024-09-28', 'Membresía anual', 'Transferencia'),
('85425351P', 34.99, '2024-12-22', 'Mensualidad de gimnasio', 'Tarjeta'),
('11894841Z', 89.99, '2024-11-10', 'Membresía trimestral', 'Efectivo'),
('64005584W', 24.99, '2024-10-02', 'Mensualidad básica', 'Transferencia'),
('64005584W', 24.99, '2024-11-02', 'Mensualidad básica', 'Tarjeta'),
('64005584W', 24.99, '2024-12-02', 'Mensualidad básica', 'Efectivo'),
('77608882L', 249.99, '2024-08-17', 'Membresía anual', 'Transferencia'),
('75634968E', 54.99, '2024-12-05', 'Mensualidad básica', 'Tarjeta'),
('11679526T', 54.99, '2024-10-24', 'Mensualidad básica', 'Efectivo'),
('21176202K', 34.99, '2024-12-21', 'Mensualidad de gimnasio', 'Transferencia'),
('63603967N', 54.99, '2024-12-20', 'Mensualidad básica', 'Tarjeta'),
('96540292X', 69.99, '2024-07-06', 'Mensualidad de gimnasio', 'Efectivo'),
('96540292X', 69.99, '2024-10-06', 'Mensualidad de gimnasio', 'Transferencia'),
('84756262G', 54.99, '2024-12-28', 'Mensualidad básica', 'Tarjeta'),
('58299159R', 89.99, '2024-10-23', 'Membresía trimestral', 'Efectivo'),
('80557224I', 69.99, '2024-10-26', 'Mensualidad de gimnasio', 'Transferencia'),
('46978171S', 89.99, '2024-11-20', 'Membresía trimestral', 'Tarjeta'),
('43917512W', 69.99, '2024-11-01', 'Mensualidad de gimnasio', 'Efectivo'),
('87835593B', 89.99, '2024-09-03', 'Membresía premium', 'Transferencia'),
('87835593B', 89.99, '2024-12-03', 'Membresía premium', 'Tarjeta'),
('53623387I', 54.99, '2024-10-11', 'Mensualidad básica', 'Efectivo'),
('43776826J', 54.99, '2024-09-17', 'Mensualidad básica', 'Transferencia'),
('43776826J', 54.99, '2024-12-17', 'Mensualidad básica', 'Tarjeta'),
('99699754C', 34.99, '2024-08-01', 'Mensualidad de gimnasio', 'Efectivo'),
('99699754C', 34.99, '2024-09-01', 'Mensualidad de gimnasio', 'Transferencia'),
('99699754C', 34.99, '2024-10-01', 'Mensualidad de gimnasio', 'Tarjeta'),
('99699754C', 34.99, '2024-11-01', 'Mensualidad de gimnasio', 'Efectivo'),
('99699754C', 34.99, '2024-12-01', 'Mensualidad de gimnasio', 'Transferencia'),
('11739777C', 24.99, '2024-12-23', 'Mensualidad básica', 'Tarjeta'),
('77272699J', 89.99, '2024-07-18', 'Membresía trimestral', 'Efectivo'),
('77272699J', 89.99, '2024-10-18', 'Membresía trimestral', 'Transferencia'),
('58927545A', 24.99, '2024-11-04', 'Mensualidad básica', 'Tarjeta'),
('58927545A', 24.99, '2024-12-04', 'Mensualidad básica', 'Efectivo'),
('64377418V', 34.99, '2024-09-23', 'Mensualidad de gimnasio', 'Transferencia'),
('64377418V', 34.99, '2024-10-23', 'Mensualidad de gimnasio', 'Tarjeta'),
('64377418V', 34.99, '2024-11-22', 'Mensualidad de gimnasio', 'Efectivo'),
('64377418V', 34.99, '2024-12-22', 'Mensualidad de gimnasio', 'Transferencia'),
('90565519H', 54.99, '2024-10-01', 'Mensualidad básica', 'Tarjeta'),
('45274925S', 24.99, '2024-09-25', 'Mensualidad básica', 'Efectivo'),
('45274925S', 24.99, '2024-10-25', 'Mensualidad básica', 'Transferencia'),
('45274925S', 24.99, '2024-11-24', 'Mensualidad básica', 'Tarjeta'),
('45274925S', 24.99, '2024-12-24', 'Mensualidad básica', 'Efectivo'),
('39438776W', 24.99, '2024-09-28', 'Mensualidad básica', 'Transferencia'),
('39438776W', 24.99, '2024-10-28', 'Mensualidad básica', 'Tarjeta'),
('39438776W', 24.99, '2024-11-27', 'Mensualidad básica', 'Efectivo'),
('39438776W', 24.99, '2024-12-27', 'Mensualidad básica', 'Transferencia'),
('44334003B', 249.99, '2024-07-15', 'Membresía anual', 'Tarjeta'),
('24769344Z', 89.99, '2024-07-13', 'Membresía trimestral', 'Efectivo'),
('24769344Z', 89.99, '2024-10-13', 'Membresía trimestral', 'Transferencia');






-- INSERT EMPLEADO
INSERT INTO EMPLEADO (dni, nombre, apellidos, telefono, turno, salario) VALUES
('18344117B', 'Noelia', 'Buendía Santos', '612345678', 'Mañana', 1295),
('73715321W', 'Obdulia', 'Villalba Pérez', '623456789', 'Tarde', 1466),
('81784246Q', 'Alma', 'Maldonado López', '634567891', 'Tarde', 1636),
('74204780W', 'Albano', 'Gallardo Ruiz', '645678912', 'Mañana', 1610),
('15272060H', 'Rosario', 'Reyes Fernández', '656789123', 'Mañana', 1572),
('48984895Z', 'Maricruz', 'Ledesma García', '667891234', 'TARDE', 1628),
('21012337X', 'Sebastián', 'Luz Martínez', '678912345', 'Mañana', 1654),
('75854008T', 'Timoteo', 'Baquero Hernández', '689123456', 'Mañana', 1371),
('61881711O', 'Chus', 'Luís Sánchez', '691234567', 'Tarde', 1370),
('97193067D', 'Inés', 'Muro Torres', '702345678', 'Mañana', 1588),
('81772723Z', 'Maricruz', 'Blazquez Ramírez', '713456789', 'Mañana', 1711),
('52743934D', 'Marisol', 'Solsona Molina', '724567891', 'Tarde', 1666),
('39506834J', 'Jacinto', 'Casal Moreno', '735678912', 'Tarde', 1666),
('34782057Z', 'Juan José', 'Escolano Cruz', '746789123', 'Mañana', 1272),
('42194635I', 'Arsenio', 'Bárcena Ríos', '757891234', 'Tarde', 1498),
('22251966T', 'Bienvenida', 'Romeu Navarro', '768912345', 'Mañana', 1304),
('74596331L', 'Eutimio', 'Capdevila Ortega', '779123456', 'Mañana', 1543),
('45392882W', 'Judith', 'Landa Delgado', '781234567', 'Mañana', 1562),
('34972023A', 'Ani', 'Solsona Castro', '792345678', 'Tarde', 1716),
('71456547O', 'Abril', 'Duque Gil', '803456789', 'Tarde', 1513),
('41874728P', 'Toribio', 'Amat Iglesias', '814567891', 'Mañana', 1721),
('51968451Y', 'Lucio', 'Beltran Montero', '825678912', 'Tarde', 1789),
('19848252B', 'Alexandra', 'Duarte Fuentes', '836789123', 'Mañana', 1691),
('19144273T', 'Lara', 'Alsina Pascual', '847891234', 'Tarde', 1534),
('71004105C', 'Juan José', 'Cortés Lara', '858912345', 'Tarde', 1559),
('62605684N', 'Inés', 'Orozco Santana', '869123456', 'Tarde', 1614),
('37401294A', 'Emiliano', 'Cabrero Pardo', '871234567', 'Mañana', 1746);


-- INSERT RECEPCIONISTAS
INSERT INTO RECEPCIONISTA (dni, usuario_sistema) VALUES
('18344117B', 'quesadaraul'),
('73715321W', 'escrivafabricio'),
('75854008T', 'merchevillar'),
('61881711O', 'joan86');

-- INSERT ATIENDE
INSERT INTO ATIENDE (dni_recepcionista, dni_miembro, motivo, descripcion, fecha, hora) VALUES
('18344117B', '10620071F', 'Problema técnico', 'La máquina de cardio no está funcionando correctamente.', '2024-12-15', '14:30:27'),
('18344117B', '11679526T', 'Consulta de servicio', 'Pregunta sobre los horarios de clases de yoga.', '2024-10-25', '09:45:12'),
('75854008T', '11739777C', 'Reparación', 'Problema con la máquina de pesas en el área de musculación.', '2024-12-24', '18:15:45'),
('18344117B', '11894841Z', 'Solicitud de información', 'Solicita información sobre los tipos de membresías disponibles.', '2024-11-12', '11:00:53'),
('18344117B', '14883602B', 'Asesoramiento', 'Solicita consejo sobre cómo mejorar su rutina de entrenamiento.', '2024-10-01', '07:30:18'),
('73715321W', '17326011X', 'Consulta de servicio', 'Inquietudes sobre las políticas de cancelación de clases.', '2024-11-20', '16:50:34'),
('75854008T', '18607864L', 'Problema técnico', 'No se puede acceder al sistema de reservas de clases.', '2024-12-20', '10:10:59'),
('75854008T', '20521929V', 'Solicitud de información', 'Solicitud de detalles sobre los programas de nutrición disponibles.', '2024-11-05', '13:20:07'),
('18344117B', '20666769G', 'Reparación', 'La máquina de cardio tiene fallos en el sistema de velocidad.', '2024-09-01', '08:45:22'),
('73715321W', '21176202K', 'Consulta de servicio', 'Consulta sobre los entrenadores disponibles para clases privadas.', '2024-12-22', '19:00:41'),
('75854008T', '22262846B', 'Asesoramiento', 'Petición de asistencia para armar una rutina personalizada de ejercicios.', '2024-08-01', '12:15:36'),
('61881711O', '22466443P', 'Problema técnico', 'La conexión con el sistema de control de acceso está fallando.', '2024-07-15', '17:30:14'),
('18344117B', '23990193E', 'Consulta de servicio', 'Pregunta sobre los horarios de atención en fin de semana.', '2024-09-25', '09:00:49'),
('18344117B', '24769344Z', 'Reparación', 'El equipo de pesas está dañado y necesita reparación.', '2024-07-20', '14:00:28'),
('18344117B', '25997234Y', 'Asesoramiento', 'Asesoría sobre cómo aumentar la resistencia en el entrenamiento de fuerza.', '2024-12-23', '18:45:55'),
('73715321W', '31812970A', 'Solicitud de información', 'Solicita detalles sobre la política de membresías familiares.', '2024-07-05', '10:30:03'),
('18344117B', '32104425P', 'Reparación', 'Las colchonetas en el área de yoga están deterioradas.', '2024-07-20', '15:20:17'),
('73715321W', '38907020E', 'Consulta de servicio', 'Consulta sobre los tipos de clases de meditación disponibles.', '2024-07-20', '11:10:46'),
('75854008T', '39438776W', 'Asesoramiento', 'Necesita recomendación sobre rutinas para perder peso.', '2024-07-25', '07:00:39'),
('18344117B', '40400294M', 'Reparación', 'El aire acondicionado en el área de entrenamiento está fallando.', '2024-08-20', '16:00:21'),
('18344117B', '42222003N', 'Problema técnico', 'Error al intentar reservar una clase en el sistema.', '2024-07-07', '12:45:10'),
('18344117B', '43776826J', 'Consulta de servicio', 'Problemas con la aplicación para reservar clases en línea.', '2024-09-20', '13:50:44'),
('73715321W', '44334003B', 'Asesoramiento', 'Consulta sobre cómo mejorar la flexibilidad y evitar lesiones.', '2024-08-20', '09:30:52'),
('61881711O', '44359459L', 'Reparación', 'El sistema de sonido en el área de fitness no funciona correctamente.', '2024-09-05', '17:15:33'),
('18344117B', '45274925S', 'Consulta de servicio', 'Duda sobre las opciones de pago para las membresías.', '2024-10-10', '10:00:58'),
('73715321W', '46978171S', 'Reparación', 'Falla en la maquinaria de la zona de cardio.', '2024-07-25', '14:45:09'),
('75854008T', '47736040V', 'Asesoramiento', 'Asesoría sobre ejercicios para mejorar la postura durante el entrenamiento.', '2024-07-10', '08:20:24'),
('61881711O', '49408919V', 'Consulta de servicio', 'Consulta sobre las opciones de entrenamiento personalizado.', '2024-07-10', '11:30:47'),
('73715321W', '52520712V', 'Reparación', 'Problema con el sistema de acceso en la entrada principal del gimnasio.', '2024-08-15', '16:30:16'),
('73715321W', '53623387I', 'Consulta de servicio', 'Consulta sobre los horarios de clases de natación.', '2024-10-20', '12:00:38'),
('75854008T', '53644171R', 'Asesoramiento', 'Solicitud de ayuda para planificar un régimen de entrenamiento intensivo.', '2024-08-07', '19:30:51'),
('61881711O', '54366766P', 'Reparación', 'Falla en las máquinas de pesas, necesitan ser reparadas urgentemente.', '2024-10-10', '15:45:26'),
('18344117B', '56685730M', 'Consulta de servicio', 'Duda sobre las tarifas de las clases de yoga.', '2024-10-30', '10:15:14'),
('73715321W', '58299159R', 'Problema técnico', 'Fallo en el sistema de videoconferencias para clases virtuales.', '2024-10-25', '14:20:47'),
('75854008T', '59854299F', 'Consulta de servicio', 'Consulta sobre el proceso de inscripción a eventos especiales del gimnasio.', '2024-12-10', '18:00:32'),
('61881711O', '61069024K', 'Asesoramiento', 'Consejos sobre cómo combinar cardio y pesas en una rutina eficiente.', '2024-07-07', '07:50:19'),
('18344117B', '62353184D', 'Reparación', 'Falla en los equipos de entrenamiento funcional.', '2024-09-20', '12:30:05'),
('73715321W', '62955721D', 'Consulta de servicio', 'Pregunta sobre las opciones de clases grupales para principiantes.', '2024-08-25', '16:10:48'),
('73715321W', '63603967N', 'Asesoramiento', 'Asistencia con las configuraciones para entrenamiento de alta intensidad.', '2024-12-25', '20:00:57'),
('61881711O', '63878133G', 'Problema técnico', 'La máquina de pesas está fuera de servicio.', '2024-07-30', '09:00:29');



-- INSERT ENTRENADORES
INSERT INTO ENTRENADOR (dni, especialidad) VALUES
('97193067D', 'Entrenador personal'),
('81784246Q', 'Instructor de pilates'),
('74204780W', 'Entrenador de fuerza'),
('15272060H', 'Nutricionista deportiva'),
('48984895Z', 'Entrenador personal'),
('21012337X', 'Instructor de pilates'),
('81772723Z', 'Entrenador de fuerza'),
('52743934D', 'Nutricionista deportiva'),
('39506834J', 'Entrenador personal'),
('74596331L', 'Entrenador de fuerza'),
('45392882W', 'Instructor de pilates'),
('34972023A', 'Nutricionista deportiva'),
('71456547O', 'Entrenador personal'),
('41874728P', 'Psicólogo deportivo'),
('51968451Y', 'Entrenador de fuerza'),
('19848252B', 'Especialista en crossfit'),
('19144273T', 'Entrenador personal'),
('71004105C', 'Entrenador de fuerza'),
('62605684N', 'Especialista en crossfit'),
('37401294A', 'Psicólogo deportivo');


-- INSERT RUTINA
INSERT INTO RUTINA (tipo, nivel) VALUES
('Entrenamiento de movilidad articular', 'Principiante'),
('Circuito de fuerza en máquinas', 'Intermedio'),
('Entrenamiento de levantamiento olímpico', 'Avanzado'),
('Sesión de estiramientos activos', 'Principiante'),
('Rutina de pesas libres', 'Intermedio'),
('Plan de hipertrofia avanzada', 'Avanzado'),
('Entrenamiento de equilibrio y coordinación', 'Principiante'),
('Carrera en cinta con intervalos', 'Intermedio'),
('Sprints de alta intensidad', 'Avanzado'),
('Entrenamiento básico con maquinas', 'Principiante'),
('Entrenamiento de resistencia con pesas', 'Intermedio'),
('Entrenamiento metabólico avanzado', 'Avanzado'),
('Sesión introductoria de spinning', 'Principiante'),
('Clase de spinning con subidas simuladas', 'Intermedio'),
('Clase de spinning extremo', 'Avanzado'),
('Rutina de calistenia para principiantes', 'Principiante'),
('Rutina intermedia de calistenia', 'Intermedio'),
('Calistenia con ejercicios de fuerza avanzada', 'Avanzado'),
('Sesión de relajación guiada', 'Principiante'),
('Técnicas avanzadas de respiración para atletas', 'Avanzado');



INSERT INTO ASIGNA (dni_miembro, tipo, nivel, dni_entrenador, fecha_comienzo, estado, duracion_semana) VALUES
('76812574T', 'Entrenamiento de movilidad articular', 'Principiante', '97193067D', '2024-11-20', 'En progreso', 4),
('14883602B', 'Circuito de fuerza en máquinas', 'Intermedio', '81784246Q', '2024-10-15', 'Completada', 6),
('53623387I', 'Entrenamiento de levantamiento olímpico', 'Avanzado', '15272060H', '2024-08-01', 'Suspendida', 5),
('84756262G', 'Sesión de estiramientos activos', 'Principiante', '48984895Z', '2024-12-01', 'En progreso', 7),
('89982983J', 'Rutina de pesas libres', 'Intermedio', '21012337X', '2024-07-20', 'Completada', 4),
('11679526T', 'Plan de hipertrofia avanzada', 'Avanzado', '39506834J', '2024-11-10', 'En progreso', 3),
('46978171S', 'Entrenamiento de equilibrio y coordinación', 'Principiante', '74596331L', '2024-06-30', 'Suspendida', 8),
('73471936Z', 'Carrera en cinta con intervalos', 'Intermedio', '45392882W', '2024-07-15', 'En progreso', 4),
('54366766P', 'Sprints de alta intensidad', 'Avanzado', '41874728P', '2024-11-05', 'Completada', 6),
('84414382Z', 'Entrenamiento básico con maquinas', 'Principiante', '51968451Y', '2024-09-30', 'En progreso', 7),
('22262846B', 'Entrenamiento de resistencia con pesas', 'Intermedio', '19848252B', '2024-12-20', 'Suspendida', 3),
('97227573Y', 'Entrenamiento metabólico avanzado', 'Avanzado', '71004105C', '2024-07-25', 'En progreso', 6),
('91664876U', 'Sesión introductoria de spinning', 'Principiante', '62605684N', '2024-10-28', 'Completada', 5),
('63878133G', 'Clase de spinning con subidas simuladas', 'Intermedio', '97193067D', '2024-06-15', 'Suspendida', 4),
('64005584W', 'Clase de spinning extremo', 'Avanzado', '81784246Q', '2024-07-10', 'En progreso', 8),
('81036346V', 'Plan de hipertrofia avanzada', 'Avanzado', '15272060H', '2024-08-15', 'Completada', 7),
('85425351P', 'Entrenamiento de equilibrio y coordinación', 'Principiante', '48984895Z', '2024-10-05', 'En progreso', 3),
('20666769G', 'Carrera en cinta con intervalos', 'Intermedio', '21012337X', '2024-06-20', 'Suspendida', 6),
('99699754C', 'Clase de spinning extremo', 'Avanzado', '39506834J', '2024-11-30', 'En progreso', 5),
('43776826J', 'Circuito de fuerza en máquinas', 'Intermedio', '74596331L', '2024-10-20', 'Completada', 7),
('22600989K', 'Entrenamiento de movilidad articular', 'Principiante', '45392882W', '2024-12-01', 'Suspendida', 4),
('59854299F', 'Entrenamiento metabólico avanzado', 'Avanzado', '41874728P', '2024-09-10', 'En progreso', 8),
('31812970A', 'Entrenamiento de levantamiento olímpico', 'Avanzado', '51968451Y', '2024-07-05', 'Completada', 6),
('75366790U', 'Sesión de estiramientos activos', 'Principiante', '19848252B', '2024-11-15', 'Suspendida', 3),
('77049520Z', 'Sesión de estiramientos activos', 'Principiante', '71004105C', '2024-09-25', 'En progreso', 4),
('77608882L', 'Plan de hipertrofia avanzada', 'Avanzado', '62605684N', '2024-08-20', 'Completada', 5),
('11739777C', 'Entrenamiento de equilibrio y coordinación', 'Principiante', '97193067D', '2024-10-10', 'Suspendida', 7),
('20521929V', 'Clase de spinning con subidas simuladas', 'Intermedio', '81784246Q', '2024-07-01', 'En progreso', 3),
('32104425P', 'Clase de spinning extremo', 'Avanzado', '15272060H', '2024-11-25', 'Completada', 6),
('63603967N', 'Circuito de fuerza en máquinas', 'Intermedio', '48984895Z', '2024-06-12', 'En progreso', 8),
('25997234Y', 'Entrenamiento de movilidad articular', 'Principiante', '21012337X', '2024-08-25', 'Completada', 7),
('96540292X', 'Plan de hipertrofia avanzada', 'Avanzado', '39506834J', '2024-12-10', 'Suspendida', 5),
('49408919V', 'Sesión introductoria de spinning', 'Principiante', '74596331L', '2024-11-01', 'En progreso', 4),
('87949651G', 'Clase de spinning con subidas simuladas', 'Intermedio', '45392882W', '2024-09-18', 'Completada', 6),
('97216555V', 'Clase de spinning extremo', 'Avanzado', '41874728P', '2024-06-22', 'Suspendida', 8);


-- INSERT MANTENIMIENTO
INSERT INTO MANTENIMIENTO (dni) VALUES
('34782057Z'),
('42194635I'),
('22251966T');


-- SALA
INSERT INTO SALA (nombre_sala, dni_mantenimiento, capacidad) VALUES
('Musculacion', '42194635I', 30),
('Pesos libres', '22251966T', 25),
('Vestuario Masculino', '34782057Z', 40),
('Vestuario Femenino', '22251966T', 40),
("Sala agility","42194635I",20),
("Sala speed","34782057Z",15);


-- INSERT CLASE
INSERT INTO CLASE (nombre, sala) VALUES
('Yoga', "Sala agility"),
('Pilates', "Sala agility"),
('Boxeo', "Sala agility"),
('Spinning', "Sala speed"),
('Zumba', "Sala agility");

INSERT INTO SESION (nombre_clase, fecha, hora_inicio, hora_fin, sala) VALUES
('Yoga', '2025-06-10', '08:00:00', '09:00:00', 'Sala Agility'),
('Pilates', '2025-06-11', '09:30:00', '10:30:00', 'Sala Agility'),
('Boxeo', '2025-06-12', '11:00:00', '12:00:00', 'Sala Agility'),
('Spinning', '2025-06-13', '17:00:00', '18:00:00', 'Sala Speed'),
('Zumba', '2025-06-14', '18:30:00', '19:30:00', 'Sala Agility'),
('Spinning', '2025-06-15', '17:00:00', '18:00:00', 'Sala Speed'),
('Pilates', '2025-06-16', '09:30:00', '10:30:00', 'Sala Agility'),
('Boxeo', '2025-06-17', '11:00:00', '12:00:00', 'Sala Agility'),
('Spinning', '2025-06-18', '14:00:00', '15:00:00', 'Sala Speed');


-- INSERT IMPARTE
INSERT INTO IMPARTE (dni_entrenador, nombre_clase, sala, hora_inicio, fecha) VALUES
('15272060H', 'Yoga', 'Sala Agility', '08:00:00', '2025-06-10'),
('19144273T', 'Pilates', 'Sala Agility', '09:30:00', '2025-06-11'),
('19848252B', 'Boxeo', 'Sala Agility', '11:00:00', '2025-06-12'),
('41874728P', 'Spinning', 'Sala Speed', '17:00:00', '2025-06-13'),
('34972023A', 'Zumba', 'Sala Agility', '18:30:00', '2025-06-14'),
('37401294A', 'Spinning', 'Sala Speed', '17:00:00', '2025-06-15'),
('39506834J', 'Pilates', 'Sala Agility', '09:30:00', '2025-06-16'),
('48984895Z', 'Boxeo', 'Sala Agility', '11:00:00', '2025-06-17'),
('48984895Z', 'Spinning', 'Sala Speed', '14:00:00', '2025-06-18');



-- PROVEEDOR
INSERT INTO PROVEEDOR (dni, nombre, apellidos, telefono, correo_electronico, direccion) VALUES
('12345678A', 'Pepe', 'García López', '600111222', 'contacto@proveedoresglobales.com', 'Calle Falsa 123'),
('23456789B', 'Federico', 'Martínez Ruiz', '600222333', 'ventas@distribucionesmarquez.com', 'Calle Real 456'),
('34567890C', 'Martina', 'Fernández Pérez', '600333444', 'info@abastecimientosdelta.com', 'Calle Luna 789'),
('45678901D', 'Gema', 'Gómez Hernández', '600444555', 'soporte@comercializadorasigma.com', 'Calle Sol 101'),
('56789012E', 'Angel', 'Díaz Sánchez', '600555666', 'pedidos@almacenesuniversal.com', 'Calle Mar 202'),
('67890123F', 'Pepa', 'Pérez Jiménez', '600666777', 'servicioalcliente@proveedorespaz.com', 'Calle Estrella 303'),
('78901234G', 'Mario', 'López Torres', '600777888', 'consultas@distribucionesvital.com', 'Calle Rosa 404'),
('89012345H', 'Ricardo', 'Sánchez Gil', '600888999', 'admin@grupologisticonorte.com', 'Calle Jazmín 505'),
('90123456I', 'Alejandro', 'Torres Ortega', '600999000', 'operaciones@abastecimientoseficientes.com', 'Calle Olivo 606'),
('01234567J', 'Alfonso', 'Gil Romero', '600000111', 'gerencia@logisticaintegrada.com', 'Calle Ciprés 707');


-- EQUIPO 
INSERT INTO EQUIPO (numero, nombre, nombre_sala, marca, estado, importe, fecha, dni_proveedor) VALUES
(1, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-04-10', '12345678A'),
(2, 'Bicicleta', 'Sala speed', 'Technogym', 'Roto', 1500, '2024-04-10', '12345678A'),
(3, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-04-15', '12345678A'),
(4, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-04-15', '12345678A'),
(5, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-04-20', '12345678A'),
(6, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-04-20', '12345678A'),
(7, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-05-05', '12345678A'),
(8, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-05-05', '12345678A'),
(9, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-05-10', '12345678A'),
(10, 'Bicicleta', 'Sala speed', 'Technogym', 'En buen estado', 1500, '2024-05-10', '12345678A'),
(1, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-06-01', '23456789B'),
(2, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-06-01', '23456789B'),
(3, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-06-10', '23456789B'),
(4, 'Caminadora', 'Sala speed', 'Life Strength', 'Roto', 2500, '2024-06-10', '23456789B'),
(5, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-06-15', '23456789B'),
(6, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-06-15', '23456789B'),
(7, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-07-05', '23456789B'),
(8, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-07-05', '23456789B'),
(9, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-07-15', '23456789B'),
(10, 'Caminadora', 'Sala speed', 'Life Strength', 'En buen estado', 2500, '2024-07-15', '23456789B'),
(1, 'Elíptica', 'Sala speed', 'Life Strength', 'En buen estado', 2000, '2024-05-25', '34567890C'),
(2, 'Elíptica', 'Sala speed', 'Life Strength', 'En reparacion', 2000, '2024-05-25', '34567890C'),
(3, 'Elíptica', 'Sala speed', 'Life Strength', 'En buen estado', 2000, '2024-06-05', '34567890C'),
(4, 'Elíptica', 'Sala speed', 'Life Strength', 'En buen estado', 2000, '2024-06-05', '34567890C'),
(5, 'Elíptica', 'Sala speed', 'Life Strength', 'En buen estado', 2000, '2024-06-20', '34567890C'),
(1, 'Prensa de piernas', 'Musculacion', 'Technogym', 'En buen estado', 3000, '2024-05-01', '45678901D'),
(2, 'Prensa de piernas', 'Musculacion', 'Technogym', 'En buen estado', 3000, '2024-05-01', '45678901D'),
(1, 'Press de banca', 'Musculacion', 'Pure Strength', 'En buen estado', 2500, '2024-05-15', '56789012E'),
(2, 'Press de banca', 'Musculacion', 'Pure Strength', 'Roto', 2500, '2024-05-15', '56789012E'),
(3, 'Press de banca', 'Musculacion', 'Pure Strength', 'En buen estado', 2500, '2024-06-01', '56789012E'),
(1, 'Máquina de remos', 'Musculacion', 'Technogym', 'En buen estado', 2300, '2024-06-10', '67890123F'),
(2, 'Máquina de remos', 'Musculacion', 'Technogym', 'En buen estado', 2300, '2024-06-10', '67890123F'),
(3, 'Máquina de remos', 'Musculacion', 'Technogym', 'En buen estado', 2300, '2024-06-20', '67890123F'),
(1, 'Polea', 'Musculacion', 'Life Strength', 'En buen estado', 2100, '2024-07-10', '78901234G'),
(2, 'Polea', 'Musculacion', 'Life Strength', 'En buen estado', 2100, '2024-07-10', '78901234G'),
(3, 'Polea', 'Musculacion', 'Life Strength', 'En buen estado', 2100, '2024-07-15', '78901234G'),
(4, 'Polea', 'Musculacion', 'Life Strength', 'En buen estado', 2100, '2024-07-15', '78901234G'),
(5, 'Polea', 'Musculacion', 'Life Strength', 'En reparacion', 2100, '2024-07-20', '78901234G'),
(1, 'Abductores', 'Musculacion', 'Technogym', 'En buen estado', 2800, '2024-08-01', '89012345H'),
(1, 'Aductores', 'Musculacion', 'Technogym', 'En buen estado', 2800, '2024-08-01', '89012345H'),
(1, 'Press militar', 'Musculacion', 'Life Strength', 'En buen estado', 2600, '2024-04-15', '90123456I'),
(2, 'Press militar', 'Musculacion', 'Life Strength', 'En buen estado', 2600, '2024-04-15', '90123456I'),
(1, 'Abdominales', 'Musculacion', 'Technogym', 'En buen estado', 2200, '2024-04-20', '01234567J'),
(1, 'Extensión cuádriceps', 'Musculacion', 'Technogym', 'En buen estado', 2400, '2024-05-01', '12345678A'),
(2, 'Extensión cuádriceps', 'Musculacion', 'Technogym', 'En buen estado', 2400, '2024-05-01', '12345678A'),
(1, 'Hip-thrust', 'Musculacion', 'Technogym', 'En buen estado', 2500, '2024-05-10', '23456789B'),
(1, 'Gemelos', 'Musculacion', 'Technogym', 'En buen estado', 2300, '2024-05-10', '34567890C'),
(1, 'Leg curl', 'Musculacion', 'Technogym', 'Roto', 2300, '2024-05-15', '45678901D'),
(1, 'Tracción dorsal', 'Musculacion', 'Pure Strength', 'En buen estado', 2500, '2024-05-20', '56789012E'),
(2, 'Tracción dorsal', 'Musculacion', 'Pure Strength', 'En buen estado', 2500, '2024-05-20', '56789012E'),
(1, 'Peck-deck invertido', 'Musculacion', 'Technogym', 'En buen estado', 2700, '2024-05-25', '67890123F'),
(1, 'Rack sentadillas', 'Musculacion', 'Technogym', 'En reparacion', 2800, '2024-06-01', '78901234G'),
(2, 'Rack sentadillas', 'Musculacion', 'Technogym', 'En buen estado', 2800, '2024-06-01', '78901234G'),
(1, 'Smith machine', 'Musculacion', 'Pure Strength', 'En buen estado', 3000, '2024-06-10', '89012345H'),
(2, 'Smith machine', 'Musculacion', 'Pure Strength', 'Roto', 3000, '2024-06-10', '89012345H'),
(1, 'Banco', 'Pesos libres', 'Pure Strength', 'En buen estado', 500, '2024-06-20', '90123456I'),
(2, 'Banco', 'Pesos libres', 'Pure Strength', 'En buen estado', 500, '2024-06-20', '90123456I'),
(3, 'Banco', 'Pesos libres', 'Pure Strength', 'En buen estado', 500, '2024-06-20', '90123456I'),
(4, 'Banco', 'Pesos libres', 'Pure Strength', 'En buen estado', 500, '2024-06-20', '90123456I'),
(5, 'Banco', 'Pesos libres', 'Pure Strength', 'En buen estado', 500, '2024-06-20', '90123456I'),
(1, 'Barra olímpica', 'Pesos libres', 'Pure strength', 'En buen estado', 40, '2024-07-15', '78901234G'),
(2, 'Barra olímpica', 'Pesos libres', 'Pure strength', 'En buen estado', 40, '2024-07-15', '78901234G'),
(3, 'Barra olímpica', 'Pesos libres', 'Pure strength', 'En buen estado', 40, '2024-07-15', '78901234G'),
(4, 'Barra olímpica', 'Pesos libres', 'Pure strength', 'En buen estado', 40, '2024-07-15', '78901234G'),
(5, 'Barra olímpica', 'Pesos libres', 'Pure strength', 'En buen estado', 40, '2024-07-15', '78901234G'),
(1, 'Barra ez', 'Pesos libres', 'Pure strength', 'En buen estado', 30, '2024-08-10', '89012345H'),
(2, 'Barra ez', 'Pesos libres', 'Pure strength', 'En buen estado', 30, '2024-08-10', '89012345H'),
(1, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-08-15', '90123456I'),
(2, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-08-15', '90123456I'),
(3, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-08-15', '90123456I'),
(4, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-04-15', '90123456I'),
(5, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-04-15', '90123456I'),
(6, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-04-20', '90123456I'),
(7, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-05-01', '01234567J'),
(8, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-05-01', '01234567J'),
(9, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-05-01', '01234567J'),
(10, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-05-15', '01234567J'),
(11, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-05-15', '01234567J'),
(12, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-06-10', '01234567J'),
(13, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-06-10', '01234567J'),
(14, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-06-20', '01234567J'),
(15, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-04-25', '12345678A'),
(16, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-04-25', '12345678A'),
(17, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-05-05', '12345678A'),
(18, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-05-05', '12345678A'),
(19, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-05-20', '12345678A'),
(20, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-05-20', '12345678A'),
(21, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-06-05', '12345678A'),
(22, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-06-05', '12345678A'),
(23, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-06-15', '12345678A'),
(24, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-06-15', '12345678A'),
(25, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-07-01', '23456789B'),
(26, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-07-01', '23456789B'),
(27, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-07-15', '23456789B'),
(28, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-07-15', '23456789B'),
(29, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-08-05', '23456789B'),
(30, 'Disco', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-08-05', '23456789B'),
(31, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-08-20', '23456789B'),
(32, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-08-20', '23456789B'),
(33, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-09-01', '23456789B'),
(34, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-09-01', '23456789B'),
(35, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-01', '34567890C'),
(36, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-01', '34567890C'),
(37, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-15', '34567890C'),
(38, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-15', '34567890C'),
(39, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-11-01', '34567890C'),
(40, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-11-01', '34567890C'),
(41, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-11-15', '34567890C'),
(42, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-11-15', '34567890C'),
(43, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-12-01', '34567890C'),
(44, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-12-01', '34567890C'),
(45, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-08-20', '23456789B'),
(46, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-09-01', '23456789B'),
(47, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-09-01', '23456789B'),
(48, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-01', '34567890C'),
(49, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-01', '34567890C'),
(50, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-10-15', '34567890C'),
(51, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-10-15', '34567890C'),
(52, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-11-01', '34567890C'),
(53, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-11-01', '34567890C'),
(54, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-11-15', '34567890C'),
(55, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-11-15', '34567890C'),
(56, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-12-01', '34567890C'),
(57, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-12-01', '34567890C'),
(58, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-12-01', '34567890C'),
(59, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-08-20', '23456789B'),
(60, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 80, '2024-09-01', '23456789B'),
(61, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-09-01', '23456789B'),
(62, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-10-01', '34567890C'),
(63, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-10-01', '34567890C'),
(64, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-10-15', '34567890C'),
(65, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-10-15', '34567890C'),
(66, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-11-01', '34567890C'),
(67, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-11-01', '34567890C'),
(68, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-11-15', '34567890C'),
(69, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-11-15', '34567890C'),
(70, 'Disco', 'Pesos libres', 'Pure strength', 'En buen estado', 100, '2024-12-01', '34567890C'),
(1, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 10, '2024-06-15', '45678901D'),
(2, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 12, '2024-06-15', '45678901D'),
(3, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 15, '2024-06-20', '45678901D'),
(4, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 18, '2024-04-01', '45678901D'),
(5, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 20, '2024-04-02', '45678901D'),
(6, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 25, '2024-04-03', '45678901D'),
(7, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 30, '2024-04-05', '45678901D'),
(8, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 35, '2024-04-05', '45678901D'),
(9, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 40, '2024-04-06', '45678901D'),
(10, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 45, '2024-04-10', '45678901D'),
(11, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 50, '2024-04-12', '45678901D'),
(12, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 55, '2024-04-15', '45678901D'),
(13, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 60, '2024-05-01', '45678901D'),
(14, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 65, '2024-05-01', '45678901D'),
(15, 'Mancuerna', 'Pesos libres', 'Technogym', 'En buen estado', 70, '2024-05-05', '45678901D'),
(16, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 10, '2024-05-10', '23456789B'),
(17, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 12, '2024-05-10', '23456789B'),
(18, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 15, '2024-05-15', '23456789B'),
(19, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 18, '2024-05-15', '23456789B'),
(20, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 20, '2024-05-20', '23456789B'),
(21, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 25, '2024-05-22', '23456789B'),
(22, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 30, '2024-05-25', '23456789B'),
(23, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 35, '2024-05-25', '23456789B'),
(24, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 40, '2024-06-01', '23456789B'),
(25, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 45, '2024-06-01', '23456789B'),
(26, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 50, '2024-06-05', '23456789B'),
(27, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 55, '2024-06-10', '23456789B'),
(28, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 60, '2024-06-15', '23456789B'),
(29, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 65, '2024-06-20', '23456789B'),
(30, 'Mancuerna', 'Pesos libres', 'Pure strength', 'En buen estado', 70, '2024-06-20', '23456789B');


-- INSERTS MAQUINA
INSERT INTO MAQUINA (numero, nombre, tipo_maquina) VALUES
(1, 'Bicicleta', 'Cardio'),
(2, 'Bicicleta', 'Cardio'),
(3, 'Bicicleta', 'Cardio'),
(4, 'Bicicleta', 'Cardio'),
(5, 'Bicicleta', 'Cardio'),
(6, 'Bicicleta', 'Cardio'),
(7, 'Bicicleta', 'Cardio'),
(8, 'Bicicleta', 'Cardio'),
(9, 'Bicicleta', 'Cardio'),
(10, 'Bicicleta', 'Cardio'),
(1, 'Caminadora', 'Cardio'),
(2, 'Caminadora', 'Cardio'),
(3, 'Caminadora', 'Cardio'),
(4, 'Caminadora', 'Cardio'),
(5, 'Caminadora', 'Cardio'),
(6, 'Caminadora', 'Cardio'),
(7, 'Caminadora', 'Cardio'),
(8, 'Caminadora', 'Cardio'),
(9, 'Caminadora', 'Cardio'),
(10, 'Caminadora', 'Cardio'),
(1, 'Elíptica', 'Cardio'),
(2, 'Elíptica', 'Cardio'),
(3, 'Elíptica', 'Cardio'),
(4, 'Elíptica', 'Cardio'),
(5, 'Elíptica', 'Cardio'),
(1, 'Banco', 'Cardio'),
(2, 'Banco', 'Cardio'),
(3, 'Banco', 'Cardio'),
(4, 'Banco', 'Cardio'),
(5, 'Banco', 'Cardio');


INSERT INTO MAQUINA (numero, nombre, tipo_maquina, tipo_carga, limite_peso) VALUES
(1, 'Prensa de piernas', 'Compuesta', 'Discos', 500),
(2, 'Prensa de piernas', 'Compuesta', 'Discos', 500),
(1, 'Press de banca', 'Compuesta', 'Discos', 250),
(2, 'Press de banca', 'Compuesta', 'Discos', 250),
(3, 'Press de banca', 'Compuesta', 'Discos', 250),
(1, 'Máquina de remos', 'Compuesta', 'Integrada', 100),
(2, 'Máquina de remos', 'Compuesta', 'Integrada', 100),
(3, 'Máquina de remos', 'Compuesta', 'Integrada', 100),
(1, 'Polea', 'Mixta', 'Discos', 80),
(2, 'Polea', 'Mixta', 'Discos', 80),
(3, 'Polea', 'Mixta', 'Discos', 80),
(4, 'Polea', 'Mixta', 'Discos', 80),
(5, 'Polea', 'Mixta', 'Discos', 80),
(1, 'Abductores', 'Aislamiento', 'Integrada', 60),
(1, 'Aductores', 'Aislamiento', 'Integrada', 60),
(1, 'Press militar', 'Compuesta', 'Discos', 100),
(2, 'Press militar', 'Compuesta', 'Discos', 100),
(1, 'Abdominales', 'Aislamiento', 'Integrada', 120),
(1, 'Extensión cuádriceps', 'Aislamiento', 'Integrada', 150),
(2, 'Extensión cuádriceps', 'Aislamiento', 'Integrada', 150),
(1, 'Hip-thrust', 'Aislamiento', 'Discos', 200),
(1, 'Gemelos', 'Aislamiento', 'Discos', 300),
(1, 'Leg curl', 'Aislamiento', 'Discos', 220),
(1, 'Tracción dorsal', 'Compuesta', 'Discos', 150),
(2, 'Tracción dorsal', 'Compuesta', 'Discos', 150),
(1, 'Peck-deck invertido', 'Aislamiento', 'Integrada', 60),
(1, 'Rack sentadillas', 'Compuesta', 'Discos', 500),
(2, 'Rack sentadillas', 'Compuesta', 'Discos', 500),
(1, 'Smith machine', 'Compuesta', 'Discos', 500),
(2, 'Smith machine', 'Compuesta', 'Discos', 500);



-- INSERTS FOR PESO_LIBRE
INSERT INTO PESO_LIBRE (numero, nombre, material, peso) VALUES
(1, 'Barra olímpica', 'Hierro', 20),
(2, 'Barra olímpica', 'Hierro', 20),
(3, 'Barra olímpica', 'Hierro', 20),
(4, 'Barra olímpica', 'Hierro', 20),
(5, 'Barra olímpica', 'Hierro', 20),
(1, 'Barra ez', 'Hierro', 7),
(2, 'Barra ez', 'Hierro', 7),
(1, 'Disco', 'Caucho', 2.5),
(2, 'Disco', 'Caucho', 2.5),
(3, 'Disco', 'Caucho', 2.5),
(4, 'Disco', 'Caucho', 2.5),
(5, 'Disco', 'Caucho', 2.5),
(6, 'Disco', 'Caucho', 2.5),
(7, 'Disco', 'Hierro', 2.5),
(8, 'Disco', 'Hierro', 2.5),
(9, 'Disco', 'Hierro', 2.5),
(10, 'Disco', 'Hierro', 2.5),
(11, 'Disco', 'Hierro', 2.5),
(12, 'Disco', 'Hierro', 2.5),
(13, 'Disco', 'Caucho', 5),
(14, 'Disco', 'Caucho', 5),
(15, 'Disco', 'Caucho', 5),
(16, 'Disco', 'Caucho', 5),
(17, 'Disco', 'Caucho', 5),
(18, 'Disco', 'Caucho', 5),
(19, 'Disco', 'Hierro', 5),
(20, 'Disco', 'Hierro', 5),
(21, 'Disco', 'Hierro', 5),
(22, 'Disco', 'Hierro', 5),
(23, 'Disco', 'Hierro', 5),
(24, 'Disco', 'Hierro', 5),
(25, 'Disco', 'Caucho', 5),
(26, 'Disco', 'Caucho', 5),
(27, 'Disco', 'Caucho', 5),
(28, 'Disco', 'Caucho', 5),
(29, 'Disco', 'Caucho', 5),
(30, 'Disco', 'Caucho', 5),
(31, 'Disco', 'Caucho', 10),
(32, 'Disco', 'Caucho', 10),
(33, 'Disco', 'Caucho', 10),
(34, 'Disco', 'Caucho', 10),
(35, 'Disco', 'Caucho', 10),
(36, 'Disco', 'Caucho', 10),
(37, 'Disco', 'Caucho', 10),
(38, 'Disco', 'Caucho', 10),
(39, 'Disco', 'Caucho', 10),
(40, 'Disco', 'Caucho', 10),
(41, 'Disco', 'Hierro', 10),
(42, 'Disco', 'Hierro', 10),
(43, 'Disco', 'Hierro', 10),
(44, 'Disco', 'Hierro', 10),
(45, 'Disco', 'Hierro', 10),
(46, 'Disco', 'Hierro', 10),
(47, 'Disco', 'Hierro', 10),
(48, 'Disco', 'Hierro', 10),
(49, 'Disco', 'Hierro', 10),
(50, 'Disco', 'Hierro', 10),
(51, 'Disco', 'Caucho', 15),
(52, 'Disco', 'Caucho', 15),
(53, 'Disco', 'Caucho', 15),
(54, 'Disco', 'Caucho', 15),
(55, 'Disco', 'Caucho', 15),
(56, 'Disco', 'Caucho', 15),
(57, 'Disco', 'Hierro', 15),
(58, 'Disco', 'Hierro', 15),
(59, 'Disco', 'Hierro', 15),
(60, 'Disco', 'Hierro', 15),
(61, 'Disco', 'Caucho', 20),
(62, 'Disco', 'Caucho', 20),
(63, 'Disco', 'Caucho', 20),
(64, 'Disco', 'Caucho', 20),
(65, 'Disco', 'Caucho', 20),
(66, 'Disco', 'Caucho', 20),
(67, 'Disco', 'Hierro', 20),
(68, 'Disco', 'Hierro', 20),
(69, 'Disco', 'Hierro', 20),
(70, 'Disco', 'Hierro', 20),
(1, 'Mancuerna', 'Caucho', 5),
(2, 'Mancuerna', 'Caucho', 7.5),
(3, 'Mancuerna', 'Caucho', 10),
(4, 'Mancuerna', 'Caucho', 12.5),
(5, 'Mancuerna', 'Caucho', 15),
(6, 'Mancuerna', 'Caucho', 17.5),
(7, 'Mancuerna', 'Caucho', 20),
(8, 'Mancuerna', 'Caucho', 22.5),
(9, 'Mancuerna', 'Caucho', 25),
(10, 'Mancuerna', 'Caucho', 27.5),
(11, 'Mancuerna', 'Caucho', 30),
(12, 'Mancuerna', 'Caucho', 32.5),
(13, 'Mancuerna', 'Caucho', 35),
(14, 'Mancuerna', 'Caucho', 37.5),
(15, 'Mancuerna', 'Caucho', 40),
(16, 'Mancuerna', 'Caucho', 5),
(17, 'Mancuerna', 'Caucho', 7.5),
(18, 'Mancuerna', 'Caucho', 10),
(19, 'Mancuerna', 'Caucho', 12.5),
(20, 'Mancuerna', 'Caucho', 15),
(21, 'Mancuerna', 'Caucho', 17.5),
(22, 'Mancuerna', 'Caucho', 20),
(23, 'Mancuerna', 'Caucho', 22.5),
(24, 'Mancuerna', 'Caucho', 25),
(25, 'Mancuerna', 'Caucho', 27.5),
(26, 'Mancuerna', 'Caucho', 30),
(27, 'Mancuerna', 'Caucho', 32.5),
(28, 'Mancuerna', 'Caucho', 35),
(29, 'Mancuerna', 'Caucho', 37.5),
(30, 'Mancuerna', 'Caucho', 40);


INSERT INTO ASISTE_A (dni_miembro, nombre_clase, sala, fecha, hora_inicio, calificacion, comentarios) VALUES

('10620071F', 'Yoga', 'Sala Agility', '2025-06-10', '08:00:00', 5, 'Muy relajante'),
('11679526T', 'Yoga', 'Sala Agility', '2025-06-10', '08:00:00', 4, 'Clase excelente para estiramientos'),
('11739777C', 'Yoga', 'Sala Agility', '2025-06-10', '08:00:00', 5, 'Me encantó la clase'),

('11894841Z', 'Pilates', 'Sala Agility', '2025-06-11', '09:30:00', 5, 'Clase muy completa'),
('14883602B', 'Pilates', 'Sala Agility', '2025-06-11', '09:30:00', 4, 'Gran trabajo de core'),
('17326011X', 'Pilates', 'Sala Agility', '2025-06-11', '09:30:00', 5, 'Me gustó mucho'),

('18607864L', 'Boxeo', 'Sala Agility', '2025-06-12', '11:00:00', 5, 'Muy intensa'),
('20521929V', 'Boxeo', 'Sala Agility', '2025-06-12', '11:00:00', 4, 'Buena para mejorar la resistencia'),
('20666769G', 'Boxeo', 'Sala Agility', '2025-06-12', '11:00:00', 3, 'Un poco dura para principiantes'),

('21176202K', 'Spinning', 'Sala Speed', '2025-06-13', '17:00:00', 5, 'Muy motivadora'),
('21272498H', 'Spinning', 'Sala Speed', '2025-06-13', '17:00:00', 4, 'Ritmo intenso'),
('22262846B', 'Spinning', 'Sala Speed', '2025-06-13', '17:00:00', 5, 'Genial para quemar calorías'),

('22466443P', 'Zumba', 'Sala Agility', '2025-06-14', '18:30:00', 5, 'Muy divertida'),
('22600989K', 'Zumba', 'Sala Agility', '2025-06-14', '18:30:00', 4, 'Gran ambiente'),
('23990193E', 'Zumba', 'Sala Agility', '2025-06-14', '18:30:00', 5, 'Me encantó la música'),

('24769344Z', 'Spinning', 'Sala Speed', '2025-06-15', '17:00:00', 5, 'Gran esfuerzo'),
('25997234Y', 'Spinning', 'Sala Speed', '2025-06-15', '17:00:00', 4, 'Excelente sesión'),
('31812970A', 'Spinning', 'Sala Speed', '2025-06-15', '17:00:00', 5, 'Muy recomendable'),

('32104425P', 'Pilates', 'Sala Agility', '2025-06-16', '09:30:00', 5, 'Muy buena clase'),
('38907020E', 'Pilates', 'Sala Agility', '2025-06-16', '09:30:00', 4, 'Gran trabajo de flexibilidad'),
('39438776W', 'Pilates', 'Sala Agility', '2025-06-16', '09:30:00', 5, 'Instructor excelente'),

('40400294M', 'Boxeo', 'Sala Agility', '2025-06-17', '11:00:00', 5, 'Muy técnico'),
('42222003N', 'Boxeo', 'Sala Agility', '2025-06-17', '11:00:00', 4, 'Buen entrenamiento'),
('43776826J', 'Boxeo', 'Sala Agility', '2025-06-17', '11:00:00', 5, 'Ideal para liberar estrés'),

('43917512W', 'Spinning', 'Sala Speed', '2025-06-18', '14:00:00', 5, 'Me encantó'),
('44334003B', 'Spinning', 'Sala Speed', '2025-06-18', '14:00:00', 4, 'Muy animada'),
('44359459L', 'Spinning', 'Sala Speed', '2025-06-18', '14:00:00', 5, 'Perfecta para un día activo');



INSERT INTO REPARA (dni_mantenimiento, numero_maquina, nombre_maquina, descripcion, fecha) VALUES
('34782057Z', 10, 'Bicicleta','Reparación del mecanismo de pedales', '2024-08-15'),
('42194635I', 5, 'Caminadora','Ajuste de la cinta y calibración de velocidad', '2024-12-03'),
('22251966T', 3, 'Polea', 'Reemplazo de cables y ajuste de polea', '2024-12-18'),
('34782057Z', 1, 'Máquina de remos', 'Revisión de discos y ajuste de resistencia', '2024-10-05'),
('42194635I', 1, 'Press militar', 'Mantenimiento preventivo y ajuste de peso', '2024-10-22'),
('22251966T', 2, 'Smith machine', 'Reemplazo de piezas defectuosas y ajuste de barras', '2024-11-12'),
('34782057Z', 1, 'Abdominales', 'Reparación del sistema hidráulico de abductores', '2024-12-01');

	

