SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_pub (p_country VARCHAR2) IS
        SELECT pub_name, city FROM publisher WHERE country = p_country;
    r c_pub%ROWTYPE;
    v_found BOOLEAN := FALSE;
    v_country VARCHAR2(30) := '&country';
BEGIN
    OPEN c_pub(v_country);
    LOOP
        FETCH c_pub INTO r;
        EXIT WHEN c_pub%NOTFOUND;
        v_found := TRUE;
        DBMS_OUTPUT.PUT_LINE(r.pub_name || ' - ' || r.city);
    END LOOP;
    CLOSE c_pub;
    IF NOT v_found THEN
        DBMS_OUTPUT.PUT_LINE('No publisher found in ' || v_country);
    END IF;
END;
/
