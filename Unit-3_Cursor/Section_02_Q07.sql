SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book IS SELECT book_id, title FROM book;
    r c_book%ROWTYPE;
BEGIN
    IF c_book%ISOPEN THEN
        DBMS_OUTPUT.PUT_LINE('Cursor already open');
    ELSE
        OPEN c_book;
    END IF;
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.book_id || ' - ' || r.title);
    END LOOP;
    CLOSE c_book;
    IF NOT c_book%ISOPEN THEN
        DBMS_OUTPUT.PUT_LINE('Cursor is now closed - ISOPEN is FALSE');
    END IF;
END;
/
