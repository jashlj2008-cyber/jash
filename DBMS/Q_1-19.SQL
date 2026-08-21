SET SERVEROUTPUT ON;

<<bank>>
DECLARE
    v_bank VARCHAR2(50) := 'LJ Bank';
    v_total_deposit NUMBER := 0;
BEGIN

    <<branch>>
    DECLARE
        v_branch VARCHAR2(50) := 'Ahmedabad';
        v_dep NUMBER := 23 * 1000;
    BEGIN

        bank.v_total_deposit :=
            bank.v_total_deposit + v_dep;

        <<counter>>
        DECLARE
            v_token NUMBER := 1;
        BEGIN
            DBMS_OUTPUT.PUT_LINE(
                bank.v_bank || ' | ' ||
                branch.v_branch || ' | Token ' ||
                v_token
            );
        END;

        /*
        Uncommenting the following statement will
        produce PLS-00201 because v_token belongs
        to the inner block.

        DBMS_OUTPUT.PUT_LINE(v_token);
        */

    END;

    DBMS_OUTPUT.PUT_LINE(
        'Total Deposit: Rs.' ||
        bank.v_total_deposit
    );
END;
/
