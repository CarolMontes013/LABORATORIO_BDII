CREATE OR REPLACE PROCEDURE obtener_ciudades_abastecimiento
IS
    CURSOR c_pares IS
        SELECT DISTINCT S.city AS ciudad_proveedor, P.city AS ciudad_parte
        FROM S
        JOIN SP ON S.s# = SP.s#
        JOIN P  ON SP.p# = P.p#;
    
    v_city_proveedor S.city%TYPE;
    v_city_parte     P.city%TYPE;
BEGIN
    OPEN c_pares;
    LOOP
        FETCH c_pares INTO v_city_proveedor, v_city_parte;
        EXIT WHEN c_pares%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor en ' || v_city_proveedor || 
                             ' abastece parte en ' || v_city_parte);
    END LOOP;
    CLOSE c_pares;
END;
/


