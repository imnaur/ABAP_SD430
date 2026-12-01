INTERFACE zif_lim_provider
  PUBLIC .

  TYPES ty_amount TYPE p LENGTH 8 DECIMALS 2.
  TYPES: BEGIN OF st_limit,
           level       TYPE i,
           upper_limit TYPE ty_amount,
           role        TYPE string,
         END OF st_limit.

  TYPES tt_limits TYPE SORTED TABLE OF st_limit WITH UNIQUE KEY level.

  METHODS get_limits
    RETURNING VALUE(r_result) TYPE tt_limits.

ENDINTERFACE.
