-- ===============================================
-- TABLAS DE HORARIO Y ASISTENCIA
-- ===============================================

-- Tabla de horario base
CREATE TABLE Horario (
  dia_semana      VARCHAR2(15),
  turno           VARCHAR2(10),
  hora_inicio     DATE,
  hora_termino    DATE
);

-- Tabla que asigna horario a cada empleado
CREATE TABLE Empleado_Horario (
  empleado_id     NUMBER,
  dia_semana      VARCHAR2(15),
  turno           VARCHAR2(10),
  CONSTRAINT fk_emp_horario FOREIGN KEY (empleado_id)
      REFERENCES employees(employee_id)
);

-- Tabla de asistencia diaria
CREATE TABLE Asistencia_Empleado (
  empleado_id     NUMBER,
  dia_semana      VARCHAR2(15),
  fecha_real      DATE,
  hora_inicio_real DATE,
  hora_termino_real DATE,
  CONSTRAINT fk_asistencia_emp FOREIGN KEY (empleado_id)
      REFERENCES employees(employee_id)
);