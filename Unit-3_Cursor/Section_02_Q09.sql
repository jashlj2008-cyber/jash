SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_join IS
        SELECT b.title, p.pub_name, p.country
        FROM book b JOIN publisher p ON b.pub_id = p.pub_id;
    r c_join%ROWTYPE;
BEGIN
    OPEN c_join;
    LOOP
        FETCH c_join INTO r;
        EXIT WHEN c_join%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title || ' - ' || r.pub_name || ' - ' || r.country);
    END LOOP;
    CLOSE c_join;
END;
/
