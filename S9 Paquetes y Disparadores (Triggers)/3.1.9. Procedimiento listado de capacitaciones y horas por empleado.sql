CREATE OR REPLACE PROCEDURE reporte_capacitaciones IS
BEGIN
  DBMS_OUTPUT.PUT_LINE('===== REPORTE DE CAPACITACIONES =====');
  FOR r IN (
    SELECT e.employee_id,
           e.first_name || ' ' || e.last_name AS empleado,
           NVL(SUM(c.horas_capacitacion),0) AS total_horas
    FROM employees e
    LEFT JOIN EmpleadoCapacitacion ec ON e.employee_id = ec.empleado_id
    LEFT JOIN Capacitacion c ON ec.cod_capacitacion = c.cod_capacitacion
    GROUP BY e.employee_id, e.first_name, e.last_name
    ORDER BY total_horas DESC
  ) LOOP
    DBMS_OUTPUT.PUT_LINE('Empleado: ' || r.empleado || ' | Total horas: ' || r.total_horas);
  END LOOP;
END;
/