CREATE OR REPLACE PROCEDURE obtener_proveedores_de_p2_exists
IS
    CURSOR c_prov IS
        SELECT sname
        FROM S
        WHERE EXISTS (
            SELECT 1 FROM SP 
            WHERE SP.s# = S.s# AND SP.p# = 'P2'
        );
    
    v_nombre S.sname%TYPE;
BEGIN
    OPEN c_prov;
    LOOP
        FETCH c_prov INTO v_nombre;
        EXIT WHEN c_prov%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor (con EXISTS) de P2: ' || v_nombre);
    END LOOP;
    CLOSE c_prov;
END;
/
