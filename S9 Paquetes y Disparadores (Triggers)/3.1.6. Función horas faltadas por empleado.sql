CREATE OR REPLACE FUNCTION horas_faltadas(
  p_emp_id NUMBER,
  p_mes NUMBER,
  p_anio NUMBER
) RETURN NUMBER IS
  v_horas_programadas NUMBER := 0;
  v_horas_laboradas NUMBER := 0;
  v_horas_faltadas NUMBER := 0;
BEGIN
  -- horas teóricas según horario
  SELECT NVL(SUM((h.hora_termino - h.hora_inicio)*24),0)
  INTO v_horas_programadas
  FROM Horario h
  JOIN Empleado_Horario eh ON eh.dia_semana = h.dia_semana
  WHERE eh.empleado_id = p_emp_id
  AND h.hora_inicio IS NOT NULL;

  -- horas realmente trabajadas
  v_horas_laboradas := horas_laboradas(p_emp_id, p_mes, p_anio);

  v_horas_faltadas := v_horas_programadas - v_horas_laboradas;

  DBMS_OUTPUT.PUT_LINE('Empleado ' || p_emp_id || ' faltó ' || v_horas_faltadas || ' horas.');
  RETURN v_horas_faltadas;
END;
/