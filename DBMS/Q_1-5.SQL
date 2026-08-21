CREATE TABLE P1_5_EMPLOYEES (
    EMPLOYEE_ID NUMBER PRIMARY KEY,
    FIRST_NAME VARCHAR2(50),
    JOB_ID VARCHAR2(20),
    DEPARTMENT_ID NUMBER,
    SALARY NUMBER(10,2),
    HIRE_DATE DATE
);

INSERT INTO P1_5_EMPLOYEES
VALUES
(106, 'JASH', 'IT_PROG', 60, 45000, DATE '2018-06-15');

COMMIT;
SET SERVEROUTPUT ON;

DECLARE
    v_id NUMBER := 100 + MOD(23,9) + 1;

    v_emp P1_5_EMPLOYEES%ROWTYPE;

    v_yrs NUMBER;
BEGIN
    SELECT *
    INTO v_emp
    FROM P1_5_EMPLOYEES
    WHERE EMPLOYEE_ID = v_id;

    v_yrs := TRUNC(
        MONTHS_BETWEEN(SYSDATE, v_emp.HIRE_DATE) / 12
    );

    DBMS_OUTPUT.PUT_LINE('------------------------------');
    DBMS_OUTPUT.PUT_LINE('      EMPLOYEE PROFILE');
    DBMS_OUTPUT.PUT_LINE('------------------------------');
    DBMS_OUTPUT.PUT_LINE('Name       : ' || v_emp.FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('Job ID     : ' || v_emp.JOB_ID);
    DBMS_OUTPUT.PUT_LINE('Department : ' || v_emp.DEPARTMENT_ID);
    DBMS_OUTPUT.PUT_LINE(
        'Salary     : ' || TO_CHAR(v_emp.SALARY,'Rs.99,999')
    );
    DBMS_OUTPUT.PUT_LINE(
        'Hire Date  : ' || TO_CHAR(v_emp.HIRE_DATE,'DD-MON-YYYY')
    );
    DBMS_OUTPUT.PUT_LINE('Experience : ' || v_yrs || ' years');

    IF v_yrs > 10 THEN
        DBMS_OUTPUT.PUT_LINE('Status     : Senior Employee');
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found.');
END;
/
