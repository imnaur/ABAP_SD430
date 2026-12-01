CLASS zcl_approver_determination DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING i_limit_provider TYPE REF TO zif_lim_provider.

    METHODS determine_role
      IMPORTING amount        TYPE zif_lim_provider=>ty_amount
      RETURNING VALUE(r_role) TYPE string.

    INTERFACES  zif_lim_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA mv_limit_provider TYPE REF TO zif_lim_provider.
ENDCLASS.



CLASS zcl_approver_determination IMPLEMENTATION.


  METHOD zif_lim_provider~get_limits.

  ENDMETHOD.

  METHOD constructor.
    me->mv_limit_provider = i_limit_provider.

  ENDMETHOD.

  METHOD determine_role.
    LOOP AT mv_limit_provider->get_limits(  ) INTO DATA(limit).
      IF amount <= limit-upper_limit.
        r_role = limit-role.
        RETURN.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
