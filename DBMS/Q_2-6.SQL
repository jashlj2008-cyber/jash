SET SERVEROUTPUT ON;

DECLARE
    v_food_total NUMBER := 450;
    v_distance NUMBER := 6;

    v_rain CHAR(1) := 'Y';
    v_late_night CHAR(1) := 'N';
    v_festival CHAR(1) := 'N';
    v_peak CHAR(1) := 'Y';

    v_base NUMBER;
    v_rain_charge NUMBER := 0;
    v_late_charge NUMBER := 0;
    v_festival_charge NUMBER := 0;
    v_peak_charge NUMBER := 0;

    v_delivery NUMBER;
    v_discount NUMBER := 0;
    v_final_delivery NUMBER;
    v_grand_total NUMBER;
BEGIN
    IF v_distance < 3 THEN
        v_base := 0;
    ELSIF v_distance <= 8 THEN
        v_base := 29;
    ELSIF v_distance <= 15 THEN
        v_base := 49;
    ELSE
        v_base := 79;
    END IF;


    v_rain_charge :=
        CASE
            WHEN v_rain = 'Y' THEN v_base * 0.20
            ELSE 0
        END;

    v_late_charge :=
        CASE
            WHEN v_late_night = 'Y' THEN v_base * 0.15
            ELSE 0
        END;

    v_festival_charge :=
        CASE
            WHEN v_festival = 'Y' THEN v_base * 0.10
            ELSE 0
        END;

    v_peak_charge :=
        CASE
            WHEN v_peak = 'Y' THEN v_base * 0.10
            ELSE 0
        END;


    v_delivery :=
        v_base +
        v_rain_charge +
        v_late_charge +
        v_festival_charge +
        v_peak_charge;


    IF v_food_total > 499 THEN
        v_discount := v_delivery;
    ELSIF v_food_total > 0 AND
          v_late_night = 'Y' THEN
        v_discount := v_delivery * 0.50;
    END IF;


    v_final_delivery :=
        ROUND(v_delivery - v_discount);

    v_grand_total :=
        v_food_total + v_final_delivery;


    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('     DELIVERY RECEIPT');
    DBMS_OUTPUT.PUT_LINE('==============================');
    DBMS_OUTPUT.PUT_LINE('Food Total: Rs.' || v_food_total);
    DBMS_OUTPUT.PUT_LINE('Distance: ' || v_distance || ' km');
    DBMS_OUTPUT.PUT_LINE('Base Delivery: Rs.' || v_base);
    DBMS_OUTPUT.PUT_LINE('Rain Surcharge: Rs.' ||
        ROUND(v_rain_charge));
    DBMS_OUTPUT.PUT_LINE('Late Night: Rs.' ||
        ROUND(v_late_charge));
    DBMS_OUTPUT.PUT_LINE('Festival: Rs.' ||
        ROUND(v_festival_charge));
    DBMS_OUTPUT.PUT_LINE('Peak Hour: Rs.' ||
        ROUND(v_peak_charge));
    DBMS_OUTPUT.PUT_LINE('Discount: Rs.' ||
        ROUND(v_discount));
    DBMS_OUTPUT.PUT_LINE('Final Delivery: Rs.' ||
        v_final_delivery);
    DBMS_OUTPUT.PUT_LINE('Grand Total: Rs.' ||
        v_grand_total);
END;
/
