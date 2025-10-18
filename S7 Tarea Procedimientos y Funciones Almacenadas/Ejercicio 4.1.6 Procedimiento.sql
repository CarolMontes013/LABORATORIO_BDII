CREATE OR REPLACE PROCEDURE obtener_pares_proveedores_colocalizados
IS
    CURSOR c_pares IS
        SELECT A.s# AS proveedor1, B.s# AS proveedor2, A.city
        FROM S A
        JOIN S B ON A.city = B.city AND A.s# < B.s#; -- Evita repetir pares invertidos
    
    v_s1 S.s#%TYPE;
    v_s2 S.s#%TYPE;
    v_city S.city%TYPE;
BEGIN
    OPEN c_pares;
    LOOP
        FETCH c_pares INTO v_s1, v_s2, v_city;
        EXIT WHEN c_pares%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Proveedor ' || v_s1 || 
                             ' y Proveedor ' || v_s2 || 
                             ' en ' || v_city);
    END LOOP;
    CLOSE c_pares;
END;
/


