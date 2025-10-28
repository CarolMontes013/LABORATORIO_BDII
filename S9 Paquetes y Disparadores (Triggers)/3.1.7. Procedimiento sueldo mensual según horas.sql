CREATE OR REPLACE PROCEDURE reporte_sueldo_mes(
  p_mes NUMBER,
  p_anio NUMBER
) IS
  v_salario_base employees.salary%TYPE;
  v_horas_lab NUMBER;
  v_horas_fal NUMBER;
  v_sueldo_final NUMBER;
BEGIN
  FOR r IN (SELECT employee_id, first_name, last_name, salary FROM employees) LOOP
    v_salario_base := r.salary;
    v_horas_lab := horas_laboradas(r.employee_id, p_mes, p_anio);
    v_horas_fal := horas_faltadas(r.employee_id, p_mes, p_anio);

    -- cálculo proporcional (asumimos jornada estándar de 160 horas/mes)
    v_sueldo_final := (v_salario_base / 160) * (v_horas_lab - v_horas_fal);

    DBMS_OUTPUT.PUT_LINE('Empleado: ' || r.first_name || ' ' || r.last_name ||
                         ' | Sueldo calculado: ' || ROUND(v_sueldo_final,2));
  END LOOP;
END;
/