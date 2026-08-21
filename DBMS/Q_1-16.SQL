CREATE TABLE P1_16_DEPARTMENTS (
    DEPARTMENT_ID NUMBER PRIMARY KEY,
    DEPARTMENT_NAME VARCHAR2(60),
    LOCATION_ID NUMBER
);

INSERT INTO P1_16_DEPARTMENTS VALUES
(40,'Human Resources',2400);

INSERT INTO P1_16_DEPARTMENTS VALUES
(50,'Finance',2500);

COMMIT;
SET SERVEROUTPUT ON;

DECLARE
    v_id NUMBER := ((23 + 2) MOD 11 + 1) * 10;

    v_dname P1_16_DEPARTMENTS.DEPARTMENT_NAME%TYPE;
    v_loc   P1_16_DEPARTMENTS.LOCATION_ID%TYPE;
BEGIN
    SELECT DEPARTMENT_NAME, LOCATION_ID
    INTO v_dname, v_loc
    FROM P1_16_DEPARTMENTS
    WHERE DEPARTMENT_ID = v_id;

    DBMS_OUTPUT.PUT_LINE(
        'Dept ' || v_id ||
        ': ' || v_dname ||
        ' at location ' || v_loc
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Department not found.'
        );
END;
/
