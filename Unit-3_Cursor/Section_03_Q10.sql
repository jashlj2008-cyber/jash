SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_iss (p_days NUMBER) IS
        SELECT issue_id, book_id, issue_date FROM book_issue
        WHERE return_date IS NULL AND SYSDATE - issue_date > p_days;
    r c_iss%ROWTYPE;
    v_fine NUMBER;
    v_total NUMBER := 0;
BEGIN
    OPEN c_iss(&days);
    LOOP
        FETCH c_iss INTO r;
        EXIT WHEN c_iss%NOTFOUND;
        v_fine := (SYSDATE - r.issue_date) * 2;
        v_total := v_total + v_fine;
        DBMS_OUTPUT.PUT_LINE(r.issue_id || ' - ' || r.book_id || ' Fine=' || ROUND(v_fine, 2));
    END LOOP;
    CLOSE c_iss;
    DBMS_OUTPUT.PUT_LINE('Total Fine = ' || ROUND(v_total, 2));
END;
/
