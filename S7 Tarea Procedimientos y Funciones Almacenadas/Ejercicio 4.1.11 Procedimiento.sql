CREATE OR REPLACE PROCEDURE obtener_proveedores_de_p2
IS
    CURSOR c_prov IS
        SELECT DISTINCT S.sname
        FROM S
        JOIN SP ON S.s# = SP.s#
        WHERE SP.p# = 'P2';
    
    v_nombre S.sname%TYPE;
BEGIN
    OPEN c_prov;
    LOOP
        FETCH c_prov INTO v_nombre;
        EXIT WHEN c_prov%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor que abastece P2: ' || v_nombre);
    END LOOP;
    CLOSE c_prov;
END;
/


