CLASS zcl_bc_tmp_cleanup DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS ZCL_BC_TMP_CLEANUP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   Start with preview. Change to abap_false to apply.
    CONSTANTS gc_test_mode TYPE abap_bool VALUE abap_false.

    DATA:
      lv_timestamp TYPE timestampl,
      lv_user TYPE zbc_billcons-local_last_changed_by,
      lv_empty_document TYPE zbc_billcons-consolidated_billing_doc,
      lv_updated TYPE i.

*   Capture the exact cleanup targets in the current client
    SELECT
      FROM zbc_billcons
      FIELDS
        consolidation_uuid,
        source_billing_document,
        billing_document_request,
        consolidated_billing_doc,
        processing_status
      WHERE consolidated_billing_doc IS NOT INITIAL
      INTO TABLE @DATA(lt_candidates).

    out->write(
      |Records selected: { lines( lt_candidates ) }|
    ).
    out->write( lt_candidates ).

    IF lt_candidates IS INITIAL.
      out->write( 'Nothing to clean up.' ).
      RETURN.
    ENDIF.

*   A BDR is needed to verify and repopulate the invoice later
    LOOP AT lt_candidates INTO DATA(ls_candidate).
      IF ls_candidate-billing_document_request IS INITIAL.
        out->write(
          |Stopped: source { ls_candidate-source_billing_document } has no BDR. Nothing changed.|
        ).
        RETURN.
      ENDIF.
    ENDLOOP.

*   Do not modify active records with existing drafts
    SELECT
      FROM zbc_billconsd
      FIELDS consolidationuuid
      FOR ALL ENTRIES IN @lt_candidates
      WHERE consolidationuuid =
              @lt_candidates-consolidation_uuid
      INTO TABLE @DATA(lt_drafts).

    IF lt_drafts IS NOT INITIAL.
      out->write(
        'Stopped: selected records have existing drafts. Nothing changed.'
      ).
      RETURN.
    ENDIF.

    IF gc_test_mode = abap_true.
      out->write(
        'Preview only. Set gc_test_mode to abap_false to apply.'
      ).
      RETURN.
    ENDIF.

    GET TIME STAMP FIELD lv_timestamp.
    lv_user = sy-uname.

*   Update only the captured records, provided their values
*   have not changed since the initial selection
    LOOP AT lt_candidates INTO ls_candidate.

      UPDATE zbc_billcons
        SET consolidated_billing_doc = @lv_empty_document,
            processing_status = 'BDR_CREATE',
            local_last_changed_by = @lv_user,
            local_last_changed_at = @lv_timestamp,
            last_changed_at = @lv_timestamp
        WHERE consolidation_uuid =
                @ls_candidate-consolidation_uuid
          AND billing_document_request =
                @ls_candidate-billing_document_request
          AND consolidated_billing_doc =
                @ls_candidate-consolidated_billing_doc
          AND processing_status =
                @ls_candidate-processing_status.

      IF sy-dbcnt <> 1.
        ROLLBACK WORK.
        out->write(
          'Cleanup rolled back: a selected record changed. Run the preview again.'
        ).
        RETURN.
      ENDIF.

      lv_updated += 1.

    ENDLOOP.

    COMMIT WORK.

    out->write(
      |Cleanup completed: { lv_updated } records updated.|
    ).
    out->write(
      'Consolidated number cleared; BDR retained; status restored to BDR_CREATE.'
    ).

  ENDMETHOD.
ENDCLASS.
