CREATE OR REPLACE FUNCTION horas_laboradas(
  p_emp_id NUMBER,
  p_mes NUMBER,
  p_anio NUMBER
) RETURN NUMBER IS
  v_total_horas NUMBER := 0;
BEGIN
  SELECT NVL(SUM((hora_termino_real - hora_inicio_real)*24),0)
  INTO v_total_horas
  FROM Asistencia_Empleado
  WHERE empleado_id = p_emp_id
  AND EXTRACT(MONTH FROM fecha_real) = p_mes
  AND EXTRACT(YEAR FROM fecha_real) = p_anio;

  DBMS_OUTPUT.PUT_LINE('Empleado ' || p_emp_id || ' trabajó ' || v_total_horas || ' horas.');
  RETURN v_total_horas;
END;
/