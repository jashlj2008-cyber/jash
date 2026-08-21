SET SERVEROUTPUT ON;

DECLARE
    v_name VARCHAR2(50) := 'JASH';

    v_attendance NUMBER := 85;
    v_theory NUMBER := 55;
    v_practical NUMBER := 25;
    v_assignment NUMBER := 8;

    v_total NUMBER;
    v_percentage NUMBER;
    v_grade VARCHAR2(10);
    v_result VARCHAR2(50);
    v_remark VARCHAR2(100);
BEGIN

    IF v_attendance < 40 THEN
        v_result := 'DETAINED';
        v_remark := 'Attendance below 40%';

    ELSIF v_theory < 28 THEN
        v_result := 'FAIL in Theory';
        v_remark := 'Theory marks below passing marks';

    ELSIF v_practical < 12 THEN
        v_result := 'FAIL in Practical';
        v_remark := 'Practical marks below passing marks';

    ELSE
        v_total :=
            v_theory +
            v_practical +
            LEAST(v_assignment,10);

        v_percentage :=
            ROUND((v_total / 110) * 100,2);

        v_grade :=
            CASE
                WHEN v_percentage >= 90 THEN 'A+'
                WHEN v_percentage >= 80 THEN 'A'
                WHEN v_percentage >= 70 THEN 'B'
                WHEN v_percentage >= 60 THEN 'C'
                WHEN v_percentage >= 50 THEN 'D'
                ELSE 'FAIL'
            END;

        v_result := 'PASS';

        IF v_percentage >= 75 THEN
            v_remark := 'Distinction';
        ELSIF v_percentage >= 60 THEN
            v_remark := 'First Class';
        ELSIF v_percentage >= 50 THEN
            v_remark := 'Second Class';
        ELSE
            v_remark := 'Pass';
        END IF;
    END IF;


    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('       LJICA RESULT');
    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Attendance: ' || v_attendance || '%');
    DBMS_OUTPUT.PUT_LINE('Theory: ' || v_theory || '/70');
    DBMS_OUTPUT.PUT_LINE('Practical: ' || v_practical || '/30');
    DBMS_OUTPUT.PUT_LINE('Assignment: ' || v_assignment || '/10');

    IF v_total IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Total: ' || v_total);
        DBMS_OUTPUT.PUT_LINE('Percentage: ' || v_percentage || '%');
        DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
    END IF;

    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
    DBMS_OUTPUT.PUT_LINE('Remark: ' || v_remark);
END;
/
