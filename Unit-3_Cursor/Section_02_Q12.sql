SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book IS
        SELECT book_id, title, stock FROM book WHERE category = 'Database' FOR UPDATE;
    r c_book%ROWTYPE;
BEGIN
    OPEN c_book;
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        UPDATE book SET stock = stock + 10 WHERE CURRENT OF c_book;
        DBMS_OUTPUT.PUT_LINE(r.title || ' Old=' || r.stock || ' New=' || (r.stock + 10));
    END LOOP;
    CLOSE c_book;
    COMMIT;
END;
/
