CREATE OR REPLACE PROCEDURE obtener_partes_peso_o_s2
IS
    CURSOR c_partes IS
        SELECT DISTINCT P.p#
        FROM P
        LEFT JOIN SP ON P.p# = SP.p#
        WHERE P.weight > 16 OR SP.s# = 'S2';
    
    v_pnum P.p#%TYPE;
BEGIN
    OPEN c_partes;
    LOOP
        FETCH c_partes INTO v_pnum;
        EXIT WHEN c_partes%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Parte que cumple con condición: ' || v_pnum);
    END LOOP;
    CLOSE c_partes;
END;
/



