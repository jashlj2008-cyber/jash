SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book (p_cat VARCHAR2 DEFAULT 'Database') IS
        SELECT title, category FROM book WHERE category = p_cat;
    r c_book%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Default (Database) ---');
    OPEN c_book;
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title);
    END LOOP;
    CLOSE c_book;

    DBMS_OUTPUT.PUT_LINE('--- Networking ---');
    OPEN c_book('Networking');
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title);
    END LOOP;
    CLOSE c_book;
END;
/
