SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book IS SELECT title, price, stock FROM book;
    r c_book%ROWTYPE;
    v_value NUMBER;
    v_total NUMBER := 0;
BEGIN
    OPEN c_book;
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        v_value := r.price * r.stock;
        v_total := v_total + v_value;
        DBMS_OUTPUT.PUT_LINE(r.title || ' = ' || v_value);
    END LOOP;
    CLOSE c_book;
    DBMS_OUTPUT.PUT_LINE('Grand Total = ' || v_total);
END;
/
