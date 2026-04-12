CREATE DATABASE IF NOT EXISTS banco_agricultura_sv;
USE banco_agricultura_sv;

CREATE TABLE rol (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE sucursal (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(255) NOT NULL
);

CREATE TABLE usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    dui VARCHAR(10) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    salario DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    id_rol INT NOT NULL,
    CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol) REFERENCES rol(id_rol)
);

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_sucursal INT NOT NULL,
    estado BOOLEAN DEFAULT TRUE, -- TRUE = Activo, FALSE = Inactivo (Baja)
    CONSTRAINT fk_empleado_usuario FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
    CONSTRAINT fk_empleado_sucursal FOREIGN KEY (id_sucursal) REFERENCES sucursal(id_sucursal)
);

CREATE TABLE cuentas_bancarias (
    numero_cuenta VARCHAR(20) PRIMARY KEY,
    id_usuario_cliente INT NOT NULL,
    saldo DECIMAL(15,2) DEFAULT 0.00,
    fecha_apertura DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_cuenta_cliente FOREIGN KEY (id_usuario_cliente) REFERENCES usuario(id_usuario)
);

CREATE TABLE transacciones (
    id_transaccion INT AUTO_INCREMENT PRIMARY KEY,
    monto DECIMAL(12,2) NOT NULL,
    tipo ENUM('deposito', 'retiro', 'transferencia') NOT NULL,
    cuenta_origen VARCHAR(20),
    cuenta_destino VARCHAR(20),
    id_usuario_ejecutor INT NOT NULL,
    comision_dependiente DECIMAL(10,2) DEFAULT 0.00,
    fecha_transaccion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_trans_ejecutor FOREIGN KEY (id_usuario_ejecutor) REFERENCES usuario(id_usuario)
);

CREATE TABLE prestamos (
    id_prestamo INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_cajero INT NOT NULL,
    id_gerente_sucursal INT,
    monto_solicitado DECIMAL(10,2) NOT NULL,
    tasa_interes DECIMAL(5,2) NOT NULL,
    plazo_anios INT NOT NULL,
    cuota_mensual DECIMAL(10,2) NOT NULL,
    estado ENUM('en espera', 'aprobado', 'rechazado') DEFAULT 'en espera',
    CONSTRAINT fk_prestamo_cliente FOREIGN KEY (id_cliente) REFERENCES usuario(id_usuario),
    CONSTRAINT fk_prestamo_cajero FOREIGN KEY (id_cajero) REFERENCES usuario(id_usuario),
    CONSTRAINT fk_prestamo_gerente FOREIGN KEY (id_gerente_sucursal) REFERENCES usuario(id_usuario)
);

CREATE TABLE solicitudes_personal (
    id_solicitud INT AUTO_INCREMENT PRIMARY KEY,
    id_gerente_sucursal INT NOT NULL,
    nombre_candidato VARCHAR(100) NOT NULL,
    dui_candidato VARCHAR(10) NOT NULL,
    id_rol_propuesto INT NOT NULL,
    id_sucursal_destino INT NOT NULL,
    estado ENUM('en espera', 'aceptada', 'rechazada') DEFAULT 'en espera',
    CONSTRAINT fk_solicitud_gerente FOREIGN KEY (id_gerente_sucursal) REFERENCES usuario(id_usuario),
    CONSTRAINT fk_solicitud_rol FOREIGN KEY (id_rol_propuesto) REFERENCES rol(id_rol),
    CONSTRAINT fk_solicitud_sucursal FOREIGN KEY (id_sucursal_destino) REFERENCES sucursal(id_sucursal)
);

-- -----------------------------------------------------
-- INSERTS DE DATOS POR DEFECTO
-- -----------------------------------------------------

-- Roles
INSERT INTO rol (nombre_rol) VALUES 
('Cliente'), 
('Dependiente'), 
('Cajero'), 
('Gerente de Sucursal'), 
('Gerente General');

-- Sucursal inicial
INSERT INTO sucursal (nombre, ubicacion) VALUES 
('Sucursal Central San Salvador', 'Calle Arce y 15 Av. Sur');

-- Usuario administrador (Gerente General) para poder entrar al sistema
INSERT INTO usuario (dui, nombre, apellido, email, password, salario, id_rol) VALUES 
('00000000-0', 'Admin', 'General', 'admin@banco.com.sv', 'admin123', 2500.00, 5);

-- Relacionar al admin con la tabla empleados
INSERT INTO empleados (id_usuario, id_sucursal, estado) VALUES (1, 1, TRUE);