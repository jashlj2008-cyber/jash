SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book (p_pub VARCHAR2) IS
        SELECT b.title, b.price
        FROM book b JOIN publisher p ON b.pub_id = p.pub_id
        WHERE UPPER(p.pub_name) = UPPER(p_pub);
    r c_book%ROWTYPE;
BEGIN
    OPEN c_book('&publisher_name');
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title || ' - ' || r.price);
    END LOOP;
    CLOSE c_book;
END;
/
