CLASS zcl_05_depment_fill DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_05_depment_fill IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  DELETE from z05depment where department_id = '00017'.
*  insert z05depment from table @( value #(
*  ( department_id = 'PROC' description = 'Procurement' )
*  ( department_id = 'LOGIS' description = 'Logistic' )
*
*   ) ).
   out->write( 'Table filled with deps.' ).



  ENDMETHOD.
ENDCLASS.
