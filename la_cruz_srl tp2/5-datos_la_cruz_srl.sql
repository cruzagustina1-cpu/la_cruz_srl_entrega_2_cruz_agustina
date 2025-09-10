/* se cargan cinco empresas a la tabla empresas*/

INSERT INTO empresas (nombre_empresa, cuit_empresa)
VALUES
    ('Petroeste SA', '30-12345678-9'),
    ('Zulliar SRL', '33-87654321-0'),
    ('Petroneu S.A', '20-11223344-5'),
    ('Vista SAU', '27-99887766-1'),
    ('Petromark', '30-55667788-2');
    
    /* se cargan datos de seis choferes*/

INSERT INTO choferes_datos (
    apellido, nombre, fecha_nacimiento, cuil, dni, fecha_alta, tel_corporativo, tel_personal, mail, tel_urgencia, direccion, ciudad, nacionalidad
) VALUES
('Gomez', 'Juan', '1985-03-15', '20-12345678-9', '12345678', '2020-01-10','299-1234567', '299-9876543', 'juan.gomez@email.com', '299-1122334', 'San Martin 3200', 'Neuquen', 'Argentino'),
('Perez', 'Daniel', '1990-07-22', '27-87654321-0', '39654321', '2019-05-20','299-2345678', '299-8765432', 'maria.perez@email.com', '299-2233445', 'Leloir 456', 'Neuquen', 'Argentino'),
('Lopez', 'Carlos', '1978-12-05', '30-11223344-5', '27223344', '2021-09-15','299-3456789', '299-7654321', 'carlos.lopez@email.com', '299-3344556', 'Las Flores 789', 'Neuquen', 'Argentino'),
('Fernandez', 'Franco', '1982-11-30', '20-99887766-1', '31887766', '2018-03-12','299-4567890', '299-6543210', 'lucia.fernandez@email.com', '299-4455667', 'Gatica 321', 'Neuquen', 'Argentino'),
('Martinez', 'Diego', '1987-06-18', '27-55667788-2', '38667788', '2022-07-01','299-5678901', '299-5432109', 'diego.martinez@email.com', '299-5566778', 'Av. Argentina 147', 'Neuquen', 'Argentino'),
 ('Moreno', 'Samuel', '1983-03-12', '20-12345642-9', '36709405', '2014-07-07', '2994334498', '2994270987', 'smoreno@email.com', '4472345', 'Ignacio Rivas 123', 'Neuquen', 'Argentino')
 ;
 
 /* se presentan la flota son cuatro trafic y cuatro camionetas*/
 
 INSERT INTO flota_datos (
    dominio, num_motor, num_chasis, anio, marca, modelo, fecha_patentamiento
) VALUES
('AA100AB', 'MTR20001', 'CHS20001', 2017, 'Renault', 'Trafic', '2017-03-10'),
('AA100BB', 'MTR20002', 'CHS20002', 2018, 'Renault', 'Trafic', '2018-05-22'),
('XF100AF', 'MTR20003', 'CHS20003', 2019, 'Renault', 'Trafic', '2019-07-15'),
('AH100HC', 'MTR20004', 'CHS20004', 2025, 'Renault', 'Trafic', '2020-09-05'),
('AD100BD', 'MTR30001', 'CHS30001', 2016, 'Toyota', 'Hilux', '2016-02-28'),
('AB100XN', 'MTR30002', 'CHS30002', 2017, 'Toyota', 'Hilux', '2017-06-12'),
('AD100NJ', 'MTR30003', 'CHS30003', 2018, 'Toyota', 'Hilux', '2018-08-19'),
('AB209UL', 'MTR30004', 'CHS30004', 2019, 'Toyota', 'Hilux', '2019-11-03');


/*Usuarios por empresa, tener en cuenta el id_empresa*/

INSERT INTO usuarios (id_empresa, nombre, apellido, dni, tel_usuario)
 VALUES
-- Usuarios de Petroeste SA (id_empresa = 1)
(1, 'Juan', 'Pérez', '12345678', '299-1234567'),
(1, 'Mario', 'Gómez', '23456789', '299-2345678'),
-- Usuarios de Zulliar SRL (id_empresa = 2)
(2, 'Carlos', 'Fernández', '34567890', '299-3456789'),
(2, 'Lucio', 'Martínez', '45678901', '299-4567890'),
-- Usuarios de Petroneu S.A (id_empresa = 3)
(3, 'Andrés', 'Sosa', '56789012', '299-5678901'),
(3, 'Victor', 'Rojas', '67890123', '299-6789012'),
-- Usuarios de Vista SAU (id_empresa = 4)
(4, 'Federico', 'Alvarez', '78901234', '299-7890123'),
(4, 'Paulino', 'Vega', '89012345', '299-8901234'),
-- Usuarios de Petromark (id_empresa = 5)
(5, 'Diego', 'Méndez', '90123456', '299-9012345'),
(5, 'Cesar', 'Torres', '01234567', '299-0123456')
;

/* Posibles variaciones, se consideran estos valores a modo de ejemplo*/

INSERT INTO costos (fecha_actualizacion, precio_combustible_L)
 VALUES
('2025-07-01', 195.00),
('2025-07-15', 196.20),
('2025-08-01', 197.50),
('2025-08-15', 198.75),
('2025-09-01', 200.00),
('2025-09-15', 201.30)
;

/* Se cargan las fechas de vto_choferes - documentos para su habilitacion)*/

INSERT INTO vto_choferes (chofer_id, categoria, lic_nacional, manejo_defensivo, psicofisico, apto_medico)
 VALUES
(1, 'B2', '2030-03-15', '2027-07-01', '2026-11-01', '2026-05-01'),
(2, 'F2', '2026-07-22', '2028-02-15', '2026-09-09', '2025-09-29'),
(3, 'B2', '2027-12-05', '2026-09-20', '2025-10-15', '2025-11-30'),
(4, 'F1', '2025-11-30', '2025-09-25', '2025-10-20', '2025-12-05'),
(5, 'B2', '2027-06-18', '2025-11-30', '2026-01-01', '2025-09-15'),
(6, 'B2', '2025-12-12', '2026-08-20', '2026-03-15', '2026-04-20')
;

/* Se muestra los vencimientos de las unidades*/

INSERT INTO vto_unidades (flota_id, homologacion, rto_nac_prov, habilitacion_transporte, tacografo, check_list) 
VALUES
(1, '2025-12-15', '2025-09-30', '2025-09-30', '2025-10-25', '2025-09-20'),
(2, '2026-03-01', '2025-10-15', '2025-10-15', '2025-10-25', '2026-07-10'),
(3, '2025-11-30', '2026-08-25', '2026-08-25', '2025-10-25', '2026-03-28'),
(4, '2026-01-20', '2026-07-30', '2026-07-30', '2025-10-25', '2025-10-25'),
(5, '2025-12-05', '2026-09-02', '2026-09-02', '2025-10-25', '2026-06-25'),
(6, '2026-02-18', '2025-10-10', '2025-10-10', '2025-10-25', '2025-12-20'),
(7, '2026-03-10', '2025-09-28', '2025-09-28', '2025-10-25', '2025-11-05'),
(8, '2025-12-22', '2026-03-05', '2026-03-05', '2025-10-25', '2025-09-15')
;

/* Se cargan los contratos de las empresas*/

INSERT INTO contratos (id_empresa, fecha_inicio, fecha_fin, tipo_servicio, observaciones)
 VALUES
(1, '2025-01-01', '2025-12-31', 'Transporte de Personal', 'Contrato anual.'),
(2, '2025-03-01', '2025-09-30', 'Transporte de Personal', 'Contrato temporal Cementing.'),
(3, '2025-05-15', '2026-05-14', 'Transporte de Personal', 'Contrato anual.'),
(4, '2025-02-01', '2025-11-30', 'Transporte de Personal', 'Servicios de traslado H&S.'),
(5, '2025-04-01', '2026-12-31', 'Transporte de Personal', 'Operaciones.')
;

/* se carga datos a la grilla de servicio*/

INSERT INTO grilla_servicio (
    id_empresa, id_usuario, id_chofer, id_unidad, fecha_servicio, horario_salida, direccion_salida, horario_llegada, direccion_llegada, km_recorrido, tiempo_recorrido
) VALUES
(1, 1, 1, 1, '2025-09-01', '05:00:00', 'Base 1', '06:00:00', 'Añelo 2', 106, '01:00:00'),
(1, 2, 2, 2, '2025-09-01', '06:30:00', 'Base', '07:45:00', 'Loma campana', 115, '01:15:00'),
(2, 3, 3, 3, '2025-09-09', '07:00:00', 'Base Añelo', '08:30:00', 'Pin Oeste Base', 110, '01:30:00'),
(2, 4, 4, 4, '2025-09-11', '05:15:00', 'Base', '06:15:00', 'PIN Senillosa', 50, '01:00:00'),
(3, 5, 5, 5, '2025-09-13', '06:30:00', 'Base Neuquen', '08:00:00', 'Cutral Co', 118.0, '01:30:00'),
(3, 6, 6, 6, '2025-09-18', '18:00:00', 'Base', '20:00:00', 'Añelo Base', 110.0, '02:00:00'),
(4, 7, 1, 7, '2025-09-22', '08:00:00', 'Base Neuquen PIN', '10:10:00', 'Añelo', 120, '02:10:00'),
(4, 8, 2, 8, '2025-09-29', '10:00:00', 'Base Z1', '12:15:00', 'Loma de la Lata', 150.0, '02:15:00'),
(5, 9, 3, 1, '2025-10-15', '07:00:00', 'Base Nqn', '11:15:00', 'Pino hachado', 350, '04:15:00'),
(5, 10, 4, 2, '2025-10-30', '08:45:00', 'Añelo', '10:45:00', 'Base PIN OESTE', 130, '02:00:00')
;

/* se tiene en cuenta los proximos vencimientos menores a 15 dias*/

INSERT INTO turnos_choferes (
    id_chofer, actualizacion, fecha_turno, hora_turno, direccion, observaciones, chofer_nuevo_vto
) VALUES
-- Chofer 5: vencimiento próximo de apto_medico
(5, 'apto_medico', '2025-09-12', '08:30:00', 'SMS sur Neuquen', 'Periodico', '2025-09-15')
;
-- modifico el campo chofer_nuevo_vto porque aun no se tienen los nuevos resultados
ALTER TABLE turnos_choferes
MODIFY chofer_nuevo_vto DATE NULL;

-- se inserta datos de turnos por vencimiento
INSERT INTO turnos_unidades (
    id_unidad, actualizacion, fecha_turno, hora_turno, direccion, observaciones, unidad_nuevo_vto
) VALUES
(1, 'check_list', '2025-09-15', '09:00:00', 'G&G', 'Revisión próxima a vencer', NULL),
(1, 'rto_nac_prov', '2025-09-20', '08:00:00', 'Camioneros centenario', 'parar dos dias antes ', NULL),
(7, 'rto_nac_prov', '2025-09-15', '08:30:00', 'Camioneros centenario', 'hacer chequeo de frenos ', NULL)
;
