CREATE OR REPLACE TRIGGER trg_validar_sueldo
BEFORE INSERT OR UPDATE OF salary ON employees
FOR EACH ROW
DECLARE
  v_min_salary NUMBER;
  v_max_salary NUMBER;
BEGIN
  -- Obtener el rango salarial del puesto asignado
  SELECT min_salary, max_salary
  INTO v_min_salary, v_max_salary
  FROM jobs
  WHERE job_id = :NEW.job_id;

  -- Validar salario
  IF :NEW.salary < v_min_salary OR :NEW.salary > v_max_salary THEN
    RAISE_APPLICATION_ERROR(-20003,
      'El salario (' || :NEW.salary || ') no está dentro del rango permitido (' ||
      v_min_salary || ' - ' || v_max_salary || ') para el puesto ' || :NEW.job_id);
  END IF;
END;
/