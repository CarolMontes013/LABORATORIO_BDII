-- Inserción de ejemplos en HORARIO
INSERT INTO Horario VALUES ('Lunes', 'Mañana', TO_DATE('08:00','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Horario VALUES ('Martes', 'Mañana', TO_DATE('08:00','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Horario VALUES ('Miércoles', 'Mañana', TO_DATE('08:00','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Horario VALUES ('Jueves', 'Mañana', TO_DATE('08:00','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Horario VALUES ('Viernes', 'Mañana', TO_DATE('08:00','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Horario VALUES ('Sábado', 'Tarde', TO_DATE('09:00','HH24:MI'), TO_DATE('13:00','HH24:MI'));
INSERT INTO Horario VALUES ('Domingo', 'Descanso', NULL, NULL);

-- Ejemplo de asignación a empleados (puedes ajustar los IDs)
INSERT INTO Empleado_Horario VALUES (100, 'Lunes', 'Mañana');
INSERT INTO Empleado_Horario VALUES (100, 'Martes', 'Mañana');
INSERT INTO Empleado_Horario VALUES (101, 'Lunes', 'Mañana');
INSERT INTO Empleado_Horario VALUES (101, 'Martes', 'Mañana');
INSERT INTO Empleado_Horario VALUES (102, 'Miércoles', 'Tarde');
INSERT INTO Empleado_Horario VALUES (103, 'Jueves', 'Mañana');
INSERT INTO Empleado_Horario VALUES (104, 'Viernes', 'Mañana');
INSERT INTO Empleado_Horario VALUES (105, 'Sábado', 'Tarde');
INSERT INTO Empleado_Horario VALUES (106, 'Lunes', 'Mañana');
INSERT INTO Empleado_Horario VALUES (107, 'Martes', 'Mañana');

-- Asistencia simulada
INSERT INTO Asistencia_Empleado VALUES (100, 'Lunes', TO_DATE('2025-10-20','YYYY-MM-DD'), TO_DATE('08:05','HH24:MI'), TO_DATE('16:02','HH24:MI'));
INSERT INTO Asistencia_Empleado VALUES (100, 'Martes', TO_DATE('2025-10-21','YYYY-MM-DD'), TO_DATE('08:10','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Asistencia_Empleado VALUES (101, 'Lunes', TO_DATE('2025-10-20','YYYY-MM-DD'), TO_DATE('08:00','HH24:MI'), TO_DATE('16:00','HH24:MI'));
INSERT INTO Asistencia_Empleado VALUES (102, 'Miércoles', TO_DATE('2025-10-22','YYYY-MM-DD'), TO_DATE('13:00','HH24:MI'), TO_DATE('21:00','HH24:MI'));
INSERT INTO Asistencia_Empleado VALUES (103, 'Jueves', TO_DATE('2025-10-23','YYYY-MM-DD'), TO_DATE('08:00','HH24:MI'), TO_DATE('16:10','HH24:MI'));