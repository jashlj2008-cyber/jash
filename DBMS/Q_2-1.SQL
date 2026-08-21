SET SERVEROUTPUT ON;

DECLARE
    v_name VARCHAR2(50) := 'JASH';

    v_m1 NUMBER := 83;
    v_m2 NUMBER := 78;
    v_m3 NUMBER := 91;
    v_m4 NUMBER := 74;
    v_m5 NUMBER := 86;

    v_total NUMBER;
    v_pct NUMBER;
    v_grade VARCHAR2(10);
    v_result VARCHAR2(30);
BEGIN
    v_total := v_m1 + v_m2 + v_m3 + v_m4 + v_m5;

    v_pct := v_total / 5;

    IF v_pct >= 90 THEN
        v_grade := 'A+';
    ELSIF v_pct >= 80 THEN
        v_grade := 'A';
    ELSIF v_pct >= 70 THEN
        v_grade := 'B';
    ELSIF v_pct >= 60 THEN
        v_grade := 'C';
    ELSIF v_pct >= 50 THEN
        v_grade := 'D';
    ELSE
        v_grade := 'FAIL';
    END IF;

    IF v_m1 < 35 THEN
        v_result := 'DETAINED - Subject 1';
    ELSIF v_m2 < 35 THEN
        v_result := 'DETAINED - Subject 2';
    ELSIF v_m3 < 35 THEN
        v_result := 'DETAINED - Subject 3';
    ELSIF v_m4 < 35 THEN
        v_result := 'DETAINED - Subject 4';
    ELSIF v_m5 < 35 THEN
        v_result := 'DETAINED - Subject 5';
    ELSE
        IF v_pct >= 75 THEN
            v_result := 'Distinction';
        ELSIF v_pct >= 60 THEN
            v_result := 'First Class';
        ELSIF v_pct >= 50 THEN
            v_result := 'Second Class';
        ELSE
            v_result := 'Pass';
        END IF;
    END IF;

    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('       GRADE CARD');
    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Subject 1: ' || v_m1);
    DBMS_OUTPUT.PUT_LINE('Subject 2: ' || v_m2);
    DBMS_OUTPUT.PUT_LINE('Subject 3: ' || v_m3);
    DBMS_OUTPUT.PUT_LINE('Subject 4: ' || v_m4);
    DBMS_OUTPUT.PUT_LINE('Subject 5: ' || v_m5);
    DBMS_OUTPUT.PUT_LINE('Total: ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage: ' || v_pct || '%');
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
END;
/
