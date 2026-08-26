SET SERVEROUTPUT ON;
BEGIN
    FOR r IN (SELECT book_id, title, price FROM book) LOOP
        DBMS_OUTPUT.PUT_LINE(r.book_id || ' - ' || r.title || ' - ' || r.price);
    END LOOP;
END;
/
