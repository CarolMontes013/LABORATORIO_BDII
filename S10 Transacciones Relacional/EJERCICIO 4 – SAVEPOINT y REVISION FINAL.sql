-- =========================================
-- EJERCICIO 4: SAVEPOINT Y REVERSIÓN PARCIAL
-- =========================================
SET SERVEROUTPUT ON;

BEGIN
  -- Aumentar 8% salarios depto 100
  UPDATE employees
  SET salary = salary * 1.08
  WHERE department_id = 100;
  SAVEPOINT A;

  -- Aumentar 5% salarios depto 80
  UPDATE employees
  SET salary = salary * 1.05
  WHERE department_id = 80;
  SAVEPOINT B;

  -- Eliminar empleados del depto 50
  DELETE FROM employees WHERE department_id = 50;

  -- Revertimos hasta B (deshacemos la eliminación)
  ROLLBACK TO B;

  -- Confirmamos cambios previos
  COMMIT;

  DBMS_OUTPUT.PUT_LINE('Cambios confirmados: deptos 100 y 80 actualizados.');
EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Error en la transacción: ' || SQLERRM);
END;
/