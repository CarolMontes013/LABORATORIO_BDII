CREATE OR REPLACE FUNCTION obtener_proveedores_estado_menor_max
RETURN VARCHAR2
IS
    v_result VARCHAR2(1000) := '';
BEGIN
    FOR r IN (
        SELECT s#
        FROM S
        WHERE status < (SELECT MAX(status) FROM S)
    ) LOOP
        v_result := v_result || r.s# || ', ';
    END LOOP;

    RETURN RTRIM(v_result, ', ');
END;
/


