SET SERVEROUTPUT ON;

DECLARE
    v_celsius NUMBER := MOD(23,20) + 25;
    v_fahrenheit NUMBER;
    v_kelvin NUMBER;

    v_f2 NUMBER := 98.6;
    v_c2 NUMBER;
BEGIN
    v_fahrenheit := ROUND(v_celsius * 9 / 5 + 32, 1);
    v_kelvin := v_celsius + 273.15;

    v_c2 := (v_f2 - 32) * 5 / 9;

    DBMS_OUTPUT.PUT_LINE('Celsius: ' || v_celsius || ' °C');
    DBMS_OUTPUT.PUT_LINE('Fahrenheit: ' || v_fahrenheit || ' °F');
    DBMS_OUTPUT.PUT_LINE('Kelvin: ' || v_kelvin || ' K');

    DBMS_OUTPUT.PUT_LINE(
        '98.6 Fahrenheit in Celsius: ' ||
        ROUND(v_c2,2) || ' °C'
    );
END;
/
