SET SERVEROUTPUT ON;

DECLARE
    v_n NUMBER := MOD(23,12) + 1;
    v_last_day DATE;
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Today: ' ||
        TO_CHAR(SYSDATE,'Day, DD Month YYYY')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Date after ' || v_n || ' months: ' ||
        TO_CHAR(ADD_MONTHS(SYSDATE,v_n),'DD-MON-YYYY')
    );

    v_last_day := LAST_DAY(SYSDATE);

    DBMS_OUTPUT.PUT_LINE(
        'Last day of current month: ' ||
        TO_CHAR(v_last_day,'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Next Monday: ' ||
        TO_CHAR(NEXT_DAY(SYSDATE,'MONDAY'),'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Days left in this month: ' ||
        TRUNC(v_last_day - SYSDATE)
    );
END;
/
