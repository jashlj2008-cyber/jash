SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book IS SELECT book_id, title, stock FROM book WHERE stock < 5;
    r c_book%ROWTYPE;
    v_count NUMBER := 0;
BEGIN
    OPEN c_book;
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(r.book_id || ' - ' || r.title || ' - ' || r.stock || ' REORDER');
    END LOOP;
    CLOSE c_book;
    DBMS_OUTPUT.PUT_LINE('Total books to reorder = ' || v_count);
END;
/
