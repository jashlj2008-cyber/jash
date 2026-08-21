SET SERVEROUTPUT ON;

DECLARE
    -- Bug 1 fixed: assignment uses :=
    -- Bug 2 fixed: VARCHAR2 size increased to 50
    v_name VARCHAR2(50) := 'JASH';

    -- Bug 3 fixed: CONSTANT must have a value
    c_bonus_rate CONSTANT NUMBER := 0.10;

    -- Bug 4 fixed: semicolon added
    v_sal NUMBER := 23 * 1000 + 20000;

    v_bonus NUMBER;
    v_fname VARCHAR2(50);
BEGIN
    v_bonus := v_sal * c_bonus_rate;

    -- Bug 5 fixed: SELECT inside PL/SQL requires INTO
    SELECT FIRST_NAME
    INTO v_fname
    FROM P1_4_EMPLOYEES
    WHERE EMPLOYEE_ID = 102;

    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Employee: ' || v_fname);
    DBMS_OUTPUT.PUT_LINE('Salary: Rs.' || v_sal);
    DBMS_OUTPUT.PUT_LINE('Bonus: Rs.' || v_bonus);
END;
/
