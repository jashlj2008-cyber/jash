SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_book (p_min NUMBER, p_max NUMBER) IS
        SELECT book_id, title, price FROM book WHERE price BETWEEN p_min AND p_max;
    r c_book%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Name: Your Name');
    OPEN c_book(300, 700);
    LOOP
        FETCH c_book INTO r;
        EXIT WHEN c_book%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.book_id || ' - ' || r.title || ' - ' || r.price);
    END LOOP;
    CLOSE c_book;
END;
/
