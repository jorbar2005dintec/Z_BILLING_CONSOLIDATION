CLASS zcl_bc_correct_status DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS ZCL_BC_CORRECT_STATUS IMPLEMENTATION.


 METHOD if_oo_adt_classrun~main.

* Temporary correction program.
* Delete this implementation before transport to PRD.

  TYPES ty_billing_document_range
    TYPE RANGE OF zbc_billcons-source_billing_document.

  DATA lr_billing_documents TYPE ty_billing_document_range.

*--------------------------------------------------------------------*
* Documents that must be marked CANCELLED
*--------------------------------------------------------------------*
  lr_billing_documents = VALUE #(
    (
      sign   = 'I'
      option = 'EQ'
      low    = '0090061369'
    )
    (
      sign   = 'I'
      option = 'EQ'
      low    = '0090061370'
    )
    (
      sign   = 'I'
      option = 'EQ'
      low    = '0090061379'
    )
    (
      sign   = 'I'
      option = 'EQ'
      low    = '0090061380'
    )
  ).

*--------------------------------------------------------------------*
* Read active monitor records
*--------------------------------------------------------------------*
  SELECT
    consolidation_uuid,
    source_billing_document,
    processing_status,
    billing_document_request,
    consolidated_billing_doc
    FROM zbc_billcons
    WHERE source_billing_document IN @lr_billing_documents
    INTO TABLE @DATA(lt_monitor_records).

  SORT lt_monitor_records BY source_billing_document.

*--------------------------------------------------------------------*
* Require all four records to prevent a partial correction
*--------------------------------------------------------------------*
  IF lines( lt_monitor_records ) <> 4.

    out->write(
      |Correction stopped. Expected 4 records but found | &&
      |{ lines( lt_monitor_records ) }.|
    ).

    LOOP AT lt_monitor_records INTO DATA(ls_found_record).

      out->write(
        |Found: { ls_found_record-source_billing_document }, | &&
        |status: { ls_found_record-processing_status }|
      ).

    ENDLOOP.

    RETURN.

  ENDIF.

*--------------------------------------------------------------------*
* Validate that none of the documents has reached BDR processing
*--------------------------------------------------------------------*
  LOOP AT lt_monitor_records INTO DATA(ls_validation_record).

    IF ls_validation_record-billing_document_request IS NOT INITIAL
       OR ls_validation_record-consolidated_billing_doc IS NOT INITIAL.

      out->write(
        |Correction stopped for | &&
        |{ ls_validation_record-source_billing_document }. | &&
        |The document already has a BDR or final invoice.|
      ).

      RETURN.

    ENDIF.

    IF ls_validation_record-processing_status <> 'READY'
       AND ls_validation_record-processing_status <> 'ERROR'
       AND ls_validation_record-processing_status <> 'CANCELLED'.

      out->write(
        |Correction stopped for | &&
        |{ ls_validation_record-source_billing_document }. | &&
        |Invalid current status: | &&
        |{ ls_validation_record-processing_status }.|
      ).

      RETURN.

    ENDIF.

  ENDLOOP.

*--------------------------------------------------------------------*
* Prepare MarkCancelled action requests
*--------------------------------------------------------------------*
  DATA lt_cancel_requests
    TYPE TABLE FOR ACTION IMPORT
      zr_bcbillcons~markcancelled.

  lt_cancel_requests = VALUE #(
    FOR ls_monitor_record IN lt_monitor_records
    (
      consolidationuuid =
        ls_monitor_record-consolidation_uuid

      %is_draft =
        if_abap_behv=>mk-off
    )
  ).

*--------------------------------------------------------------------*
* Execute cancellation for all four records in one RAP transaction
*--------------------------------------------------------------------*
  MODIFY ENTITIES OF zr_bcbillcons
    ENTITY zrbcbillcons
    EXECUTE markcancelled
    FROM lt_cancel_requests
    FAILED DATA(ls_action_failed)
    REPORTED DATA(ls_action_reported).

  IF ls_action_failed IS NOT INITIAL.

    ROLLBACK ENTITIES.

    out->write(
      |MarkCancelled action failed. No changes were committed.|
    ).

    LOOP AT ls_action_reported-zrbcbillcons
      ASSIGNING FIELD-SYMBOL(<ls_reported>).

      IF <ls_reported>-%msg IS BOUND.

        out->write(
          <ls_reported>-%msg->if_message~get_text( )
        ).

      ENDIF.

    ENDLOOP.

    RETURN.

  ENDIF.

*--------------------------------------------------------------------*
* Commit the four status changes
*--------------------------------------------------------------------*
  COMMIT ENTITIES
    RESPONSE OF zr_bcbillcons
    FAILED DATA(ls_commit_failed)
    REPORTED DATA(ls_commit_reported).

  IF ls_commit_failed IS NOT INITIAL.

    ROLLBACK ENTITIES.

    out->write(
      |Commit failed. The cancellation statuses were not saved.|
    ).

    LOOP AT ls_commit_reported-zrbcbillcons
      ASSIGNING FIELD-SYMBOL(<ls_commit_reported>).

      IF <ls_commit_reported>-%msg IS BOUND.

        out->write(
          <ls_commit_reported>-%msg->if_message~get_text( )
        ).

      ENDIF.

    ENDLOOP.

    RETURN.

  ENDIF.

*--------------------------------------------------------------------*
* Display final status
*--------------------------------------------------------------------*
  SELECT
    source_billing_document,
    processing_status,
    remarks
    FROM zbc_billcons
    WHERE source_billing_document IN @lr_billing_documents
    ORDER BY source_billing_document
    INTO TABLE @DATA(lt_results).

  out->write(
    |Temporary cancellation correction completed successfully.|
  ).

  LOOP AT lt_results INTO DATA(ls_result).

    out->write(
      |Document { ls_result-source_billing_document }: | &&
      |{ ls_result-processing_status } - | &&
      |{ ls_result-remarks }|
    ).

  ENDLOOP.

ENDMETHOD.
ENDCLASS.
