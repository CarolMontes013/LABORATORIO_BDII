CREATE OR REPLACE PROCEDURE obtener_color_ciudad_partes
IS
    CURSOR c_partes IS
        SELECT color, city
        FROM P
        WHERE city <> 'Paris' AND weight > 10;
    
    v_color P.color%TYPE;
    v_city  P.city%TYPE;
BEGIN
    OPEN c_partes;
    LOOP
        FETCH c_partes INTO v_color, v_city;
        EXIT WHEN c_partes%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Color: ' || v_color || ' - Ciudad: ' || v_city);
    END LOOP;
    CLOSE c_partes;
END;
/
