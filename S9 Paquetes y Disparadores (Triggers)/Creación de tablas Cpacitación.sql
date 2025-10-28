-- ===============================================
-- TABLAS DE CAPACITACIÓN
-- ===============================================

CREATE TABLE Capacitacion (
  cod_capacitacion NUMBER PRIMARY KEY,
  nombre_capacitacion VARCHAR2(100),
  horas_capacitacion NUMBER,
  descripcion VARCHAR2(200)
);

CREATE TABLE EmpleadoCapacitacion (
  empleado_id NUMBER,
  cod_capacitacion NUMBER,
  CONSTRAINT fk_emp_cap_emp FOREIGN KEY (empleado_id) REFERENCES employees(employee_id),
  CONSTRAINT fk_emp_cap_cap FOREIGN KEY (cod_capacitacion) REFERENCES Capacitacion(cod_capacitacion)
);