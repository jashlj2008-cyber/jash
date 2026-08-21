SET SERVEROUTPUT ON;

DECLARE
    v_n NUMBER := 5 + MOD(23,8);

    v_a NUMBER := 0;
    v_b NUMBER := 1;
    v_c NUMBER;

    v_i NUMBER := 1;

    v_num NUMBER;
    v_div NUMBER;
    v_prime BOOLEAN;

    v_count NUMBER := 0;

    v_x NUMBER := 84;
    v_y NUMBER := 36;
    v_temp NUMBER;
    v_gcd NUMBER;

    v_perfect_num NUMBER := 28;
    v_sum NUMBER := 0;
    v_d NUMBER := 1;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- FIBONACCI ---');

    WHILE v_i <= v_n LOOP
        DBMS_OUTPUT.PUT_LINE(v_a);

        v_c := v_a + v_b;
        v_a := v_b;
        v_b := v_c;

        v_i := v_i + 1;
    END LOOP;


    DBMS_OUTPUT.PUT_LINE('--- PRIMES 1 TO 100 ---');

    v_num := 2;

    WHILE v_num <= 100 LOOP

        v_div := 2;
        v_prime := TRUE;

        WHILE v_div <= TRUNC(SQRT(v_num)) LOOP
            IF MOD(v_num,v_div) = 0 THEN
                v_prime := FALSE;
                EXIT;
            END IF;

            v_div := v_div + 1;
        END LOOP;

        IF v_prime THEN
            DBMS_OUTPUT.PUT_LINE(v_num);
            v_count := v_count + 1;
        END IF;

        v_num := v_num + 1;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        'Total Primes: ' || v_count
    );


    DBMS_OUTPUT.PUT_LINE('--- GCD ---');

    WHILE v_y <> 0 LOOP
        v_temp := MOD(v_x,v_y);
        v_x := v_y;
        v_y := v_temp;
    END LOOP;

    v_gcd := v_x;

    DBMS_OUTPUT.PUT_LINE(
        'GCD = ' || v_gcd
    );


    DBMS_OUTPUT.PUT_LINE('--- PERFECT NUMBER ---');

    WHILE v_d < v_perfect_num LOOP
        IF MOD(v_perfect_num,v_d) = 0 THEN
            v_sum := v_sum + v_d;
        END IF;

        v_d := v_d + 1;
    END LOOP;

    IF v_sum = v_perfect_num THEN
        DBMS_OUTPUT.PUT_LINE(
            v_perfect_num || ' is a Perfect Number'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            v_perfect_num || ' is NOT a Perfect Number'
        );
    END IF;
END;
/
