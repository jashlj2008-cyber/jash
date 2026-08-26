SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_mem (p_letter VARCHAR2) IS
        SELECT member_name FROM lib_member
        WHERE UPPER(member_name) LIKE UPPER(p_letter) || '%';
    r c_mem%ROWTYPE;
BEGIN
    OPEN c_mem('&letter');
    LOOP
        FETCH c_mem INTO r;
        EXIT WHEN c_mem%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.member_name);
    END LOOP;
    CLOSE c_mem;
END;
/
