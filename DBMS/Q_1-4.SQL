CREATE TABLE P1_4_EMPLOYEES (
    EMPLOYEE_ID NUMBER PRIMARY KEY,
    FIRST_NAME VARCHAR2(50),
    SALARY NUMBER(10,2)
);

INSERT INTO P1_4_EMPLOYEES VALUES (102, 'JASH_EMPLOYEE', 35000);
INSERT INTO P1_4_EMPLOYEES VALUES (123, 'RAHUL', 30000);

COMMIT;
SET SERVEROUTPUT ON;

DECLARE
    v_id   NUMBER := 100 + MOD(23,7);
    v_fname P1_4_EMPLOYEES.FIRST_NAME%TYPE;
    v_sal   P1_4_EMPLOYEES.SALARY%TYPE;
BEGIN
    SELECT FIRST_NAME, SALARY
    INTO v_fname, v_sal
    FROM P1_4_EMPLOYEES
    WHERE EMPLOYEE_ID = v_id;

    DBMS_OUTPUT.PUT_LINE(
        'Employee: ' || v_fname ||
        ' earns Rs.' || v_sal ||
        ' per month.'
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Employee not found - check the ID.'
        );
END;
/
