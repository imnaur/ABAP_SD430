CLASS zcl_05_fill_tables DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_05_fill_tables IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


**********************************************************************

*    DATA lt_customers TYPE REF TO z05customers.
*    DATA lt_orders TYPE REF TO z05cust_orders.
*
*    CLEAR lt_customers.
*    CLEAR lt_orders.
*
*    INSERT z05customers FROM TABLE @(  VALUE #(
*    ( customerid = '00017' first_name = 'Alice' last_name = 'Mayer' city = 'Munich' street = 'Maximilianstrasse 13' postcode = '85859' )
*    ( customerid = '00018' first_name = 'Nick' last_name = 'Lee' city = 'New-York' street = 'Patrick Benn Avenue 88' postcode = '774552' )
*    ( customerid = '00019' first_name = 'Tod' last_name = 'Baymann' city = 'Tokio' street = 'Syan Vu 8457-12' postcode = '644527' )
*    ( customerid = '00020' first_name = 'Alex' last_name = 'Schweizer' city = 'Peking' street = 'Vao Key Street 254' postcode = '171735' )
*    ( customerid = '00021' first_name = 'Jenny' last_name = 'Monè' city = 'Berlin' street = 'Hauptstrasse 33' postcode = '47599' )
*
*    ) ).
*    out->write( 'Table with customers filled succesfully.' ).
*
*    INSERT z05cust_orders FROM TABLE @(  VALUE #(
*  ( orderid = '00050' customerid = '00017' amount = 56480 currency = 'EUR' )
*  ( orderid = '00051' customerid = '00018' amount = 88570 currency = 'USD' )
*  ( orderid = '00052' customerid = '00019' amount = 34845 currency = 'USD' )
*  ( orderid = '00053' customerid = '00020' amount = 68583 currency = 'USD' )
*  ( orderid = '00054' customerid = '00021' amount = 45930 currency = 'EUR' )
*  ( orderid = '00055' customerid = '00017' amount = 4849 currency = 'USD' )
*  ( orderid = '00056' customerid = '00017' amount = 5944 currency = 'USD' )
*  ( orderid = '00057' customerid = '00021' amount = 359590 currency = 'USD' )
*
*  ) ).
*
*    out->write( 'Table with orders filled succesfully.' ).
*
*    UPDATE z05customers SET zzphone_z05 = '+49 3355 12345',
*                            zzmail_z05 = 'test21@mail.com'
*                 WHERE customerid = '00021'.
*    out->write( 'Table updated successfully.' ).

* or Loop for all table reports
*tabix like different number for phone number

    SELECT *
    FROM z05customers INTO TABLE @DATA(lt_cust).

    LOOP AT lt_cust ASSIGNING FIELD-SYMBOL(<c>).
      <c>-zzphone_z05 = |+49 3355 100{ sy-tabix }|.
      <c>-zzmail_z05 = |{ to_lower( <c>-first_name ) }.{ to_lower( <c>-last_name ) }@mail.com|.
    ENDLOOP.
    MODIFY z05customers FROM TABLE  @lt_cust.
    out->write( 'Table updated successfully!' ).
    out->write( |Updated: { lines( lt_cust ) }| ).
  ENDMETHOD.
ENDCLASS.
