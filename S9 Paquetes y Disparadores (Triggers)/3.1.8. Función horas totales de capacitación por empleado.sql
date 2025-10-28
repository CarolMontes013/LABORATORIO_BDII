CREATE OR REPLACE FUNCTION horas_capacitacion_emp(
  p_emp_id NUMBER
) RETURN NUMBER IS
  v_total_horas NUMBER := 0;
BEGIN
  SELECT NVL(SUM(c.horas_capacitacion),0)
  INTO v_total_horas
  FROM Capacitacion c
  JOIN EmpleadoCapacitacion ec ON c.cod_capacitacion = ec.cod_capacitacion
  WHERE ec.empleado_id = p_emp_id;

  DBMS_OUTPUT.PUT_LINE('Empleado ' || p_emp_id || ' tiene ' || v_total_horas || ' horas de capacitación.');
  RETURN v_total_horas;
END;
/