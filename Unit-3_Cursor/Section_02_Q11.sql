SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book IS SELECT title, price FROM book ORDER BY price DESC;
    r c_book%ROWTYPE;
BEGIN
    OPEN c_book;
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title || ' - ' || r.price);
        EXIT WHEN c_book%ROWCOUNT = 5;
    END LOOP;
    CLOSE c_book;
END;
/
