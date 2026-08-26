SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_pub IS SELECT pub_id, pub_name FROM publisher;
    CURSOR c_book (p_pid NUMBER) IS SELECT title FROM book WHERE pub_id = p_pid;
    rp c_pub%ROWTYPE;
    rb c_book%ROWTYPE;
BEGIN
    OPEN c_pub;
    LOOP
        FETCH c_pub INTO rp;
        EXIT WHEN c_pub%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(rp.pub_name);
        OPEN c_book(rp.pub_id);
        LOOP
            FETCH c_book INTO rb;
            EXIT WHEN c_book%NOTFOUND;
            DBMS_OUTPUT.PUT_LINE('    ' || rb.title);
        END LOOP;
        CLOSE c_book;
    END LOOP;
    CLOSE c_pub;
END;
/
