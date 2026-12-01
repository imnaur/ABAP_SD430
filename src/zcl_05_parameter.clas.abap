CLASS zcl_05_parameter DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_05_parameter IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    DATA(lv_date) = cl_abap_context_info=>get_system_date(  ).

    SELECT
      FROM Z05_C_EmployeeQueryP( p_target_curr = 'EUR' )
*           p_date = @lv_date )
*           p_date = @sy-datum ---> can be shorter than class
    FIELDS employeeid,
           firstname,
           lastname,
           departmentid,

           departmentdescription,
           assistantname,
           \_department\_head-lastname AS headname,
           MonthlySalaryConverted,
           CurrencyCode,
           CompanyAffiliation

    INTO TABLE @DATA(result).

    out->write( result ).

  ENDMETHOD.
ENDCLASS.
