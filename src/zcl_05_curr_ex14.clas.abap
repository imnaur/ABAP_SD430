CLASS zcl_05_curr_ex14 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    TYPES ty_curr TYPE p LENGTH 15 DECIMALS 2.
    CLASS-METHODS get_act_curr
      IMPORTING i_value         TYPE ty_curr
                i_curr          TYPE /dmo/currency_code DEFAULT 'USD'
      RETURNING VALUE(r_result) TYPE ty_curr.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_05_curr_ex14 IMPLEMENTATION.


  METHOD get_act_curr.
    SELECT SINGLE curr_value
    FROM z05currency_ex14
    WHERE curr_id = @i_curr
    INTO @DATA(lv_rate).

    IF sy-subrc = 0.
      r_result = i_value * lv_rate.

    ENDIF.

  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
    DELETE FROM z05currency_ex14.

    INSERT z05currency_ex14 FROM TABLE @( VALUE #(
      ( curr_id = 'EUR' curr_value = '1.08' )
      ( curr_id = 'USD' curr_value = '1.00' )
      ( curr_id = 'GBP' curr_value = '1.26' )
       ) ).

    out->write( |Successfully added: { sy-dbcnt }| ).

    SELECT FROM z05currency_ex14
      FIELDS curr_id, curr_value
      INTO TABLE @DATA(lt_rates).
    out->write( lt_rates ).

*    out->write( |1000 EUR = { get_act_curr( i_value = 1000 ) } USD| ).

  ENDMETHOD.

ENDCLASS.
