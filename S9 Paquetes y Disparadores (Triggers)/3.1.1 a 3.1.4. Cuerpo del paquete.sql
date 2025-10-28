CREATE OR REPLACE PACKAGE BODY pkg_employee AS

  -- ===========================================
  -- CRUD
  -- ===========================================
  PROCEDURE add_employee(p_employee_id NUMBER, p_first_name VARCHAR2, p_last_name VARCHAR2,
                         p_email VARCHAR2, p_job_id VARCHAR2, p_salary NUMBER, p_hire_date DATE, p_department_id NUMBER) IS
  BEGIN
    INSERT INTO employees(employee_id, first_name, last_name, email, job_id, salary, hire_date, department_id)
    VALUES (p_employee_id, p_first_name, p_last_name, p_email, p_job_id, p_salary, p_hire_date, p_department_id);
  END add_employee;

  PROCEDURE update_employee(p_employee_id NUMBER, p_salary NUMBER) IS
  BEGIN
    UPDATE employees SET salary = p_salary WHERE employee_id = p_employee_id;
  END update_employee;

  PROCEDURE delete_employee(p_employee_id NUMBER) IS
  BEGIN
    DELETE FROM employees WHERE employee_id = p_employee_id;
  END delete_employee;

  PROCEDURE get_employee(p_employee_id NUMBER) IS
    v_first_name employees.first_name%TYPE;
    v_last_name  employees.last_name%TYPE;
    v_salary     employees.salary%TYPE;
  BEGIN
    SELECT first_name, last_name, salary
    INTO v_first_name, v_last_name, v_salary
    FROM employees WHERE employee_id = p_employee_id;

    DBMS_OUTPUT.PUT_LINE('Empleado: ' || v_first_name || ' ' || v_last_name || ' - Salario: ' || v_salary);
  END get_employee;

  -- ===========================================
  -- 3.1.1: Empleados con más rotación de puesto
  -- ===========================================
  PROCEDURE empleados_mas_rotacion IS
  BEGIN
    FOR r IN (
      SELECT e.employee_id, e.last_name, e.first_name,
             e.job_id AS puesto_actual, j.job_title AS nombre_puesto,
             COUNT(jh.job_id) AS veces_cambiado
      FROM employees e
      JOIN job_history jh ON e.employee_id = jh.employee_id
      JOIN jobs j ON e.job_id = j.job_id
      GROUP BY e.employee_id, e.last_name, e.first_name, e.job_id, j.job_title
      ORDER BY COUNT(jh.job_id) DESC
    ) LOOP
      DBMS_OUTPUT.PUT_LINE(r.employee_id || ' - ' || r.last_name || ' ' || r.first_name ||
                           ' | Puesto: ' || r.nombre_puesto ||
                           ' | Cambios: ' || r.veces_cambiado);
    END LOOP;
  END empleados_mas_rotacion;

  -- ===========================================
  -- 3.1.2: Promedio de contrataciones por mes
  -- ===========================================
  FUNCTION promedio_contrataciones RETURN NUMBER IS
    v_total_meses NUMBER := 0;
    v_promedio NUMBER := 0;
  BEGIN
    FOR r IN (
      SELECT TO_CHAR(hire_date, 'MONTH') AS mes,
             ROUND(COUNT(*) / COUNT(DISTINCT TO_CHAR(hire_date, 'YYYY')), 2) AS promedio
      FROM employees
      GROUP BY TO_CHAR(hire_date, 'MONTH')
      ORDER BY TO_DATE(TO_CHAR(hire_date, 'MM'), 'MM')
    ) LOOP
      v_total_meses := v_total_meses + 1;
      DBMS_OUTPUT.PUT_LINE('Mes: ' || r.mes || ' | Promedio contrataciones: ' || r.promedio);
    END LOOP;
    RETURN v_total_meses;
  END promedio_contrataciones;

  -- ===========================================
  -- 3.1.3: Gasto en salario por región
  -- ===========================================
  PROCEDURE gasto_salarial_regional IS
  BEGIN
    FOR r IN (
      SELECT reg.region_name AS region,
             SUM(e.salary) AS total_salario,
             COUNT(e.employee_id) AS cantidad_empleados,
             MIN(e.hire_date) AS empleado_mas_antiguo
      FROM employees e
      JOIN departments d ON e.department_id = d.department_id
      JOIN locations l ON d.location_id = l.location_id
      JOIN countries c ON l.country_id = c.country_id
      JOIN regions reg ON c.region_id = reg.region_id
      GROUP BY reg.region_name
    ) LOOP
      DBMS_OUTPUT.PUT_LINE('Región: ' || r.region || ' | Total Salarios: ' || r.total_salario ||
                           ' | Empleados: ' || r.cantidad_empleados ||
                           ' | Más antiguo desde: ' || r.empleado_mas_antiguo);
    END LOOP;
  END gasto_salarial_regional;

  -- ===========================================
  -- 3.1.4: Tiempo de servicio total (vacaciones)
  -- ===========================================
  FUNCTION tiempo_servicio_total RETURN NUMBER IS
    v_total_meses NUMBER := 0;
  BEGIN
    FOR r IN (
      SELECT employee_id, MONTHS_BETWEEN(SYSDATE, hire_date) AS meses
      FROM employees
    ) LOOP
      DBMS_OUTPUT.PUT_LINE('Empleado ' || r.employee_id || ' - ' || ROUND(r.meses/12, 2) || ' años');
      v_total_meses := v_total_meses + r.meses;
    END LOOP;
    RETURN v_total_meses;
  END tiempo_servicio_total;

END pkg_employee;
/