CREATE TABLE P1_21_EMPLOYEES (
    EMPLOYEE_ID NUMBER PRIMARY KEY,
    FIRST_NAME VARCHAR2(50),
    JOB_ID VARCHAR2(20),
    SALARY NUMBER(10,2)
);

INSERT INTO P1_21_EMPLOYEES
VALUES (103,'JASH','IT_PROG',45000);

COMMIT;
SET SERVEROUTPUT ON;

DECLARE
    v_id NUMBER := 100 + MOD(23,20);

    v_emp P1_21_EMPLOYEES%ROWTYPE;

    v_da NUMBER;
    v_hra NUMBER;
    v_pf NUMBER;
    v_net NUMBER;
BEGIN
    SELECT *
    INTO v_emp
    FROM P1_21_EMPLOYEES
    WHERE EMPLOYEE_ID = v_id;

    v_da := v_emp.SALARY * 0.40;
    v_hra := v_emp.SALARY * 0.20;
    v_pf := v_emp.SALARY * 0.12;

    v_net :=
        v_emp.SALARY +
        v_da +
        v_hra -
        v_pf;

    DBMS_OUTPUT.PUT_LINE('====================================');
    DBMS_OUTPUT.PUT_LINE('             SALARY SLIP');
    DBMS_OUTPUT.PUT_LINE('====================================');
    DBMS_OUTPUT.PUT_LINE(
        'Company: LJ Institute'
    );
    DBMS_OUTPUT.PUT_LINE(
        'Month: ' || TO_CHAR(SYSDATE,'Month YYYY')
    );
    DBMS_OUTPUT.PUT_LINE('Employee ID: ' || v_emp.EMPLOYEE_ID);
    DBMS_OUTPUT.PUT_LINE('Employee Name: ' || v_emp.FIRST_NAME);
    DBMS_OUTPUT.PUT_LINE('Job: ' || v_emp.JOB_ID);
    DBMS_OUTPUT.PUT_LINE('------------------------------------');

    DBMS_OUTPUT.PUT_LINE(
        RPAD('Basic Salary',20) ||
        LPAD(TO_CHAR(v_emp.SALARY,'99,99,999.99'),15)
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('DA (40%)',20) ||
        LPAD(TO_CHAR(v_da,'99,99,999.99'),15)
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('HRA (20%)',20) ||
        LPAD(TO_CHAR(v_hra,'99,99,999.99'),15)
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('PF Deduction (12%)',20) ||
        LPAD(TO_CHAR(v_pf,'99,99,999.99'),15)
    );

    DBMS_OUTPUT.PUT_LINE('------------------------------------');

    DBMS_OUTPUT.PUT_LINE(
        RPAD('NET PAY',20) ||
        LPAD(TO_CHAR(v_net,'99,99,999.99'),15)
    );

    DBMS_OUTPUT.PUT_LINE('====================================');
END;
/
