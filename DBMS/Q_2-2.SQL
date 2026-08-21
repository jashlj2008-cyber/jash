SET SERVEROUTPUT ON;

DECLARE
    v_gross_salary NUMBER := 1000000;
    v_standard_deduction NUMBER := 75000;
    v_taxable NUMBER;

    v_tax NUMBER := 0;
    v_tds NUMBER;
    v_monthly_salary NUMBER;

    v_slab_amount NUMBER;
BEGIN
    v_taxable := GREATEST(
        v_gross_salary - v_standard_deduction,
        0
    );

    /*
      Searched CASE is used as required.
    */

    v_tax :=
        CASE
            WHEN v_taxable <= 300000 THEN 0

            WHEN v_taxable <= 700000 THEN
                (v_taxable - 300000) * 0.05

            WHEN v_taxable <= 1000000 THEN
                400000 * 0.05 +
                (v_taxable - 700000) * 0.10

            WHEN v_taxable <= 1200000 THEN
                400000 * 0.05 +
                300000 * 0.10 +
                (v_taxable - 1000000) * 0.15

            WHEN v_taxable <= 1500000 THEN
                400000 * 0.05 +
                300000 * 0.10 +
                200000 * 0.15 +
                (v_taxable - 1200000) * 0.20

            ELSE
                400000 * 0.05 +
                300000 * 0.10 +
                200000 * 0.15 +
                300000 * 0.20 +
                (v_taxable - 1500000) * 0.30
        END;

    v_tds := v_tax / 12;
    v_monthly_salary := v_gross_salary / 12;

    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('       INCOME TAX');
    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE(
        'Gross Salary: Rs.' || v_gross_salary
    );
    DBMS_OUTPUT.PUT_LINE(
        'Standard Deduction: Rs.' ||
        v_standard_deduction
    );
    DBMS_OUTPUT.PUT_LINE(
        'Taxable Income: Rs.' || v_taxable
    );
    DBMS_OUTPUT.PUT_LINE(
        'Total Tax: Rs.' || ROUND(v_tax,2)
    );
    DBMS_OUTPUT.PUT_LINE(
        'Monthly TDS: Rs.' || ROUND(v_tds,2)
    );
    DBMS_OUTPUT.PUT_LINE(
        'Monthly Gross Salary: Rs.' ||
        ROUND(v_monthly_salary,2)
    );

    IF v_tax = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'No tax this year - save more with PPF/ELSS!'
        );
    END IF;
END;
/
