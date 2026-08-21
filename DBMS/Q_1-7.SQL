SET SERVEROUTPUT ON;

<<outer>>
DECLARE
    v_city VARCHAR2(30) := 'Gujarat';
    v_num  NUMBER := 100;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- OUTER BLOCK ---');
    DBMS_OUTPUT.PUT_LINE('City: ' || v_city);
    DBMS_OUTPUT.PUT_LINE('Number: ' || v_num);

    <<middle>>
    DECLARE
        v_city VARCHAR2(30) := 'Ahmedabad';
        v_num  NUMBER := 200;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('--- MIDDLE BLOCK ---');
        DBMS_OUTPUT.PUT_LINE('City: ' || v_city);
        DBMS_OUTPUT.PUT_LINE('Number: ' || v_num);

        DECLARE
            v_num NUMBER := 300;
        BEGIN
            DBMS_OUTPUT.PUT_LINE('--- INNER BLOCK ---');
            DBMS_OUTPUT.PUT_LINE('City: ' || v_city);
            DBMS_OUTPUT.PUT_LINE('Number: ' || v_num);

            DBMS_OUTPUT.PUT_LINE(
                'Outer City: ' || outer.v_city
            );
        END;

        DBMS_OUTPUT.PUT_LINE(
            'Middle City after inner: ' || v_city
        );
    END;

    DBMS_OUTPUT.PUT_LINE(
        'Outer City after middle: ' || v_city
    );
    DBMS_OUTPUT.PUT_LINE(
        'Outer Number after middle: ' || v_num
    );
END;
/
