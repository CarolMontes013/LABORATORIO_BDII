CREATE OR REPLACE PROCEDURE obtener_total_despachado_por_parte
IS
    CURSOR c_totales IS
        SELECT p#, SUM(qty) AS total_despachado
        FROM SP
        GROUP BY p#;
    
    v_pnum  SP.p#%TYPE;
    v_total NUMBER;
BEGIN
    OPEN c_totales;
    LOOP
        FETCH c_totales INTO v_pnum, v_total;
        EXIT WHEN c_totales%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Parte: ' || v_pnum || ' - Total Despachado: ' || v_total);
    END LOOP;
    CLOSE c_totales;
END;
/
