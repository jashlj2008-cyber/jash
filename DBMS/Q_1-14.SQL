SET SERVEROUTPUT ON;

DECLARE
    c_gst CONSTANT NUMBER := 18;

    v_plan NUMBER := 599;
    v_gst NUMBER;
    v_total NUMBER;
    v_validity DATE;
BEGIN
    v_gst := v_plan * c_gst / 100;
    v_total := v_plan + v_gst;
    v_validity := SYSDATE + 28;

    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('       MOBILE RECHARGE');
    DBMS_OUTPUT.PUT_LINE('================================');

    DBMS_OUTPUT.PUT_LINE(
        RPAD('Plan Price:',18) ||
        TO_CHAR(v_plan,'99,999.99')
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('GST @ 18%:',18) ||
        TO_CHAR(v_gst,'99,999.99')
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('Total:',18) ||
        TO_CHAR(v_total,'99,999.99')
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('Valid Till:',18) ||
        TO_CHAR(v_validity,'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE('================================');
END;
/
