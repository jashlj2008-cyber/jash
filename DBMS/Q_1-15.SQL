CREATE TABLE P1_15_EMPLOYEES (
    EMPLOYEE_ID NUMBER PRIMARY KEY,
    FIRST_NAME VARCHAR2(50),
    DEPARTMENT_ID NUMBER,
    SALARY NUMBER(10,2)
);

INSERT INTO P1_15_EMPLOYEES VALUES (1,'Amit',40,30000);
INSERT INTO P1_15_EMPLOYEES VALUES (2,'JASH',40,40000);
INSERT INTO P1_15_EMPLOYEES VALUES (3,'Rahul',40,35000);
INSERT INTO P1_15_EMPLOYEES VALUES (4,'Neha',60,45000);

COMMIT;
SET SERVEROUTPUT ON;

DECLARE
    v_dept NUMBER := (MOD(23,6) + 1) * 10;

    v_cnt NUMBER;
    v_avg NUMBER;
    v_max NUMBER;
BEGIN
    SELECT COUNT(*),
           ROUND(AVG(SALARY),2),
           MAX(SALARY)
    INTO v_cnt, v_avg, v_max
    FROM P1_15_EMPLOYEES
    WHERE DEPARTMENT_ID = v_dept;

    DBMS_OUTPUT.PUT_LINE('Department ID: ' || v_dept);
    DBMS_OUTPUT.PUT_LINE('Employee Count: ' || v_cnt);
    DBMS_OUTPUT.PUT_LINE('Average Salary: Rs.' || v_avg);
    DBMS_OUTPUT.PUT_LINE('Maximum Salary: Rs.' || v_max);

    /*
      COUNT(*) returns 0 instead of NO_DATA_FOUND
      because aggregate functions return one row
      even when no employees match the condition.
    */
END;
/
