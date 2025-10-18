CREATE OR REPLACE PROCEDURE obtener_proveedores_que_abastecen_todas_las_partes
IS
    CURSOR c_prov IS
        SELECT s#, sname
        FROM S
        WHERE (
            SELECT COUNT(DISTINCT p#) 
            FROM SP 
            WHERE SP.s# = S.s#
        ) = (SELECT COUNT(*) FROM P);
    
    v_snum S.s#%TYPE;
    v_nombre S.sname%TYPE;
BEGIN
    OPEN c_prov;
    LOOP
        FETCH c_prov INTO v_snum, v_nombre;
        EXIT WHEN c_prov%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor que abastece TODAS las partes: ' || v_nombre);
    END LOOP;
    CLOSE c_prov;
END;
/


