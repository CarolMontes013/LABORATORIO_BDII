-- =========================================
-- EJERCICIO 3: TRANSFERENCIA DE EMPLEADO
-- =========================================
SET SERVEROUTPUT ON;

DECLARE
  v_employee_id  employees.employee_id%TYPE := 104;
  v_new_dept_id  departments.department_id%TYPE := 110;
  v_old_dept_id  employees.department_id%TYPE;
  v_start_date   DATE := SYSDATE;
BEGIN
  -- Guardamos el departamento actual
  SELECT department_id INTO v_old_dept_id
  FROM employees WHERE employee_id = v_employee_id;

  -- Actualizamos el empleado
  UPDATE employees
  SET department_id = v_new_dept_id
  WHERE employee_id = v_employee_id;

  -- Registramos la transacción en JOB_HISTORY
  INSERT INTO job_history(employee_id, start_date, end_date, job_id, department_id)
  VALUES (v_employee_id, v_start_date, SYSDATE, 
          (SELECT job_id FROM employees WHERE employee_id = v_employee_id),
          v_old_dept_id);

  COMMIT;
  DBMS_OUTPUT.PUT_LINE('Empleado transferido correctamente al depto ' || v_new_dept_id);

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Error: Empleado no existe.');
  WHEN OTHERS THEN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Error en la transacción: ' || SQLERRM);
END;
/