CREATE OR REPLACE TRIGGER trg_inasistencia_automatica
BEFORE INSERT ON Asistencia_Empleado
FOR EACH ROW
DECLARE
  v_hora_inicio DATE;
BEGIN
  -- Buscar hora programada de entrada
  SELECT h.hora_inicio
  INTO v_hora_inicio
  FROM Horario h
  JOIN Empleado_Horario eh
    ON h.dia_semana = eh.dia_semana
  WHERE eh.empleado_id = :NEW.empleado_id
  AND h.dia_semana = :NEW.dia_semana;

  -- Verificar margen de 30 minutos
  IF ABS((:NEW.hora_inicio_real - v_hora_inicio) * 24 * 60) > 30 THEN
    -- Si llega fuera del rango, se borra la asistencia (simula inasistencia)
    :NEW.hora_inicio_real := NULL;
    :NEW.hora_termino_real := NULL;
  END IF;
END;
/