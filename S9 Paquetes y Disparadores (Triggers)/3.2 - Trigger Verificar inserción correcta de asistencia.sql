CREATE OR REPLACE TRIGGER trg_verificar_asistencia
BEFORE INSERT ON Asistencia_Empleado
FOR EACH ROW
DECLARE
  v_hora_inicio DATE;
  v_hora_termino DATE;
  v_dia_semana VARCHAR2(15);
BEGIN
  -- Obtener hora de inicio y término del horario correspondiente
  SELECT h.hora_inicio, h.hora_termino, h.dia_semana
  INTO v_hora_inicio, v_hora_termino, v_dia_semana
  FROM Horario h
  JOIN Empleado_Horario eh
    ON h.dia_semana = eh.dia_semana
  WHERE eh.empleado_id = :NEW.empleado_id
  AND h.dia_semana = :NEW.dia_semana;

  -- Validar que el día coincida con la fecha real
  IF TO_CHAR(:NEW.fecha_real, 'DAY', 'NLS_DATE_LANGUAGE=SPANISH') NOT LIKE UPPER(SUBSTR(v_dia_semana,1,3)) || '%' THEN
    RAISE_APPLICATION_ERROR(-20001, 'El día de la asistencia no coincide con la fecha ingresada.');
  END IF;

  -- Validar hora de inicio y término real
  IF :NEW.hora_inicio_real < v_hora_inicio OR :NEW.hora_termino_real > v_hora_termino THEN
    RAISE_APPLICATION_ERROR(-20002, 'Las horas de asistencia no coinciden con el horario asignado.');
  END IF;
END;
/