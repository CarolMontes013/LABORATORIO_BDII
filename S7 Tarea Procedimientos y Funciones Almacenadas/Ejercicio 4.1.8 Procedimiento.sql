CREATE OR REPLACE FUNCTION obtener_min_max_p2
RETURN VARCHAR2
IS
    v_min NUMBER;
    v_max NUMBER;
BEGIN
    SELECT MIN(qty), MAX(qty)
    INTO v_min, v_max
    FROM SP
    WHERE p# = 'P2';

    RETURN 'Min: ' || v_min || ' - Max: ' || v_max;
END;
/

