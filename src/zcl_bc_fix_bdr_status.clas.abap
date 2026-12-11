CLASS zcl_bc_fix_bdr_status DEFINITION

  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS ZCL_BC_FIX_BDR_STATUS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lv_updated_records
      TYPE i.


* Correct old technical status values

    UPDATE zbc_billcons

      SET processing_status =
            'BDR_CREATE'

      WHERE processing_status =
              'BDR_CREATED'.


    lv_updated_records =

      sy-dbcnt.


    out->write(

      |Records changed from BDR_CREATED to BDR_CREATE: { lv_updated_records }|

    ).

  ENDMETHOD.
ENDCLASS.
