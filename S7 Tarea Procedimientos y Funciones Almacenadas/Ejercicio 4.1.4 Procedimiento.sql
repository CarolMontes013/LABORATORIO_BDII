CREATE OR REPLACE PROCEDURE obtener_proveedores_partes_colocalizados
IS
    CURSOR c_combinaciones IS
        SELECT S.s#, P.p#, S.city
        FROM S
        JOIN P ON S.city = P.city;
    
    v_snum S.s#%TYPE;
    v_pnum P.p#%TYPE;
    v_city S.city%TYPE;
BEGIN
    OPEN c_combinaciones;
    LOOP
        FETCH c_combinaciones INTO v_snum, v_pnum, v_city;
        EXIT WHEN c_combinaciones%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor: ' || v_snum || 
                             ' - Parte: ' || v_pnum || 
                             ' - Ciudad: ' || v_city);
    END LOOP;
    CLOSE c_combinaciones;
END;
/

