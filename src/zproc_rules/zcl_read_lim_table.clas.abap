CLASS zcl_read_lim_table DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES zif_lim_provider.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_read_lim_table IMPLEMENTATION.
  METHOD zif_lim_provider~get_limits.

    SELECT *
    FROM zproc_limits
    ORDER BY request_level
    INTO CORRESPONDING FIELDS OF TABLE @r_result.

  ENDMETHOD.

ENDCLASS.
