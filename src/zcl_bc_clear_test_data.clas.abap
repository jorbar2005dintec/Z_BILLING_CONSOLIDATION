CLASS zcl_bc_clear_test_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.
METHODS tmp_fix_bdr_90061003
  IMPORTING
    io_out TYPE REF TO if_oo_adt_classrun_out.

ENDCLASS.



CLASS ZCL_BC_CLEAR_TEST_DATA IMPLEMENTATION.


METHOD tmp_fix_bdr_90061003.

  CONSTANTS:
    lc_source_document TYPE zbc_billcons-source_billing_document
      VALUE '0090061003',

    lc_bdr TYPE zbc_billcons-billing_document_request
      VALUE '1000000058',

    lc_status_ready TYPE zbc_billcons-processing_status
      VALUE 'READY',

    lc_status_bdr_created TYPE zbc_billcons-processing_status
      VALUE 'BDR_CREATE'.

*--------------------------------------------------------------------*
* 1. Read and validate the record
*--------------------------------------------------------------------*
  SELECT SINGLE
         source_billing_document,
         source_billing_date,
         billing_document_request,
         consolidated_billing_doc,
         processing_status,
         company_code,
         sucursal
    FROM zbc_billcons
    WHERE source_billing_document = @lc_source_document
      AND company_code            = 'PLFN'
      AND sucursal                = 'N006'
    INTO @DATA(ls_record).

  IF sy-subrc <> 0.

    io_out->write(
      |Source billing document { lc_source_document } was not found|
    ).

    RETURN.

  ENDIF.

  io_out->write(
    |Current values: Source={ ls_record-source_billing_document }, | &&
    |BDR={ ls_record-billing_document_request }, | &&
    |Status={ ls_record-processing_status }|
  ).

*--------------------------------------------------------------------*
* 2. Prevent accidental execution against an unexpected record
*--------------------------------------------------------------------*
  IF ls_record-consolidated_billing_doc IS NOT INITIAL.

    io_out->write(
      |Update cancelled: final billing document | &&
      |{ ls_record-consolidated_billing_doc } already exists|
    ).

    RETURN.

  ENDIF.

  IF ls_record-billing_document_request IS NOT INITIAL
     AND ls_record-billing_document_request <> lc_bdr.

    io_out->write(
      |Update cancelled: record already belongs to BDR | &&
      |{ ls_record-billing_document_request }|
    ).

    RETURN.

  ENDIF.

  IF ls_record-processing_status <> lc_status_ready.

    io_out->write(
      |Update cancelled: expected status READY, current status is | &&
      |{ ls_record-processing_status }|
    ).

    RETURN.

  ENDIF.

*--------------------------------------------------------------------*
* 3. Apply the temporary correction
*--------------------------------------------------------------------*
  UPDATE zbc_billcons
    SET billing_document_request = @lc_bdr,
        processing_status        = @lc_status_bdr_created,
        remarks                  = ''
    WHERE source_billing_document  = @lc_source_document
      AND company_code             = 'PLFN'
      AND sucursal                 = 'N006'
      AND processing_status        = @lc_status_ready
      AND billing_document_request = ''
      AND consolidated_billing_doc = ''.

  IF sy-dbcnt <> 1.

    DATA(lv_updated_records) = sy-dbcnt.

    ROLLBACK WORK.

    io_out->write(
      |Update cancelled: expected 1 updated record, actual records: | &&
      |{ lv_updated_records }|
    ).

    RETURN.

  ENDIF.

  COMMIT WORK.

*--------------------------------------------------------------------*
* 4. Verify the result
*--------------------------------------------------------------------*
  SELECT SINGLE
         billing_document_request,
         processing_status
    FROM zbc_billcons
    WHERE source_billing_document = @lc_source_document
      AND company_code            = 'PLFN'
      AND sucursal                = 'N006'
    INTO @DATA(ls_result).

  io_out->write(
    |Correction completed: Source={ lc_source_document }, | &&
    |BDR={ ls_result-billing_document_request }, | &&
    |Status={ ls_result-processing_status }|
  ).

ENDMETHOD.


 METHOD if_oo_adt_classrun~main.

  DATA(lo_final_job) =
    NEW zcl_bc_final_invoice_job( ).

* Source/BDR billing date: September 22, 2026
  lo_final_job->bdrdate = VALUE #(
    (
      sign   = 'I'
      option = 'EQ'
      low    = '20260922'
    )
  ).

* Billing Document Request
  lo_final_job->bdr = VALUE #(
    (
      sign   = 'I'
      option = 'EQ'
      low    = '1000000058'
    )
  ).

* Sucursal
  lo_final_job->sucursal = VALUE #(
    (
      sign   = 'I'
      option = 'EQ'
      low    = 'N006'
    )
  ).

* Periodicity: Daily
  lo_final_job->period = '01'.

* Keep this higher during debugging because the current SELECT_GROUPS
* applies MAXREC before filtering BDR and Sucursal.
  lo_final_job->maxrec = 1000.

  out->write(
    |Starting final invoice test: | &&
    |Date=20260922, BDR=1000000057, Sucursal=N006|
  ).

  TRY.

* Set breakpoint here and press F5
      lo_final_job->if_apj_rt_run~execute( ).

      out->write(
        |Final invoice test completed|
      ).

    CATCH cx_root INTO DATA(lx_error).

      out->write(
        |Error: { lx_error->get_text( ) }|
      ).

      DATA(lv_long_text) = lx_error->get_longtext( ).

      IF lv_long_text IS NOT INITIAL.
        out->write(
          |Details: { lv_long_text }|
        ).
      ENDIF.

  ENDTRY.

ENDMETHOD.
ENDCLASS.
