SET SERVEROUTPUT ON;

DECLARE
    v_monthly_salary NUMBER := 50000;
    v_existing_emi NUMBER := 5000;
    v_loan_amount NUMBER := 2000000;
    v_annual_rate NUMBER := 9;
    v_tenure NUMBER := 60;

    v_monthly_rate NUMBER;
    v_emi NUMBER;
    v_foir_limit NUMBER;
    v_max_loan NUMBER;
    v_approved_amount NUMBER;

    v_decision VARCHAR2(20);
BEGIN
    v_monthly_rate := v_annual_rate / 12 / 100;
    v_foir_limit := v_monthly_salary * 0.40;
    v_max_loan := v_monthly_salary * 60;
    IF v_monthly_salary < 25000 THEN v_approved_amount := 0;
    v_decision := 'REJECTED';

        DBMS_OUTPUT.PUT_LINE('Rejected: Minimum salary is Rs.25000.');

    ELSIF v_loan_amount > v_max_loan THEN
        v_approved_amount := v_max_loan;

        v_emi := ROUND(v_approved_amount * v_monthly_rate * POWER(1 + v_monthly_rate, v_tenure) / (POWER(1 + v_monthly_rate,v_tenure) - 1),2);

        IF v_existing_emi + v_emi <= v_foir_limit THEN
            v_decision := 'CONDITIONAL';
        ELSE
            v_decision := 'REJECTED';
        END IF;

    ELSE

        v_approved_amount := v_loan_amount;

        v_emi := ROUND(v_approved_amount * v_monthly_rate * POWER(1 + v_monthly_rate,v_tenure) / (POWER(1 + v_monthly_rate,v_tenure) - 1),2);


        IF v_existing_emi + v_emi > v_foir_limit THEN

            /*
              Reduce loan by Rs.10,000 until
              EMI becomes affordable.
            */

            WHILE v_approved_amount > 0
              AND v_existing_emi + v_emi > v_foir_limit
            LOOP

                v_approved_amount := v_approved_amount - 10000;

                v_emi := ROUND(
                        v_approved_amount *
                        v_monthly_rate *
                        POWER(
                            1 + v_monthly_rate,
                            v_tenure
                        ) /
                        (
                            POWER(
                                1 + v_monthly_rate,
                                v_tenure
                            ) - 1
                        ),
                        2
                    );
            END LOOP;


            IF v_approved_amount > 0 THEN
                v_decision := 'CONDITIONAL';
            ELSE
                v_decision := 'REJECTED';
            END IF;

        ELSE
            v_decision := 'APPROVED';
        END IF;
    END IF;


    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('     LOAN AFFORDABILITY');
    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('Monthly Salary: Rs.' || v_monthly_salary);
    DBMS_OUTPUT.PUT_LINE('Existing EMI: Rs.' || v_existing_emi);
    DBMS_OUTPUT.PUT_LINE('Requested Loan: Rs.' || v_loan_amount);
    DBMS_OUTPUT.PUT_LINE('FOIR Limit: Rs.' || v_foir_limit);
    DBMS_OUTPUT.PUT_LINE('Maximum Loan Limit: Rs.' || v_max_loan);
    DBMS_OUTPUT.PUT_LINE('Approved Amount: Rs.' || v_approved_amount);
    DBMS_OUTPUT.PUT_LINE('Calculated EMI: Rs.' || NVL(v_emi,0));
    DBMS_OUTPUT.PUT_LINE('Decision: ' || v_decision);
END;
/
