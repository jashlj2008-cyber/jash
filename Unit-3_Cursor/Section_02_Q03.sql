SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_pub IS SELECT pub_name, city, country FROM publisher;
    r c_pub%ROWTYPE;
BEGIN
    OPEN c_pub;
    LOOP
        FETCH c_pub INTO r;
        EXIT WHEN c_pub%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.pub_name || ' - ' || r.city || ' - ' || r.country);
    END LOOP;
    CLOSE c_pub;
END;
/
