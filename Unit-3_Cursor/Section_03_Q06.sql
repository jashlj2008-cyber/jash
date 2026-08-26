SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_iss (p_mid NUMBER) IS
        SELECT b.title, i.issue_date
        FROM book_issue i
        JOIN book b ON i.book_id = b.book_id
        JOIN lib_member m ON i.member_id = m.member_id
        WHERE m.member_id = p_mid;
    r c_iss%ROWTYPE;
BEGIN
    OPEN c_iss(&member_id);
    LOOP
        FETCH c_iss INTO r;
        EXIT WHEN c_iss%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.title || ' - ' || TO_CHAR(r.issue_date, 'DD-MON-YYYY'));
    END LOOP;
    CLOSE c_iss;
END;
/
