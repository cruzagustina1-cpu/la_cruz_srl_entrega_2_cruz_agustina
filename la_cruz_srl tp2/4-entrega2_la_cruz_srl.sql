-- CORRESPONDE A LA SEGUNDA ENTREGA 

/* ==========================================
   VISTAS
   ========================================== */

-- Vista resumen de servicios por día para logística
CREATE OR REPLACE VIEW vista_servicios_resumen AS
SELECT 
    gs.fecha_servicio,
    CONCAT(u.nombre, ' ', u.apellido) AS usuario,
    gs.horario_salida,
    gs.direccion_salida,
    CONCAT(c.apellido, ' ', c.nombre) AS chofer,
    CONCAT(f.marca, ' ', f.modelo, ' (', f.dominio, ')') AS unidad
FROM grilla_servicio gs
JOIN usuarios u ON gs.id_usuario = u.id_usuario
JOIN choferes_datos c ON gs.id_chofer = c.id_chofer
JOIN flota_datos f ON gs.id_unidad = f.id_unidad
;

-- Vista vencimientos y turnos próximos de choferes (menos de 15 días)
CREATE OR REPLACE VIEW vista_choferes_vencimientos_turnos AS
SELECT 
    c.id_chofer, 
    CONCAT(c.apellido, ' ', c.nombre) AS chofer,
    v.tipo_turno AS tipo_vencimiento,
    v.vto_fecha AS fecha_vencimiento,
    t.fecha_turno,
    t.hora_turno
FROM choferes_datos c
JOIN turnos_choferes t ON c.id_chofer = t.id_chofer
JOIN (
    SELECT chofer_id, 'licencia' AS tipo_turno, lic_nacional AS vto_fecha FROM vto_choferes
    UNION ALL
    SELECT chofer_id, 'apto_medico', apto_medico FROM vto_choferes
    UNION ALL
    SELECT chofer_id, 'psicofisico', psicofisico FROM vto_choferes
    UNION ALL
    SELECT chofer_id, 'manejo_defensivo', manejo_defensivo FROM vto_choferes
) v ON c.id_chofer = v.chofer_id AND t.actualizacion = v.tipo_turno
WHERE v.vto_fecha <= CURDATE() + INTERVAL 15 DAY
ORDER BY c.id_chofer, v.vto_fecha
;

-- Vista vencimientos y turnos próximos de unidades (menos de 15 días)
CREATE OR REPLACE VIEW vista_unidades_vencimientos_turnos AS
SELECT 
    f.id_unidad,
    f.dominio,                     
    CONCAT(f.marca, ' ', f.modelo) AS unidad, 
    t.actualizacion,                
    v.vto_fecha AS fecha_vencimiento,
    t.fecha_turno,
    t.hora_turno
FROM flota_datos f
JOIN turnos_unidades t ON f.id_unidad = t.id_unidad
JOIN (
    SELECT flota_id, 'homologacion' AS tipo_turno, homologacion AS vto_fecha FROM vto_unidades
    UNION ALL
    SELECT flota_id, 'rto_nac_prov', rto_nac_prov FROM vto_unidades
    UNION ALL
    SELECT flota_id, 'habilitacion_transporte', habilitacion_transporte FROM vto_unidades
    UNION ALL
    SELECT flota_id, 'tacografo', tacografo FROM vto_unidades
    UNION ALL
    SELECT flota_id, 'check_list', check_list FROM vto_unidades
) v ON f.id_unidad = v.flota_id AND t.actualizacion = v.tipo_turno
WHERE v.vto_fecha <= CURDATE() + INTERVAL 15 DAY
ORDER BY f.id_unidad, v.vto_fecha
;


/* ==========================================
   FUNCION
   ========================================== */

DELIMITER $$

CREATE FUNCTION calcular_precio_servicio_simple(
    p_id_servicio INT
) 
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
    DECLARE v_km DECIMAL(8,2);
    DECLARE v_tiempo TIME;
    DECLARE v_fecha DATE;
    DECLARE v_precio_combustible DECIMAL(10,2);
    DECLARE v_tiempo_horas DECIMAL(8,2);
    DECLARE v_precio_final DECIMAL(12,2);

    -- Obtener datos del servicio
    SELECT km_recorrido, tiempo_recorrido, fecha_servicio
    INTO v_km, v_tiempo, v_fecha
    FROM grilla_servicio
    WHERE id_servicio = p_id_servicio;

    -- Obtener precio de combustible vigente a la fecha del servicio
    SELECT precio_combustible_L
    INTO v_precio_combustible
    FROM costos
    WHERE fecha_actualizacion <= v_fecha
    ORDER BY fecha_actualizacion DESC
    LIMIT 1;

    -- Convertir tiempo a horas decimales
    SET v_tiempo_horas = HOUR(v_tiempo) + MINUTE(v_tiempo)/60;

    -- Calcular precio final con 40% de ganancia
    SET v_precio_final = ((v_km * v_precio_combustible) + (v_tiempo_horas * 1000)) * 1.4;

    RETURN v_precio_final;
END $$

DELIMITER ;


/* ==========================================
   PROCEDIMIENTOS
   ========================================== */

DELIMITER $$

-- Procedimiento: resumen de servicios por empresa en un periodo
CREATE PROCEDURE resumen_empresa_periodo(
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE
)
BEGIN
    SELECT 
        e.nombre_empresa,
        SUM(gs.km_recorrido) AS km_total,
        SUM(HOUR(gs.tiempo_recorrido) + MINUTE(gs.tiempo_recorrido)/60) AS horas_total,
        ROUND(AVG(c.precio_combustible_L),2) AS precio_combustible_promedio,
        SUM(calcular_precio_servicio_simple(gs.id_servicio)) AS precio_total_estimado
    FROM grilla_servicio gs
    JOIN empresas e ON gs.id_empresa = e.id_empresa
    JOIN costos c 
        ON c.fecha_actualizacion <= gs.fecha_servicio
    WHERE gs.fecha_servicio BETWEEN p_fecha_inicio AND p_fecha_fin
    GROUP BY e.id_empresa
    ORDER BY e.nombre_empresa;
END $$

-- Procedimiento: resumen de viajes por empresa y chofer en un periodo
CREATE PROCEDURE resumen_viajes_por_empresa(
    IN p_fecha_inicio DATE,
    IN p_fecha_fin DATE
)
BEGIN
    SELECT 
        e.nombre_empresa,
        CONCAT(c.apellido, ' ', c.nombre) AS chofer,
        COUNT(gs.id_servicio) AS cantidad_viajes,
        SUM(gs.km_recorrido) AS km_total,
        SEC_TO_TIME(SUM(TIME_TO_SEC(gs.tiempo_recorrido))) AS tiempo_total
    FROM grilla_servicio gs
    JOIN choferes_datos c ON gs.id_chofer = c.id_chofer
    JOIN empresas e ON gs.id_empresa = e.id_empresa
    WHERE gs.fecha_servicio BETWEEN p_fecha_inicio AND p_fecha_fin
    GROUP BY e.id_empresa, c.id_chofer
    ORDER BY e.nombre_empresa, c.apellido;
END $$

DELIMITER ;


/* ==========================================
   TRIGGERS
   ========================================== */

DELIMITER $$

-- Trigger: Actualiza los vencimientos de choferes después de insertar un turno
CREATE TRIGGER trg_update_vto_choferes
AFTER INSERT ON turnos_choferes
FOR EACH ROW
BEGIN
    -- Solo actualiza si hay un dato válido en chofer_nuevo_vto
    IF NEW.chofer_nuevo_vto IS NOT NULL THEN
        UPDATE vto_choferes
        SET 
            lic_nacional = IF(NEW.actualizacion = 'licencia', NEW.chofer_nuevo_vto, lic_nacional),
            apto_medico = IF(NEW.actualizacion = 'apto_medico', NEW.chofer_nuevo_vto, apto_medico),
            psicofisico = IF(NEW.actualizacion = 'psicofisico', NEW.chofer_nuevo_vto, psicofisico),
            manejo_defensivo = IF(NEW.actualizacion = 'manejo_defensivo', NEW.chofer_nuevo_vto, manejo_defensivo)
        WHERE chofer_id = NEW.id_chofer;
    END IF;
END $$

-- Trigger: Actualiza los vencimientos de unidades después de insertar un turno
CREATE TRIGGER trg_update_vto_unidades
AFTER INSERT ON turnos_unidades
FOR EACH ROW
BEGIN
    -- Solo actualiza si hay un dato válido en unidad_nuevo_vto
    IF NEW.unidad_nuevo_vto IS NOT NULL THEN
        UPDATE vto_unidades
        SET 
            homologacion = IF(NEW.actualizacion = 'homologacion', NEW.unidad_nuevo_vto, homologacion),
            rto_nac_prov = IF(NEW.actualizacion = 'rto_nac_prov', NEW.unidad_nuevo_vto, rto_nac_prov),
            habilitacion_transporte = IF(NEW.actualizacion = 'habilitacion_transporte', NEW.unidad_nuevo_vto, habilitacion_transporte),
            tacografo = IF(NEW.actualizacion = 'tacografo', NEW.unidad_nuevo_vto, tacografo),
            check_list = IF(NEW.actualizacion = 'check_list', NEW.unidad_nuevo_vto, check_list)
        WHERE flota_id = NEW.id_unidad;
    END IF;
END $$

DELIMITER ;
