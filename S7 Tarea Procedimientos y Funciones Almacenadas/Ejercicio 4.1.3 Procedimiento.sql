CREATE OR REPLACE PROCEDURE obtener_detalle_proveedores
IS
    CURSOR c_proveedores IS
        SELECT s#, sname, status, city
        FROM S;
    
    v_snum   S.s#%TYPE;
    v_sname  S.sname%TYPE;
    v_status S.status%TYPE;
    v_city   S.city%TYPE;
BEGIN
    OPEN c_proveedores;
    LOOP
        FETCH c_proveedores INTO v_snum, v_sname, v_status, v_city;
        EXIT WHEN c_proveedores%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor: ' || v_snum ||
                             ' | Nombre: ' || v_sname ||
                             ' | Estado: ' || v_status ||
                             ' | Ciudad: ' || v_city);
    END LOOP;
    CLOSE c_proveedores;
END;
/
