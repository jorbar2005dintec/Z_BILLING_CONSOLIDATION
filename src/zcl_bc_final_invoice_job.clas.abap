CLASS zcl_bc_final_invoice_job DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_apj_rt_run.
    INTERFACES if_apj_dt_defaults.
    INTERFACES if_apj_dt_exec_object.
    INTERFACES if_apj_rt_exec_object.
    INTERFACES if_oo_adt_classrun.

    DATA bdrdate  TYPE RANGE OF datum.
    DATA bdr      TYPE RANGE OF zbc_billcons-billing_document_request.
    DATA sucursal TYPE RANGE OF zbc_billcons-sucursal.
    DATA period   TYPE c LENGTH 3.
    DATA maxrec   TYPE i.

  PRIVATE SECTION.

    CONSTANTS:
      gc_parameter_billing_date TYPE c LENGTH 8 VALUE 'BDRDATE',
      gc_parameter_bdr          TYPE c LENGTH 8 VALUE 'BDR',
      gc_parameter_sucursal     TYPE c LENGTH 8 VALUE 'SUCURSAL',
      gc_parameter_period       TYPE c LENGTH 8 VALUE 'PERIOD',
      gc_parameter_maxrec       TYPE c LENGTH 8 VALUE 'MAXREC',

      gc_default_maxrec         TYPE i VALUE 100,
      gc_max_allowed_records    TYPE i VALUE 1000,
      gc_billing_type           TYPE string VALUE 'CBD1',
      gc_reference_category     TYPE string VALUE 'EBDR',

* Replace these three values with the IDs created for the outbound
* Billing Document API communication arrangement.
      gc_comm_scenario          TYPE string VALUE 'ZCS_BILLDOC_OUT',
      gc_comm_system            TYPE string VALUE 'CS_EDOCUMENTS',
      gc_outbound_service       TYPE string VALUE 'Z_OUT_SRV_BILLDOC_REST',

      gc_service_root           TYPE string VALUE
        '/sap/opu/odata4/sap/api_billingdocument/srvd_a2x/sap/billingdocument/0001/',
      gc_create_action          TYPE string VALUE
        '/sap/opu/odata4/sap/api_billingdocument/srvd_a2x/sap/billingdocument/0001/BillingDocument/SAP__self.CreateFromSDDocument'.

    TYPES:
      ty_date_range     TYPE RANGE OF d,
      ty_bdr_range      TYPE RANGE OF zbc_billcons-billing_document_request,
      ty_sucursal_range TYPE RANGE OF zbc_billcons-sucursal,

      BEGIN OF ty_group,
        billing_document_request TYPE zbc_billcons-billing_document_request,
        billing_date             TYPE zbc_billcons-source_billing_date,
        sucursal                 TYPE zbc_billcons-sucursal,
      END OF ty_group,
      tt_groups TYPE STANDARD TABLE OF ty_group WITH EMPTY KEY,

      BEGIN OF ty_result,
        bdr                 TYPE zbc_billcons-billing_document_request,
        billing_document    TYPE zbc_billcons-consolidated_billing_doc,
        accounting_document TYPE string,
        accounting_status   TYPE string,
        success             TYPE abap_bool,
        message             TYPE string,
      END OF ty_result,
      tt_results TYPE STANDARD TABLE OF ty_result WITH EMPTY KEY.

    METHODS read_parameters
      IMPORTING it_parameters   TYPE if_apj_rt_exec_object=>tt_templ_val
      EXPORTING et_billing_date TYPE ty_date_range
                et_bdr          TYPE ty_bdr_range
                et_sucursal     TYPE ty_sucursal_range
                ev_periodicity  TYPE char03
                ev_maxrec       TYPE i.

    METHODS update_progress
      IMPORTING
        iv_bdr              TYPE zbc_billcons-billing_document_request
        iv_status           TYPE string
        iv_billing_document TYPE zbc_billcons-consolidated_billing_doc OPTIONAL
        iv_message          TYPE string OPTIONAL.

    METHODS select_groups
      IMPORTING it_billing_date  TYPE ty_date_range
                it_bdr           TYPE ty_bdr_range
                it_sucursal      TYPE ty_sucursal_range
                iv_maxrec        TYPE i
      RETURNING VALUE(rt_groups) TYPE tt_groups.

    METHODS process_groups
      IMPORTING it_groups             TYPE tt_groups
                iv_periodicity        TYPE char03
                iv_final_billing_date TYPE d
      RETURNING VALUE(rt_results)     TYPE tt_results.

    METHODS process_one_group
      IMPORTING is_group              TYPE ty_group
                io_http_client        TYPE REF TO if_web_http_client
                iv_csrf_token         TYPE string
                iv_periodicity        TYPE char03
                iv_final_billing_date TYPE d
      RETURNING VALUE(rs_result)      TYPE ty_result.

    METHODS find_existing_invoice
      IMPORTING iv_bdr                     TYPE zbc_billcons-billing_document_request
      RETURNING VALUE(rv_billing_document)
                  TYPE zbc_billcons-consolidated_billing_doc.

    METHODS create_invoice
      IMPORTING is_group              TYPE ty_group
                iv_final_billing_date TYPE d
                io_http_client        TYPE REF TO if_web_http_client
                iv_csrf_token         TYPE string
      EXPORTING ev_billing_document   TYPE zbc_billcons-consolidated_billing_doc
                ev_message            TYPE string.

    METHODS read_invoice
      IMPORTING iv_billing_document      TYPE zbc_billcons-consolidated_billing_doc
                io_http_client           TYPE REF TO if_web_http_client
      EXPORTING ev_etag                  TYPE string
                ev_accounting_document   TYPE string
                ev_accounting_status     TYPE string
                ev_transfer_status       TYPE string
                ev_message               TYPE string
                ev_global_fields_updated TYPE abap_bool.


    METHODS update_global_fields
      IMPORTING iv_billing_document TYPE zbc_billcons-consolidated_billing_doc
                iv_billing_date     TYPE d
                iv_periodicity      TYPE char03
                iv_etag             TYPE string
                io_http_client      TYPE REF TO if_web_http_client
                iv_csrf_token       TYPE string
      RETURNING VALUE(rv_message)   TYPE string.

    METHODS post_to_accounting
      IMPORTING iv_billing_document TYPE zbc_billcons-consolidated_billing_doc
                iv_etag             TYPE string
                io_http_client      TYPE REF TO if_web_http_client
                iv_csrf_token       TYPE string
      RETURNING VALUE(rv_message)   TYPE string.

    METHODS fetch_csrf_token
      IMPORTING io_http_client       TYPE REF TO if_web_http_client
      RETURNING VALUE(rv_csrf_token) TYPE string
      RAISING   cx_web_http_client_error.

    METHODS extract_json_string
      IMPORTING iv_json         TYPE string
                iv_property     TYPE string
      RETURNING VALUE(rv_value) TYPE string.

    METHODS update_success
      IMPORTING iv_bdr                 TYPE zbc_billcons-billing_document_request
                iv_billing_document    TYPE zbc_billcons-consolidated_billing_doc
                iv_accounting_document TYPE string.

    METHODS update_error
      IMPORTING iv_bdr     TYPE zbc_billcons-billing_document_request
                iv_message TYPE string.

ENDCLASS.



CLASS ZCL_BC_FINAL_INVOICE_JOB IMPLEMENTATION.


  METHOD update_progress.

  GET TIME STAMP FIELD DATA(lv_timestamp).

  UPDATE zbc_billcons
    SET processing_status        = @iv_status,
        consolidated_billing_doc = @iv_billing_document,
        remarks                  = @iv_message,
        local_last_changed_at    = @lv_timestamp,
        last_changed_at          = @lv_timestamp
    WHERE billing_document_request = @iv_bdr.

ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.
    DATA(lv_today) = cl_abap_context_info=>get_system_date( ).

    et_parameter_def = VALUE #(
      ( selname = gc_parameter_billing_date
        kind = if_apj_dt_exec_object=>select_option
        datatype = 'D' length = 8
        param_text = 'BDR Billing Date'
        changeable_ind = abap_true mandatory_ind = abap_true )
      ( selname = gc_parameter_bdr
        kind = if_apj_dt_exec_object=>select_option
        datatype = 'C' length = 10
        param_text = 'Billing Document Request'
        changeable_ind = abap_true mandatory_ind = abap_false )
      ( selname = gc_parameter_sucursal
        kind = if_apj_dt_exec_object=>select_option
        datatype = 'C' length = 10
        param_text = 'Sucursal'
        changeable_ind = abap_true mandatory_ind = abap_false )
      ( selname = gc_parameter_period
        kind = if_apj_dt_exec_object=>parameter
        datatype = 'C' length = 3
        param_text = 'Periodicity (Periodo)'
        changeable_ind = abap_true mandatory_ind = abap_true )
      ( selname = gc_parameter_maxrec
        kind = if_apj_dt_exec_object=>parameter
        datatype = 'N' length = 5
        param_text = 'Maximum BDRs'
        changeable_ind = abap_true mandatory_ind = abap_true ) ).

    et_parameter_val = VALUE #(
      ( selname = gc_parameter_billing_date
        kind = if_apj_dt_exec_object=>select_option
        sign = 'I' option = 'EQ' low = lv_today )
      ( selname = gc_parameter_period
        kind = if_apj_dt_exec_object=>parameter
        sign = 'I' option = 'EQ' low = '01' )
      ( selname = gc_parameter_maxrec
        kind = if_apj_dt_exec_object=>parameter
        sign = 'I' option = 'EQ' low = gc_default_maxrec ) ).
  ENDMETHOD.


  METHOD if_apj_rt_run~execute.

    DATA:
      lt_groups             TYPE tt_groups,
      lt_results            TYPE tt_results,
      lv_maxrec             TYPE i,
      lv_final_billing_date TYPE d.

*--------------------------------------------------------------------*
* 1. Validate mandatory parameters
*--------------------------------------------------------------------*
    IF bdrdate IS INITIAL.
      RETURN.
    ENDIF.

    IF period IS INITIAL.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* 2. Validate and limit the maximum number of BDRs
*--------------------------------------------------------------------*
    lv_maxrec = maxrec.

    IF lv_maxrec <= 0.
      lv_maxrec = gc_default_maxrec.
    ELSEIF lv_maxrec > gc_max_allowed_records.
      lv_maxrec = gc_max_allowed_records.
    ENDIF.

*--------------------------------------------------------------------*
* 3. Select eligible BDR groups
*
* BDRDATE controls which BDR records are selected.
* BDR and SUCURSAL are optional filters.
*--------------------------------------------------------------------*
    lt_groups = select_groups(
      it_billing_date = bdrdate
      it_bdr          = bdr
      it_sucursal     = sucursal
      iv_maxrec       = lv_maxrec
    ).

    IF lt_groups IS INITIAL.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* 4. Determine the final customer-invoice billing date
*
* The final invoice billing date is the job execution date.
* It is independent of the BDR selection date.
*--------------------------------------------------------------------*
    lv_final_billing_date =
      cl_abap_context_info=>get_system_date( ).

*--------------------------------------------------------------------*
* 5. Process the selected BDRs
*
* PROCESS_GROUPS performs:
* - Existing final-invoice check
* - CreateFromSDDocument
* - Update global-invoice custom fields
* - Refresh ETag
* - PostToAccounting
* - Verify accounting status
* - Update ZBC_BILLCONS
*--------------------------------------------------------------------*
    lt_results = process_groups(
      it_groups              = lt_groups
      iv_periodicity         = period
      iv_final_billing_date  = lv_final_billing_date
    ).

*--------------------------------------------------------------------*
* 6. Results are persisted by PROCESS_GROUPS
*
* LT_RESULTS remains available here if application-log handling
* is added later.
*--------------------------------------------------------------------*

  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.
    DATA: lt_billing_date TYPE ty_date_range,
          lt_bdr          TYPE ty_bdr_range,
          lt_sucursal     TYPE ty_sucursal_range,
          lv_periodicity  TYPE c LENGTH 3,
          lv_maxrec       TYPE i.

    read_parameters(
      EXPORTING it_parameters = it_parameters
      IMPORTING et_billing_date = lt_billing_date
                et_bdr = lt_bdr
                et_sucursal = lt_sucursal
                ev_periodicity = lv_periodicity
                ev_maxrec = lv_maxrec ).

    IF lt_billing_date IS INITIAL
       OR lv_periodicity IS INITIAL.
      RETURN.
    ENDIF.

    DATA(lt_groups) = select_groups(
      it_billing_date = lt_billing_date
      it_bdr = lt_bdr
      it_sucursal = lt_sucursal
      iv_maxrec = lv_maxrec ).

    IF lt_groups IS INITIAL.
      RETURN.
    ENDIF.

* The final invoice date is controlled by the job execution date, not by the
* BDR selection interval entered by the user.
    DATA(lv_final_billing_date) =
      cl_abap_context_info=>get_system_date( ).

    DATA(lt_results) = process_groups(
      it_groups = lt_groups
      iv_periodicity = lv_periodicity
      iv_final_billing_date = lv_final_billing_date ).
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
* Interactive ADT test. Change the date/BDR before execution.
    DATA(lt_parameters) = VALUE if_apj_rt_exec_object=>tt_templ_val(
      ( selname = gc_parameter_billing_date
        kind = if_apj_dt_exec_object=>select_option
        sign = 'I' option = 'EQ' low = '20260922' )
      ( selname = gc_parameter_bdr
        kind = if_apj_dt_exec_object=>select_option
        sign = 'I' option = 'EQ' low = '1000000056' )
      ( selname = gc_parameter_period
        kind = if_apj_dt_exec_object=>parameter
        sign = 'I' option = 'EQ' low = '01' )
      ( selname = gc_parameter_maxrec
        kind = if_apj_dt_exec_object=>parameter
        sign = 'I' option = 'EQ' low = '1' ) ).

    out->write( 'Starting final billing-document job' ).
    TRY.
        if_apj_rt_exec_object~execute( lt_parameters ).
        out->write( 'Execution completed; check ZBC_BILLCONS and the job log' ).
      CATCH cx_root INTO DATA(lx_error).
        out->write( lx_error->get_text( ) ).
    ENDTRY.
  ENDMETHOD.


  METHOD read_parameters.
    CLEAR: et_billing_date, et_bdr, et_sucursal,
           ev_periodicity.
    ev_maxrec = gc_default_maxrec.
    DATA: lv_sign   TYPE c LENGTH 1,
          lv_option TYPE c LENGTH 2.

    LOOP AT it_parameters INTO DATA(ls_parameter).
      lv_sign = COND #(
        WHEN ls_parameter-sign IS INITIAL THEN 'I'
        ELSE ls_parameter-sign ).
      lv_option = COND #(
        WHEN ls_parameter-option IS INITIAL THEN 'EQ'
        ELSE ls_parameter-option ).

      CASE ls_parameter-selname.
        WHEN gc_parameter_billing_date.
          IF ls_parameter-low IS NOT INITIAL.
            APPEND VALUE #( sign = lv_sign option = lv_option
                            low = ls_parameter-low high = ls_parameter-high )
              TO et_billing_date.
          ENDIF.
        WHEN gc_parameter_bdr.
          IF ls_parameter-low IS NOT INITIAL.
            APPEND VALUE #( sign = lv_sign option = lv_option
                            low = ls_parameter-low high = ls_parameter-high )
              TO et_bdr.
          ENDIF.
        WHEN gc_parameter_sucursal.
          IF ls_parameter-low IS NOT INITIAL.
            APPEND VALUE #( sign = lv_sign option = lv_option
                            low = ls_parameter-low high = ls_parameter-high )
              TO et_sucursal.
          ENDIF.
        WHEN gc_parameter_period.
          ev_periodicity = ls_parameter-low.
        WHEN gc_parameter_maxrec.
          TRY.
              ev_maxrec = CONV i( ls_parameter-low ).
            CATCH cx_sy_conversion_no_number cx_sy_conversion_overflow.
              ev_maxrec = gc_default_maxrec.
          ENDTRY.
      ENDCASE.
    ENDLOOP.

    IF ev_maxrec <= 0.
      ev_maxrec = gc_default_maxrec.
    ELSEIF ev_maxrec > gc_max_allowed_records.
      ev_maxrec = gc_max_allowed_records.
    ENDIF.
  ENDMETHOD.


  METHOD select_groups.
* ERROR is included deliberately: retry is idempotent because an already-created
* final invoice is found through ReferenceSDDocument before another is created.
    SELECT DISTINCT
           billing_document_request,
           source_billing_date AS billing_date,
           sucursal
      FROM zbc_billcons
      WHERE source_billing_date IN @it_billing_date
        AND billing_document_request <> @space
        AND consolidated_billing_doc = @space
        AND ( processing_status = 'BDR_CREATE'
           OR processing_status = 'ERROR'
           OR processing_status = 'HEADER_UPDAT'
           OR processing_status = 'FINAL_BILL' )
      ORDER BY billing_document_request
      INTO TABLE @rt_groups
      UP TO @iv_maxrec ROWS.

    IF it_bdr IS NOT INITIAL.
      DELETE rt_groups WHERE billing_document_request NOT IN it_bdr.
    ENDIF.
    IF it_sucursal IS NOT INITIAL.
      DELETE rt_groups WHERE sucursal NOT IN it_sucursal.
    ENDIF.
  ENDMETHOD.


  METHOD process_groups.

    DATA:
      lo_http_client TYPE REF TO if_web_http_client,
      lv_csrf_token  TYPE string.

*--------------------------------------------------------------*
* 1. Create destination, HTTP client and fetch CSRF token
*--------------------------------------------------------------*
    TRY.

        DATA(lo_destination) =
          cl_http_destination_provider=>create_by_comm_arrangement(
            comm_scenario  = CONV #( gc_comm_scenario )
            comm_system_id = CONV #( gc_comm_system )
            service_id     = CONV #( gc_outbound_service )
          ).

        IF lo_destination IS NOT BOUND.

          LOOP AT it_groups INTO DATA(ls_destination_group).

            update_error(
              iv_bdr     = ls_destination_group-billing_document_request
              iv_message = 'HTTP_DESTINATION_NOT_CREATED'
            ).

            APPEND VALUE #(
              bdr     = ls_destination_group-billing_document_request
              success = abap_false
              message = 'HTTP_DESTINATION_NOT_CREATED'
            ) TO rt_results.

          ENDLOOP.

          RETURN.

        ENDIF.

        lo_http_client =
          cl_web_http_client_manager=>create_by_http_destination(
            i_destination = lo_destination
          ).

*     Important:
*     fetch_csrf_token must execute GET /BillingDocument?$top=1

        lv_csrf_token =
          fetch_csrf_token(
            io_http_client = lo_http_client
          ).

      CATCH cx_http_dest_provider_error
            cx_web_http_client_error
            INTO DATA(lx_setup).

        DATA(lv_setup_message) = lx_setup->get_text( ).

        LOOP AT it_groups INTO DATA(ls_setup_group).

          update_error(
            iv_bdr     = ls_setup_group-billing_document_request
            iv_message = lv_setup_message
          ).

          APPEND VALUE #(
            bdr     = ls_setup_group-billing_document_request
            success = abap_false
            message = lv_setup_message
          ) TO rt_results.

        ENDLOOP.

        IF lo_http_client IS BOUND.

          TRY.
              lo_http_client->close( ).
            CATCH cx_web_http_client_error.

                "##NO_HANDLER
                return.

          ENDTRY.

        ENDIF.

        RETURN.

    ENDTRY.

*--------------------------------------------------------------*
* 2. Validate CSRF token
*--------------------------------------------------------------*
    IF lv_csrf_token IS INITIAL.

      LOOP AT it_groups INTO DATA(ls_token_group).

        update_error(
          iv_bdr     = ls_token_group-billing_document_request
          iv_message = 'NO_CSRF_TOKEN_RETURNED'
        ).

        APPEND VALUE #(
          bdr     = ls_token_group-billing_document_request
          success = abap_false
          message = 'NO_CSRF_TOKEN_RETURNED'
        ) TO rt_results.

      ENDLOOP.

      IF lo_http_client IS BOUND.

        TRY.
            lo_http_client->close( ).
          CATCH cx_web_http_client_error.

             "##NO_HANDLER
       return.

        ENDTRY.

      ENDIF.

      RETURN.

    ENDIF.

*--------------------------------------------------------------*
* 3. Process each BDR group
*
*    process_one_group must use:
*    POST /BillingDocument/SAP__self.CreateFromSDDocument
*
*    It must not recreate or close the HTTP client.
*--------------------------------------------------------------*
    LOOP AT it_groups INTO DATA(ls_group).

      DATA(ls_result) =
        process_one_group(
          is_group              = ls_group
          io_http_client        = lo_http_client
          iv_csrf_token         = lv_csrf_token
          iv_periodicity        = iv_periodicity
          iv_final_billing_date = iv_final_billing_date
        ).

      APPEND ls_result TO rt_results.

    ENDLOOP.

*--------------------------------------------------------------*
* 4. Close the HTTP session after all groups
*--------------------------------------------------------------*
    IF lo_http_client IS BOUND.

      TRY.
          lo_http_client->close( ).
        CATCH cx_web_http_client_error.

           "##NO_HANDLER
       return.

      ENDTRY.

    ENDIF.

  ENDMETHOD.


  METHOD process_one_group.

    rs_result-bdr = is_group-billing_document_request.

    DATA:
      lv_message          TYPE string,
      lv_invoice_created  TYPE abap_bool VALUE abap_false,
      lv_billing_document TYPE i_billingdocumentbasic-billingdocument.

*--------------------------------------------------------------------*
* Step 1: Find or create the final invoice
*--------------------------------------------------------------------*
    lv_billing_document =
      find_existing_invoice(
        is_group-billing_document_request
      ).

    IF lv_billing_document IS INITIAL.

      create_invoice(
        EXPORTING
          is_group              = is_group
          iv_final_billing_date = iv_final_billing_date
          io_http_client        = io_http_client
          iv_csrf_token         = iv_csrf_token
        IMPORTING
          ev_billing_document   = lv_billing_document
          ev_message            = lv_message
      ).

      IF lv_billing_document IS INITIAL.
        rs_result-message = lv_message.

        update_error(
          iv_bdr     = is_group-billing_document_request
          iv_message = lv_message
        ).

        RETURN.
      ENDIF.

      lv_invoice_created = abap_true.

    ENDIF.

    rs_result-billing_document = lv_billing_document.

*--------------------------------------------------------------------*
* Save checkpoint: final invoice created
*--------------------------------------------------------------------*
    IF lv_invoice_created = abap_true.

      update_progress(
        iv_bdr              = is_group-billing_document_request
        iv_status           = 'FINAL_BILL'
        iv_billing_document = lv_billing_document
        iv_message          =
          |Final invoice { lv_billing_document } created|
      ).

    ENDIF.

*--------------------------------------------------------------------*
* Step 2: Read current accounting state and latest ETag
*--------------------------------------------------------------------*
    read_invoice(
      EXPORTING
        iv_billing_document    = lv_billing_document
        io_http_client         = io_http_client
      IMPORTING
        ev_etag                = DATA(lv_etag)
        ev_accounting_document = DATA(lv_accounting_document)
        ev_accounting_status   = DATA(lv_accounting_status)
        ev_transfer_status     = DATA(lv_transfer_status)
        ev_message             = lv_message
    ).

    IF lv_message IS NOT INITIAL.
      rs_result-message = lv_message.

      update_error(
        iv_bdr     = is_group-billing_document_request
        iv_message = lv_message
      ).

      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Retry after successful accounting posting:
* only synchronize the control table
*--------------------------------------------------------------------*
    IF lv_accounting_status = 'C'
       AND lv_transfer_status = 'C'.

      rs_result-accounting_document = lv_accounting_document.
      rs_result-accounting_status   = lv_accounting_status.
      rs_result-success             = abap_true.

      update_success(
        iv_bdr                 = is_group-billing_document_request
        iv_billing_document    = lv_billing_document
        iv_accounting_document = lv_accounting_document
      ).

      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Step 3: Update global-invoice fields
*--------------------------------------------------------------------*
    lv_message = update_global_fields(
      iv_billing_document  = lv_billing_document
      iv_billing_date      = iv_final_billing_date
      iv_periodicity       = iv_periodicity
      iv_etag              = lv_etag
      io_http_client       = io_http_client
      iv_csrf_token        = iv_csrf_token
    ).

    IF lv_message IS NOT INITIAL.
      rs_result-message = lv_message.

      update_error(
        iv_bdr     = is_group-billing_document_request
        iv_message = lv_message
      ).

      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Save checkpoint: global header updated
*--------------------------------------------------------------------*
    update_progress(
      iv_bdr              = is_group-billing_document_request
      iv_status           = 'HEADER_UPD'
      iv_billing_document = lv_billing_document
      iv_message          =
        |Final invoice { lv_billing_document }: global header updated|
    ).

*--------------------------------------------------------------------*
* PATCH changed the entity version.
* Read the invoice again before posting.
*--------------------------------------------------------------------*
    CLEAR:
      lv_etag,
      lv_message,
      lv_accounting_document,
      lv_accounting_status,
      lv_transfer_status.

    read_invoice(
      EXPORTING
        iv_billing_document    = lv_billing_document
        io_http_client         = io_http_client
      IMPORTING
        ev_etag                = lv_etag
        ev_accounting_document = lv_accounting_document
        ev_accounting_status   = lv_accounting_status
        ev_transfer_status     = lv_transfer_status
        ev_message             = lv_message
    ).

    IF lv_message IS NOT INITIAL OR lv_etag IS INITIAL.

      IF lv_message IS INITIAL.
        lv_message = 'NO_ETAG_AFTER_GLOBAL_FIELD_UPDATE'.
      ENDIF.

      rs_result-message = lv_message.

      update_error(
        iv_bdr     = is_group-billing_document_request
        iv_message = lv_message
      ).

      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Save checkpoint: ready for accounting posting
*--------------------------------------------------------------------*
    update_progress(
      iv_bdr              = is_group-billing_document_request
      iv_status           = 'ACCT_PEND'
      iv_billing_document = lv_billing_document
      iv_message          =
        |Final invoice { lv_billing_document }: accounting posting pending|
    ).

*--------------------------------------------------------------------*
* Step 4: Post final invoice to accounting
*--------------------------------------------------------------------*
    lv_message = post_to_accounting(
      iv_billing_document = lv_billing_document
      iv_etag             = lv_etag
      io_http_client      = io_http_client
      iv_csrf_token       = iv_csrf_token
    ).

    IF lv_message IS NOT INITIAL.
      rs_result-message = lv_message.

      update_error(
        iv_bdr     = is_group-billing_document_request
        iv_message = lv_message
      ).

      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Step 5: Verify accounting result
*--------------------------------------------------------------------*
    CLEAR:
      lv_message,
      lv_etag,
      lv_accounting_document,
      lv_accounting_status,
      lv_transfer_status.

    read_invoice(
      EXPORTING
        iv_billing_document    = lv_billing_document
        io_http_client         = io_http_client
      IMPORTING
        ev_etag                = lv_etag
        ev_accounting_document = lv_accounting_document
        ev_accounting_status   = lv_accounting_status
        ev_transfer_status     = lv_transfer_status
        ev_message             = lv_message
    ).

    IF lv_message IS NOT INITIAL
       OR lv_accounting_status <> 'C'
       OR lv_transfer_status <> 'C'.

      IF lv_message IS INITIAL.
        lv_message =
          |POST_NOT_CONFIRMED; POSTING={ lv_accounting_status }; | &&
          |TRANSFER={ lv_transfer_status }|.
      ENDIF.

      rs_result-message = lv_message.

      update_error(
        iv_bdr     = is_group-billing_document_request
        iv_message = lv_message
      ).

      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Step 6: Completed
*--------------------------------------------------------------------*
    rs_result-accounting_document = lv_accounting_document.
    rs_result-accounting_status   = lv_accounting_status.
    rs_result-success             = abap_true.

    update_success(
      iv_bdr                 = is_group-billing_document_request
      iv_billing_document    = lv_billing_document
      iv_accounting_document = lv_accounting_document
    ).

  ENDMETHOD.


  METHOD find_existing_invoice.
    SELECT billingdocument
      FROM i_billingdocumentitembasic WITH PRIVILEGED ACCESS
      WHERE referencesddocument = @iv_bdr
        AND referencesddocumentcategory = @gc_reference_category
      ORDER BY billingdocument DESCENDING
      INTO @rv_billing_document
      UP TO 1 ROWS.
    ENDSELECT.
  ENDMETHOD.


  METHOD create_invoice.
    CLEAR: ev_billing_document, ev_message.
    DATA(lv_date_iso) = |{ iv_final_billing_date DATE = ISO }|.
    DATA(lv_json) =
      `{` &&
      `"_Control":{` &&
      `"DefaultBillingDocumentDate":"` && lv_date_iso && `",` &&
      `"DefaultBillingDocumentType":"` && gc_billing_type && `",` &&
      `"AutomPostingToAcctgIsDisabled":true},` &&
      `"_Reference":[{"SDDocument":"` &&
      is_group-billing_document_request && `"}]}`.

    TRY.
        DATA(lo_request) = io_http_client->get_http_request( ).
        lo_request->set_uri_path( gc_create_action ).
        lo_request->set_header_field( i_name = 'Accept' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'X-CSRF-Token' i_value = iv_csrf_token ).
        lo_request->set_text( lv_json ).
        lo_request->set_query( query = '' ).

        DATA(lo_response) = io_http_client->execute( if_web_http_client=>post ).
        DATA(ls_status) = lo_response->get_status( ).
        DATA(lv_response) = lo_response->get_text( ).

        IF ls_status-code < 200 OR ls_status-code >= 300.
          ev_message = |CREATE HTTP { ls_status-code } { ls_status-reason }: { lv_response }|.
          RETURN.
        ENDIF.

        ev_billing_document = extract_json_string(
          iv_json = lv_response iv_property = 'BillingDocument' ).
        IF ev_billing_document IS INITIAL.
          ev_message = |CREATE_RESPONSE_WITHOUT_BILLING_DOCUMENT: { lv_response }|.
        ENDIF.
      CATCH cx_web_http_client_error INTO DATA(lx_http).
        ev_message = lx_http->get_text( ).
    ENDTRY.
  ENDMETHOD.


  METHOD read_invoice.
    CLEAR: ev_etag, ev_accounting_document, ev_accounting_status,
           ev_transfer_status, ev_message.
    DATA(lv_path) = gc_service_root &&
      |BillingDocument('{ iv_billing_document }')|.

    TRY.
        DATA(lo_request) = io_http_client->get_http_request( ).
        lo_request->delete_header_field( name = 'If-Match' ).
        lo_request->delete_header_field( name = 'If-None-Match' ).
        lo_request->set_uri_path( lv_path ).
        lo_request->set_header_field( i_name = 'Accept' i_value = 'application/json' ).
        lo_request->set_text( '' ).

        DATA(lo_response) = io_http_client->execute( if_web_http_client=>get ).
        DATA(ls_status) = lo_response->get_status( ).
        DATA(lv_response) = lo_response->get_text( ).
        IF ls_status-code < 200 OR ls_status-code >= 300.
          ev_message = |GET HTTP { ls_status-code } { ls_status-reason }: { lv_response }|.
          RETURN.
        ENDIF.

        ev_etag = lo_response->get_header_field( 'ETag' ).
        ev_accounting_document = extract_json_string(
          iv_json = lv_response iv_property = 'AccountingDocument' ).
        ev_accounting_status = extract_json_string(
          iv_json = lv_response iv_property = 'AccountingPostingStatus' ).
        ev_transfer_status = extract_json_string(
          iv_json = lv_response iv_property = 'AccountingTransferStatus' ).
      CATCH cx_web_http_client_error INTO DATA(lx_http).
        ev_message = lx_http->get_text( ).
    ENDTRY.
  ENDMETHOD.


  METHOD update_global_fields.
    CLEAR rv_message.
    DATA(lv_months) = CONV string( iv_billing_date+4(2) ).
    DATA(lv_year)   = CONV string( iv_billing_date(4) ).
    DATA(lv_path) = gc_service_root &&
      |BillingDocument('{ iv_billing_document }')|.
    DATA(lv_json) =
      `{` &&
      `"YYS4205890FacturaGloba_BDH":true,` &&
      `"YYS4205890Periodicidad_BDH":"` && iv_periodicity && `",` &&
      `"YYS4205890Meses_BDH":"` && lv_months && `",` &&
      `"YYS4205890Ano_BDH":"` && lv_year && `"}`.

    TRY.
        DATA(lo_request) = io_http_client->get_http_request( ).
        lo_request->set_uri_path( lv_path ).
        lo_request->set_header_field( i_name = 'Accept' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'X-CSRF-Token' i_value = iv_csrf_token ).
        lo_request->set_header_field( i_name = 'If-Match' i_value = iv_etag ).
        lo_request->set_text( lv_json ).

        DATA(lo_response) = io_http_client->execute( if_web_http_client=>patch ).
        DATA(ls_status) = lo_response->get_status( ).
        IF ls_status-code < 200 OR ls_status-code >= 300.
          rv_message = |PATCH HTTP { ls_status-code } { ls_status-reason }: { lo_response->get_text( ) }|.
        ENDIF.
      CATCH cx_web_http_client_error INTO DATA(lx_http).
        rv_message = lx_http->get_text( ).
    ENDTRY.
  ENDMETHOD.


  METHOD post_to_accounting.
    CLEAR rv_message.
    DATA(lv_path) = gc_service_root &&
      |BillingDocument('{ iv_billing_document }')/SAP__self.PostToAccounting|.

    TRY.
        DATA(lo_request) = io_http_client->get_http_request( ).
        lo_request->set_uri_path( lv_path ).
        lo_request->set_header_field( i_name = 'Accept' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'Content-Type' i_value = 'application/json' ).
        lo_request->set_header_field( i_name = 'X-CSRF-Token' i_value = iv_csrf_token ).
        lo_request->set_header_field( i_name = 'If-Match' i_value = iv_etag ).
        lo_request->set_text( '{}' ).

        DATA(lo_response) = io_http_client->execute( if_web_http_client=>post ).
        DATA(ls_status) = lo_response->get_status( ).
        IF ls_status-code < 200 OR ls_status-code >= 300.
          rv_message = |POST_ACCOUNTING HTTP { ls_status-code } { ls_status-reason }: { lo_response->get_text( ) }|.
        ENDIF.
      CATCH cx_web_http_client_error INTO DATA(lx_http).
        rv_message = lx_http->get_text( ).
    ENDTRY.
  ENDMETHOD.


  METHOD fetch_csrf_token.

    CLEAR rv_csrf_token.

    DATA(lo_request) = io_http_client->get_http_request( ).

* Clear any previous query before preparing the GET
    lo_request->set_query(
      query = ''
    ).

* Do not include ?$top=1
    lo_request->set_uri_path(
      i_uri_path = '/BillingDocument'
    ).

    lo_request->set_header_field(
      i_name  = 'Accept'
      i_value = 'application/json'
    ).

    lo_request->set_header_field(
      i_name  = 'X-CSRF-Token'
      i_value = 'Fetch'
    ).

    lo_request->set_text( '' ).

    DATA(lo_response) = io_http_client->execute(
      i_method = if_web_http_client=>get
    ).

    DATA(ls_status)           = lo_response->get_status( ).
    DATA(lv_response_body)    = lo_response->get_text( ).
    DATA(lt_response_headers) = lo_response->get_header_fields( ).

    IF ls_status-code >= 200
       AND ls_status-code < 300.

      rv_csrf_token =
        lo_response->get_header_field(
          i_name = 'X-CSRF-Token'
        ).

    ENDIF.

  ENDMETHOD.


  METHOD extract_json_string.
* Small dependency-free parser for the scalar strings returned by this API.
    CLEAR rv_value.
    DATA(lv_marker) = |"{ iv_property }"|.
    FIND FIRST OCCURRENCE OF lv_marker IN iv_json MATCH OFFSET DATA(lv_offset).
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    DATA(lv_rest) = substring( val = iv_json off = lv_offset + strlen( lv_marker ) ).
    FIND FIRST OCCURRENCE OF ':' IN lv_rest MATCH OFFSET DATA(lv_colon).
    IF sy-subrc <> 0.
      RETURN.
    ENDIF.
    lv_rest = substring( val = lv_rest off = lv_colon + 1 ).
    SHIFT lv_rest LEFT DELETING LEADING space.
    IF lv_rest IS INITIAL OR lv_rest(1) <> '"'.
      RETURN.
    ENDIF.
    lv_rest = substring( val = lv_rest off = 1 ).
    FIND FIRST OCCURRENCE OF '"' IN lv_rest MATCH OFFSET DATA(lv_end).
    IF sy-subrc = 0.
      rv_value = substring( val = lv_rest len = lv_end ).
    ENDIF.
  ENDMETHOD.


  METHOD update_success.
    DATA lv_timestamp TYPE timestampl.
    GET TIME STAMP FIELD lv_timestamp.
    DATA(lv_remarks) = CONV zbc_billcons-remarks(
      |Invoice { iv_billing_document }; accounting document { iv_accounting_document }| ).

    UPDATE zbc_billcons
      SET consolidated_billing_doc = @iv_billing_document,
          processing_status = 'FINAL_BILL',
          remarks = @lv_remarks,
          processing_completed_at = @lv_timestamp
      WHERE billing_document_request = @iv_bdr.
  ENDMETHOD.


  METHOD update_error.
    DATA lv_timestamp TYPE timestampl.
    GET TIME STAMP FIELD lv_timestamp.
    DATA(lv_remarks) = CONV zbc_billcons-remarks( iv_message ).

    UPDATE zbc_billcons
      SET processing_status = 'ERROR',
          remarks = @lv_remarks,
          retry_count = retry_count + 1,
          processing_completed_at = @lv_timestamp
      WHERE billing_document_request = @iv_bdr.
  ENDMETHOD.
ENDCLASS.
