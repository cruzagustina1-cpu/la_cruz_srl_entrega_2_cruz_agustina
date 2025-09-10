
-- CORRESPONDE A LA PRIMERA ENTREGA Y SE CORRIGIÓ PARA MANTENER UN ORDEN TAL CUAL SE VA A CARGAR DATOS, EN SI ES LA PRESENTACION DE MI BASE DE DATOS
CREATE DATABASE IF NOT EXISTS la_cruz;

/* ========================================================
   SE MUESTRAN LAS TABLAS QUE SE USAN DE CONSULTA
   ======================================================== */

-- Empresas
CREATE TABLE IF NOT EXISTS empresas (
    id_empresa INT AUTO_INCREMENT PRIMARY KEY,
    nombre_empresa VARCHAR(100) NOT NULL UNIQUE,
    cuit_empresa VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Choferes
CREATE TABLE IF NOT EXISTS choferes_datos (
    id_chofer INT AUTO_INCREMENT PRIMARY KEY,
    apellido VARCHAR(50) NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    cuil VARCHAR(20) NOT NULL UNIQUE,
    CHECK (cuil REGEXP '^[0-9]{2}-[0-9]{8}-[0-9]{1}$'),
    dni CHAR(8) NOT NULL UNIQUE,
    fecha_alta DATE NOT NULL,
    tel_corporativo VARCHAR(30),
    tel_personal VARCHAR(30) UNIQUE NOT NULL,
    mail VARCHAR(50) UNIQUE NOT NULL,
    tel_urgencia VARCHAR(60) NOT NULL,
    direccion VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL DEFAULT 'Neuquen',
    nacionalidad VARCHAR(30) NOT NULL DEFAULT 'Argentino'
) ENGINE=InnoDB;

-- Flota de Unidades
CREATE TABLE IF NOT EXISTS flota_datos (
    id_unidad INT AUTO_INCREMENT PRIMARY KEY,
    dominio VARCHAR(10) NOT NULL UNIQUE,
    num_motor VARCHAR(50) NOT NULL UNIQUE,
    num_chasis VARCHAR(50) NOT NULL UNIQUE,
    anio YEAR NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    fecha_patentamiento DATE NOT NULL
) ENGINE=InnoDB;

-- Usuarios (empleados de empresas)
CREATE TABLE IF NOT EXISTS usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_empresa INT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dni CHAR(8),
    tel_usuario VARCHAR(30) NOT NULL,
    FOREIGN KEY (id_empresa) REFERENCES empresas(id_empresa)
) ENGINE=InnoDB;

-- Costos (combustible)
CREATE TABLE IF NOT EXISTS costos (
    id_costo INT AUTO_INCREMENT PRIMARY KEY,
    fecha_actualizacion DATE NOT NULL DEFAULT (CURDATE()),
    precio_combustible_L DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

/* ========================================================
   SE MUESTRAN LAS TABLAS QUE DEPENDEN DE LAS ANTERIORES
   ======================================================== */

-- Vencimientos Choferes
CREATE TABLE IF NOT EXISTS vto_choferes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    chofer_id INT NOT NULL,
    categoria VARCHAR(10) NOT NULL,
    lic_nacional DATE NOT NULL,
    manejo_defensivo DATE NOT NULL,
    psicofisico DATE NOT NULL,
    apto_medico DATE NOT NULL,
    FOREIGN KEY (chofer_id) REFERENCES choferes_datos(id_chofer)
) ENGINE=InnoDB;

-- Vencimientos Unidades
CREATE TABLE IF NOT EXISTS vto_unidades (
    id INT AUTO_INCREMENT PRIMARY KEY,
    flota_id INT NOT NULL UNIQUE,
    homologacion DATE NOT NULL,
    rto_nac_prov DATE NOT NULL,
    habilitacion_transporte DATE NOT NULL,
    tacografo DATE NOT NULL,
    check_list DATE NOT NULL,
    FOREIGN KEY (flota_id) REFERENCES flota_datos(id_unidad)
) ENGINE=InnoDB;

-- Contratos con Empresas
CREATE TABLE IF NOT EXISTS contratos (
    id_contrato INT AUTO_INCREMENT PRIMARY KEY,
    id_empresa INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    tipo_servicio VARCHAR(50) NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_empresa) REFERENCES empresas(id_empresa)
) ENGINE=InnoDB;

-- Grilla de Servicios
CREATE TABLE IF NOT EXISTS grilla_servicio (
    id_servicio INT AUTO_INCREMENT PRIMARY KEY,
    id_empresa INT NOT NULL,
    id_usuario INT NOT NULL,
    id_chofer INT NOT NULL,
    id_unidad INT NOT NULL,
    fecha_servicio DATE NOT NULL,
    horario_salida TIME NOT NULL,
    direccion_salida VARCHAR(200) NOT NULL,
    horario_llegada TIME NOT NULL,
    direccion_llegada VARCHAR(200) NOT NULL,
    km_recorrido DECIMAL(8,2) NOT NULL,
    tiempo_recorrido TIME NOT NULL,
    FOREIGN KEY (id_empresa) REFERENCES empresas(id_empresa),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_chofer) REFERENCES choferes_datos(id_chofer),
    FOREIGN KEY (id_unidad) REFERENCES flota_datos(id_unidad)
) ENGINE=InnoDB;

-- Turnos Choferes
CREATE TABLE IF NOT EXISTS turnos_choferes (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    id_chofer INT NOT NULL,
    actualizacion ENUM('licencia','apto_medico','psicofisico','manejo_defensivo') NOT NULL,
    fecha_turno DATE NOT NULL,
    hora_turno TIME NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    observaciones TEXT NULL,
    chofer_nuevo_vto DATE NULL,
    FOREIGN KEY (id_chofer) REFERENCES choferes_datos(id_chofer)
) ENGINE=InnoDB;

-- Turnos Unidades
CREATE TABLE IF NOT EXISTS turnos_unidades (
    id_turno INT AUTO_INCREMENT PRIMARY KEY,
    id_unidad INT NOT NULL,
    actualizacion ENUM('homologacion','rto_nac_prov','habilitacion_transporte','tacografo','check_list') NOT NULL,
    fecha_turno DATE NOT NULL,
    hora_turno TIME NOT NULL,
    direccion VARCHAR(200) NOT NULL,
    observaciones TEXT,
    unidad_nuevo_vto DATE NULL,
    FOREIGN KEY (id_unidad) REFERENCES flota_datos(id_unidad)
) ENGINE=InnoDB;
