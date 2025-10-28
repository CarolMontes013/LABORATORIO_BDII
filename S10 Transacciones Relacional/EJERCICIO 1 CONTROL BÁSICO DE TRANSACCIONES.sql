-- =========================================
-- EJERCICIO 1: CONTROL BÁSICO DE TRANSACCIONES
-- =========================================
SET SERVEROUTPUT ON;

BEGIN
  -- Aumentar 10% salario depto 90
  UPDATE employees
  SET salary = salary * 1.10
  WHERE department_id = 90;

  SAVEPOINT punto1;  -- Guardamos el estado actual

  -- Aumentar 5% salario depto 60
  UPDATE employees
  SET salary = salary * 1.05
  WHERE department_id = 60;

  -- Revertimos solo el último cambio
  ROLLBACK TO punto1;

  -- Confirmamos los cambios previos (solo depto 90)
  COMMIT;

  DBMS_OUTPUT.PUT_LINE('Transacción completada: Solo depto 90 mantiene el aumento.');
EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK;
    DBMS_OUTPUT.PUT_LINE('Error en la transacción: ' || SQLERRM);
END;
/