SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book (p_cat VARCHAR2) IS
        SELECT title, price FROM book WHERE category = p_cat FOR UPDATE;
    r c_book%ROWTYPE;
    v_new NUMBER;
BEGIN
    OPEN c_book('&category');
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        v_new := r.price * 1.10;
        UPDATE book SET price = v_new WHERE CURRENT OF c_book;
        DBMS_OUTPUT.PUT_LINE(r.title || ' Old=' || r.price || ' New=' || ROUND(v_new, 2));
    END LOOP;
    CLOSE c_book;
    COMMIT;
END;
/
