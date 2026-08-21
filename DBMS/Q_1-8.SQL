SET SERVEROUTPUT ON;

DECLARE
    v_name VARCHAR2(100) := 'JASH';
    v_roll NUMBER := 23;
    v_dob DATE := TO_DATE('15-MAR-2004','DD-MON-YYYY');

    v_upper VARCHAR2(100);
    v_first VARCHAR2(50);
    v_id VARCHAR2(50);
    v_age NUMBER;
    v_display_name VARCHAR2(100);
BEGIN
    v_upper := UPPER(v_name);

    IF INSTR(v_upper, ' ') > 0 THEN
        v_first := SUBSTR(
            v_upper,
            1,
            INSTR(v_upper,' ') - 1
        );
    ELSE
        v_first := v_upper;
    END IF;

    v_id :=
        'LJICA' ||
        TO_CHAR(v_dob,'YYYY') ||
        LPAD(v_roll,3,'0');

    v_age :=
        TRUNC(MONTHS_BETWEEN(SYSDATE,v_dob)/12);

    v_display_name := v_upper;

    IF LENGTH(v_display_name) > 20 THEN
        v_display_name :=
            SUBSTR(v_display_name,1,20);
    END IF;

    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('       LJICA STUDENT ID');
    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Name',15) || ': ' || v_display_name
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('First Name',15) || ': ' || v_first
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Roll No',15) || ': ' || v_roll
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Student ID',15) || ': ' || v_id
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Date of Birth',15) || ': ' ||
        TO_CHAR(v_dob,'DD-MON-YYYY')
    );
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Age',15) || ': ' || v_age
    );
    DBMS_OUTPUT.PUT_LINE('================================');
END;
/
