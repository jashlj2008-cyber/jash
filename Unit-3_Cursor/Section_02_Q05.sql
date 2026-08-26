SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_mem IS SELECT member_name, course, semester FROM lib_member;
    r c_mem%ROWTYPE;
    v_sr NUMBER := 0;
BEGIN
    OPEN c_mem;
    LOOP
        FETCH c_mem INTO r;
        EXIT WHEN c_mem%NOTFOUND;
        v_sr := v_sr + 1;
        DBMS_OUTPUT.PUT_LINE(v_sr || '. ' || UPPER(r.member_name) || ' (' || r.course || ' - Sem ' || r.semester || ')');
    END LOOP;
    CLOSE c_mem;
END;
/
