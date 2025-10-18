CREATE OR REPLACE FUNCTION obtener_total_proveedores
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_total FROM S;
    RETURN v_total;
END;
/



