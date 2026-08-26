SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_iss (p_month NUMBER) IS
        SELECT b.title, i.issue_date
        FROM book_issue i JOIN book b ON i.book_id = b.book_id
        WHERE EXTRACT(MONTH FROM i.issue_date) = p_month
          AND EXTRACT(YEAR FROM i.issue_date) = 2026;
    r c_iss%ROWTYPE;
BEGIN
    OPEN c_iss(&month_number);
    LOOP
        FETCH c_iss INTO r;
        EXIT WHEN c_iss%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title || ' - ' || TO_CHAR(r.issue_date, 'DD-MON-YYYY'));
    END LOOP;
    CLOSE c_iss;
END;
/
