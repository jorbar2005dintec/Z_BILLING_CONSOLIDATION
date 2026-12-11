CLASS zcl_bc_cleanup_empty_bdr DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS ZCL_BC_CLEANUP_EMPTY_BDR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lv_updated_records TYPE i.

*--------------------------------------------------------------------*
* Remove the incorrect remark created when an empty BDR was processed
*--------------------------------------------------------------------*
    UPDATE zbc_billcons

      SET remarks = @space

      WHERE processing_status = 'READY'
        AND billing_document_request = @space
        AND consolidated_billing_doc = @space
        AND remarks = 'Deleted BDR  confirmed; record reopened'.

    lv_updated_records = sy-dbcnt.

    COMMIT WORK AND WAIT.

*--------------------------------------------------------------------*
* Display cleanup result
*--------------------------------------------------------------------*
    out->write(
      |Incorrect remarks removed: { lv_updated_records }|
    ).

  ENDMETHOD.
ENDCLASS.
