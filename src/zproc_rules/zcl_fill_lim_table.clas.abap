CLASS zcl_fill_lim_table DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_fill_lim_table IMPLEMENTATION.



  METHOD if_oo_adt_classrun~main.
    DELETE FROM zproc_limits.

    INSERT zproc_limits FROM TABLE @( VALUE #(
    ( request_level = 1 role = 'Abteilungsleiter' limit = '1000' cuky_field = 'EUR' )
    ( request_level = 2 role = 'Bereichsleiter' limit = '5000' cuky_field = 'EUR' )
    ( request_level = 3 role = 'Director' limit = '20000' cuky_field = 'EUR' )
    ( request_level = 4 role = 'Vorstand' limit = '50000' cuky_field = 'EUR' ) ) ).

    out->write( 'Table of limits filled.' ).

  ENDMETHOD.

ENDCLASS.
