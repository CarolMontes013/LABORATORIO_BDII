CREATE OR REPLACE PROCEDURE obtener_partes_multiproveedor
IS
    CURSOR c_partes IS
        SELECT p#
        FROM SP
        GROUP BY p#
        HAVING COUNT(DISTINCT s#) > 1;
    
    v_pnum SP.p#%TYPE;
BEGIN
    OPEN c_partes;
    LOOP
        FETCH c_partes INTO v_pnum;
        EXIT WHEN c_partes%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Parte abastecida por más de un proveedor: ' || v_pnum);
    END LOOP;
    CLOSE c_partes;
END;
/

