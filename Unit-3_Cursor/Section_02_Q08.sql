SET SERVEROUTPUT ON;
DECLARE
    CURSOR c_issue IS SELECT issue_id, book_id, issue_date FROM book_issue WHERE return_date IS NULL;
    r c_issue%ROWTYPE;
BEGIN
    OPEN c_issue;
    LOOP
        FETCH c_issue INTO r;
        EXIT WHEN c_issue%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(r.issue_id || ' - ' || r.book_id || ' - ' || r.issue_date);
    END LOOP;
    IF c_issue%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('All books returned');
    END IF;
    CLOSE c_issue;
END;
/
