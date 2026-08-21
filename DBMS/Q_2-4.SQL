SET SERVEROUTPUT ON;

DECLARE
    v_table NUMBER := MOD(23,9) + 2;
    v_height NUMBER := 5 + MOD(23,5);
BEGIN

    DBMS_OUTPUT.PUT_LINE('--- MULTIPLICATION TABLE ---');

    FOR i IN 1..20 LOOP
        DBMS_OUTPUT.PUT_LINE(
            v_table || ' x ' || i ||
            ' = ' || v_table * i
        );
    END LOOP;


    DBMS_OUTPUT.PUT_LINE('--- TABLES 2 TO 5 ---');

    FOR t IN 2..5 LOOP
        FOR i IN 1..10 LOOP
            DBMS_OUTPUT.PUT_LINE(
                LPAD(t || ' x ' || i || ' = ' ||
                t*i,15)
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE('----------------');
    END LOOP;


    DBMS_OUTPUT.PUT_LINE('--- STAR TRIANGLE ---');

    FOR i IN 1..v_height LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD('*',i,'*')
        );
    END LOOP;


    DBMS_OUTPUT.PUT_LINE('--- NUMBER PYRAMID ---');

    FOR i IN 1..6 LOOP
        DECLARE
            v_line VARCHAR2(100) := '';
        BEGIN
            FOR j IN 1..i LOOP
                v_line := v_line || j;
            END LOOP;

            DBMS_OUTPUT.PUT_LINE(v_line);
        END;
    END LOOP;


    DBMS_OUTPUT.PUT_LINE('--- REVERSE TRIANGLE ---');

    FOR i IN REVERSE 1..v_height LOOP
        DBMS_OUTPUT.PUT_LINE(
            RPAD('*',i,'*')
        );
    END LOOP;

END;
/
