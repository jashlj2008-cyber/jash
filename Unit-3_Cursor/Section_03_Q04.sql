SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_mem (p_course VARCHAR2, p_sem NUMBER) IS
        SELECT member_name, join_date FROM lib_member
        WHERE course = p_course AND semester = p_sem;
    r c_mem%ROWTYPE;
BEGIN
    OPEN c_mem('&course', &semester);
    LOOP
        FETCH c_mem INTO r;
        EXIT WHEN c_mem%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.member_name || ' - ' || TO_CHAR(r.join_date, 'DD-MON-YYYY'));
    END LOOP;
    CLOSE c_mem;
END;
/
