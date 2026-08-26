SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book (p_cat VARCHAR2) IS
        SELECT book_id, title FROM book WHERE category = p_cat;
    v_count NUMBER := 0;
BEGIN
    FOR r IN c_book('Database') LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(r.book_id || ' - ' || r.title);
    END LOOP;
    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No books found');
    END IF;
END;
/
