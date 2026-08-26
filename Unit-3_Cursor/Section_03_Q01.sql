SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book (p_cat VARCHAR2) IS
        SELECT book_id, title, price FROM book WHERE category = p_cat;
    r c_book%ROWTYPE;
BEGIN
    OPEN c_book('&category');
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.book_id || ' - ' || r.title || ' - ' || r.price);
    END LOOP;
    CLOSE c_book;
END;
/
