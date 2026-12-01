CLASS zcl_05_intro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_05_intro IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  data var TYPE  string.
    DATA var TYPE  /lrn/s4d430_ind.

    SELECT
    FROM /lrn/s4d430_ind
    FIELDS *
    INTO @DATA(lt_var).
    ENDSELECT.

    out->write( lt_var ).


  ENDMETHOD.
ENDCLASS.
