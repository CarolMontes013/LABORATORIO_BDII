CREATE OR REPLACE PROCEDURE obtener_peso_en_gramos
IS
    CURSOR c_partes IS
        SELECT p#, weight
        FROM P;
    
    v_pnum  P.p#%TYPE;
    v_grams NUMBER;
BEGIN
    OPEN c_partes;
    LOOP
        FETCH c_partes INTO v_pnum, v_grams;
        EXIT WHEN c_partes%NOTFOUND;
        v_grams := v_grams * 453.592; -- Libras a gramos
        DBMS_OUTPUT.PUT_LINE('Parte: ' || v_pnum || ' - Peso en gramos: ' || v_grams);
    END LOOP;
    CLOSE c_partes;
END;
/
