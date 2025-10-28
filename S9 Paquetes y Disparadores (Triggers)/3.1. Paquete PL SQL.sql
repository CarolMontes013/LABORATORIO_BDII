-- ===============================================
-- PAQUETE: PKG_EMPLOYEE
-- ===============================================

-- Especificación del paquete
CREATE OR REPLACE PACKAGE pkg_employee AS
  -- CRUD básico
  PROCEDURE add_employee(p_employee_id NUMBER, p_first_name VARCHAR2, p_last_name VARCHAR2,
                         p_email VARCHAR2, p_job_id VARCHAR2, p_salary NUMBER, p_hire_date DATE, p_department_id NUMBER);
  
  PROCEDURE update_employee(p_employee_id NUMBER, p_salary NUMBER);
  
  PROCEDURE delete_employee(p_employee_id NUMBER);
  
  PROCEDURE get_employee(p_employee_id NUMBER);
  
  -- 3.1.1: Procedimiento - empleados con más rotación
  PROCEDURE empleados_mas_rotacion;

  -- 3.1.2: Función - promedio de contrataciones por mes
  FUNCTION promedio_contrataciones RETURN NUMBER;

  -- 3.1.3: Procedimiento - gasto salarial por región
  PROCEDURE gasto_salarial_regional;

  -- 3.1.4: Función - tiempo de servicio total (en meses)
  FUNCTION tiempo_servicio_total RETURN NUMBER;
END pkg_employee;
/