CLASS zcl_bc_bill_collect_job DEFINITION

  PUBLIC

  FINAL

  CREATE PUBLIC.



  PUBLIC SECTION.



    INTERFACES if_apj_dt_exec_object.

    INTERFACES if_apj_rt_exec_object.

    INTERFACES if_oo_adt_classrun.



  PRIVATE SECTION.



    CONSTANTS:

      gc_parameter_maxrec    TYPE c LENGTH 8 VALUE 'MAXREC',

      gc_parameter_lookback  TYPE c LENGTH 8 VALUE 'LOOKBACK',

      gc_default_maxrec      TYPE i VALUE '1000',

      gc_default_lookback    TYPE i VALUE 3,

      gc_status_ready        TYPE zbc_billcons-processing_status

                                             VALUE 'READY',

      gc_status_error        TYPE zbc_billcons-processing_status

                                             VALUE 'ERROR',

      gc_status_cancelled    TYPE zbc_billcons-processing_status

                                             VALUE 'CANCELLED',

      gc_max_allowed_records TYPE i VALUE 10000,

      gc_max_lookback_days   TYPE i VALUE 31,

      gc_status_not_posted   TYPE c LENGTH 1 VALUE 'A',

      gc_log_object          TYPE c LENGTH 20 VALUE 'ZBC_BILLING',

      gc_log_subobject       TYPE c LENGTH 20 VALUE 'COLLECTION'.





    TYPES:

      BEGIN OF ty_billing_document,

        sourcebillingdocument     TYPE zbc_billcons-source_billing_document,

        sourcebillingdate         TYPE zbc_billcons-source_billing_date,

        sourcedocumentreferenceid TYPE zbc_billcons-source_document_reference_id,

        sourcebillingnetamount    TYPE zbc_billcons-source_billing_net_amount,

        customer                  TYPE zbc_billcons-customer,

        sucursal                  TYPE zbc_billcons-sucursal,

        companycode               TYPE zbc_billcons-company_code,

        transactioncurrency       TYPE zbc_billcons-transaction_currency,

      END OF ty_billing_document,



      tt_billing_documents TYPE STANDARD TABLE OF

        ty_billing_document

        WITH EMPTY KEY.





    TYPES:

      BEGIN OF ty_cancellation_pair,

        cancellation_document TYPE zbc_billcons-source_billing_document,

        original_document     TYPE zbc_billcons-source_billing_document,

        company_code          TYPE zbc_billcons-company_code,

        sucursal              TYPE zbc_billcons-sucursal,

        billing_date          TYPE zbc_billcons-source_billing_date,

        currency              TYPE zbc_billcons-transaction_currency,

        cancellation_amount   TYPE zbc_billcons-source_billing_net_amount,

        original_amount       TYPE zbc_billcons-source_billing_net_amount,

        is_matched            TYPE abap_boolean,

        error_message         TYPE string,

      END OF ty_cancellation_pair,



      tt_cancellation_pairs TYPE STANDARD TABLE OF

        ty_cancellation_pair

        WITH EMPTY KEY.



    TYPES ty_billing_document_range

    TYPE RANGE OF zbc_billcons-source_billing_document.



    DATA mo_application_log TYPE REF TO if_bali_log.



    METHODS resolve_cancellations

      IMPORTING

        it_selected_documents TYPE tt_billing_documents

      EXPORTING

        et_cancellation_pairs TYPE tt_cancellation_pairs

        et_required_documents TYPE tt_billing_documents.





    METHODS find_original_document

      IMPORTING

        is_cancellation    TYPE ty_billing_document

        it_used_originals  TYPE ty_billing_document_range

      RETURNING

        VALUE(rs_original) TYPE ty_billing_document.





    METHODS ensure_monitor_records

      IMPORTING

        it_documents         TYPE tt_billing_documents

      RETURNING

        VALUE(rv_successful) TYPE abap_boolean.





    METHODS process_cancellation_pairs

      IMPORTING

        it_cancellation_pairs TYPE tt_cancellation_pairs.



    METHODS mark_monitor_error

      IMPORTING

        iv_billing_document  TYPE zbc_billcons-source_billing_document

        iv_error_message     TYPE string

      RETURNING

        VALUE(rv_successful) TYPE abap_boolean.





    METHODS initialize_log.



    METHODS add_log

      IMPORTING

        iv_text     TYPE string

        iv_severity TYPE cl_bali_free_text_setter=>ty_severity

          DEFAULT if_bali_constants=>c_severity_information.



    METHODS save_log.



    METHODS add_message

      IMPORTING

        iv_message_number TYPE symsgno

        iv_severity       TYPE cl_bali_message_setter=>ty_severity

          DEFAULT if_bali_constants=>c_severity_information

        iv_variable_1     TYPE string OPTIONAL

        iv_variable_2     TYPE string OPTIONAL

        iv_variable_3     TYPE string OPTIONAL

        iv_variable_4     TYPE string OPTIONAL.







ENDCLASS.



CLASS ZCL_BC_BILL_COLLECT_JOB IMPLEMENTATION.


  METHOD add_message.



    CHECK mo_application_log IS BOUND.



    TRY.



        mo_application_log->add_item(

          cl_bali_message_setter=>create(

            severity   = iv_severity

            id         = 'ZBC_BILLING_MSG'

            number     = iv_message_number

            variable_1 = CONV #( iv_variable_1 )

            variable_2 = CONV #( iv_variable_2 )

            variable_3 = CONV #( iv_variable_3 )

            variable_4 = CONV #( iv_variable_4 )

          )

        ).



      CATCH cx_bali_runtime.

        "##NO_HANDLER
       return.

    ENDTRY.



  ENDMETHOD.


  METHOD initialize_log.



    CLEAR mo_application_log.



    TRY.



        GET TIME STAMP FIELD DATA(lv_timestamp).



        DATA(lv_external_id) =

          |COLLECTION-{ lv_timestamp }|.



        mo_application_log =

          cl_bali_log=>create_with_header(

            header =

              cl_bali_header_setter=>create(

                object      = gc_log_object

                subobject   = gc_log_subobject

                external_id = CONV #( lv_external_id )

              )

          ).



      CATCH cx_bali_runtime.

        CLEAR mo_application_log.

    ENDTRY.



  ENDMETHOD.


  METHOD add_log.



    CHECK mo_application_log IS BOUND.

    CHECK iv_text IS NOT INITIAL.



    TRY.



        mo_application_log->add_item(

          cl_bali_free_text_setter=>create(

            severity = iv_severity

            text     = CONV #( iv_text )

          )

        ).



      CATCH cx_bali_runtime.

       "##NO_HANDLER
       return.

        "Logging must not interrupt the collection process

    ENDTRY.



  ENDMETHOD.


  METHOD save_log.



    CHECK mo_application_log IS BOUND.



    TRY.



        cl_bali_log_db=>get_instance( )->save_log(

          log                        = mo_application_log

          assign_to_current_appl_job = abap_true

        ).



      CATCH cx_bali_runtime.



        "The ADT test execution has no current Application Job.

        "Try to save the log without attaching it to a job.

        TRY.



            cl_bali_log_db=>get_instance( )->save_log(

              log = mo_application_log

            ).



          CATCH cx_bali_runtime.

             "##NO_HANDLER
             return.

        ENDTRY.



    ENDTRY.



  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.



*--------------------------------------------------------------------*

* Define parameters displayed in the Application Jobs application

*--------------------------------------------------------------------*

    et_parameter_def = VALUE #(

      (

        selname        = gc_parameter_maxrec

        kind           = if_apj_dt_exec_object=>parameter

        datatype       = 'I'

        length         = 10

        param_text     = 'Maximum Records'

        changeable_ind = abap_true

        mandatory_ind  = abap_true

      )

      (

        selname        = gc_parameter_lookback

        kind           = if_apj_dt_exec_object=>parameter

        datatype       = 'I'

        length         = 3

        param_text     = 'Lookback Days'

        changeable_ind = abap_true

        mandatory_ind  = abap_true

      )

    ).



*--------------------------------------------------------------------*

* Default values

*--------------------------------------------------------------------*

    et_parameter_val = VALUE #(

      (

        selname = gc_parameter_maxrec

        kind    = if_apj_dt_exec_object=>parameter

        sign    = 'I'

        option  = 'EQ'

        low     = gc_default_maxrec

      )

      (

        selname = gc_parameter_lookback

        kind    = if_apj_dt_exec_object=>parameter

        sign    = 'I'

        option  = 'EQ'

        low     = gc_default_lookback

      )

    ).



  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.



**--------------------------------------------------------------------*

* Interactive execution from ADT

*--------------------------------------------------------------------*

    DATA lt_parameters

      TYPE if_apj_rt_exec_object=>tt_templ_val.



    lt_parameters = VALUE #(

      (

        selname = gc_parameter_maxrec

        kind    = if_apj_dt_exec_object=>parameter

        sign    = 'I'

        option  = 'EQ'

        low     = '1'

      )

      (

        selname = gc_parameter_lookback

        kind    = if_apj_dt_exec_object=>parameter

        sign    = 'I'

        option  = 'EQ'

        low     = '3'

      )

    ).



    out->write(

      |Starting billing-document collector test|

    ).



    TRY.



        if_apj_rt_exec_object~execute(

          it_parameters = lt_parameters

        ).



        out->write(

          |Billing-document collector completed|

        ).



      CATCH cx_root INTO DATA(lx_error).



        out->write(

          |Collector error: { lx_error->get_text( ) }|

        ).



    ENDTRY.

*DATA:

*    lv_deleted_drafts TYPE i,

*    lv_deleted_active TYPE i.

*

**--------------------------------------------------------------------*

** Delete draft records first

**--------------------------------------------------------------------*

*  DELETE FROM zbc_billconsd.

*

*  lv_deleted_drafts = sy-dbcnt.

*

**--------------------------------------------------------------------*

** Delete active records

**--------------------------------------------------------------------*

*  DELETE FROM zbc_billcons.

*

*  lv_deleted_active = sy-dbcnt.

*

*  COMMIT WORK AND WAIT.

*

**--------------------------------------------------------------------*

** Display result

**--------------------------------------------------------------------*

*  out->write(

*    |Draft records deleted: { lv_deleted_drafts }|

*  ).

*

*  out->write(

*    |Active records deleted: { lv_deleted_active }|

*  ).



  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.



    DATA:

      lv_maxrec                TYPE i VALUE gc_default_maxrec,

      lv_lookback              TYPE i VALUE gc_default_lookback,

      lv_today                 TYPE d,

      lv_from_date             TYPE d,

      lv_selected_count        TYPE i,

      lv_existing_count        TYPE i,

      lv_after_duplicate_count TYPE i,

      lv_limited_count         TYPE i,

      lv_created_count         TYPE i.



*--------------------------------------------------------------------*

* Initialize Application Job log

*--------------------------------------------------------------------*

    initialize_log( ).



    add_message(

      iv_message_number = '022'

      iv_severity       = if_bali_constants=>c_severity_status

    ).



*--------------------------------------------------------------------*

* Read MAXREC

*--------------------------------------------------------------------*

    READ TABLE it_parameters

      WITH KEY selname = gc_parameter_maxrec

      INTO DATA(ls_maxrec_parameter).



    IF sy-subrc = 0

       AND ls_maxrec_parameter-low IS NOT INITIAL.



      TRY.



          lv_maxrec = CONV i(

            ls_maxrec_parameter-low

          ).



        CATCH cx_sy_conversion_no_number

              cx_sy_conversion_overflow.



          add_message(

            iv_message_number = '031'

            iv_severity       = if_bali_constants=>c_severity_warning

            iv_variable_1     = 'MAXREC'

            iv_variable_2     = |{ ls_maxrec_parameter-low }|

            iv_variable_3     = |{ gc_default_maxrec }|

          ).



          lv_maxrec = gc_default_maxrec.



      ENDTRY.



    ENDIF.



*--------------------------------------------------------------------*

* Validate MAXREC

*--------------------------------------------------------------------*

    IF lv_maxrec <= 0.



      add_message(

        iv_message_number = '031'

        iv_severity       = if_bali_constants=>c_severity_warning

        iv_variable_1     = 'MAXREC'

        iv_variable_2     = |{ lv_maxrec }|

        iv_variable_3     = |{ gc_default_maxrec }|

      ).



      lv_maxrec = gc_default_maxrec.



    ELSEIF lv_maxrec > gc_max_allowed_records.



      add_message(

        iv_message_number = '031'

        iv_severity       = if_bali_constants=>c_severity_warning

        iv_variable_1     = 'MAXREC'

        iv_variable_2     = |{ lv_maxrec }|

        iv_variable_3     = |{ gc_max_allowed_records }|

      ).



      lv_maxrec = gc_max_allowed_records.



    ENDIF.



*--------------------------------------------------------------------*

* Read LOOKBACK

*--------------------------------------------------------------------*

    READ TABLE it_parameters

      WITH KEY selname = gc_parameter_lookback

      INTO DATA(ls_lookback_parameter).



    IF sy-subrc = 0

       AND ls_lookback_parameter-low IS NOT INITIAL.



      TRY.



          lv_lookback = CONV i(

            ls_lookback_parameter-low

          ).



        CATCH cx_sy_conversion_no_number

              cx_sy_conversion_overflow.



          add_message(

            iv_message_number = '031'

            iv_severity       = if_bali_constants=>c_severity_warning

            iv_variable_1     = 'LOOKBACK'

            iv_variable_2     = |{ ls_lookback_parameter-low }|

            iv_variable_3     = |{ gc_default_lookback }|

          ).



          lv_lookback = gc_default_lookback.



      ENDTRY.



    ENDIF.



*--------------------------------------------------------------------*

* Validate LOOKBACK

*--------------------------------------------------------------------*

    IF lv_lookback <= 0.



      add_message(

        iv_message_number = '031'

        iv_severity       = if_bali_constants=>c_severity_warning

        iv_variable_1     = 'LOOKBACK'

        iv_variable_2     = |{ lv_lookback }|

        iv_variable_3     = |{ gc_default_lookback }|

      ).



      lv_lookback = gc_default_lookback.



    ELSEIF lv_lookback > gc_max_lookback_days.



      add_message(

        iv_message_number = '031'

        iv_severity       = if_bali_constants=>c_severity_warning

        iv_variable_1     = 'LOOKBACK'

        iv_variable_2     = |{ lv_lookback }|

        iv_variable_3     = |{ gc_max_lookback_days }|

      ).



      lv_lookback = gc_max_lookback_days.



    ENDIF.



*--------------------------------------------------------------------*

* Calculate billing-date interval

*--------------------------------------------------------------------*

    lv_today =

      cl_abap_context_info=>get_system_date( ).



    lv_from_date =

      lv_today - ( lv_lookback - 1 ).



*--------------------------------------------------------------------*

* Read active sucursal configuration

*--------------------------------------------------------------------*

    SELECT FROM zbc_succfg

      FIELDS

        company_code,

        sucursal

      WHERE is_active = @abap_true

      INTO TABLE @DATA(lt_sucursales).



*--------------------------------------------------------------------*

* Stop when no active sucursales exist

*--------------------------------------------------------------------*

    IF lt_sucursales IS INITIAL.



      add_message(

        iv_message_number = '023'

        iv_severity       = if_bali_constants=>c_severity_warning

      ).



      save_log( ).

      RETURN.



    ENDIF.



    SORT lt_sucursales BY

      company_code

      sucursal.



    DELETE ADJACENT DUPLICATES FROM lt_sucursales

      COMPARING

        company_code

        sucursal.



    add_message(

      iv_message_number = '033'

      iv_variable_1     = |{ lines( lt_sucursales ) }|

    ).



*--------------------------------------------------------------------*

* Read eligible billing documents

*--------------------------------------------------------------------*

    SELECT

        billingdocument

          AS sourcebillingdocument,



        billingdocumentdate

          AS sourcebillingdate,



        documentreferenceid

          AS sourcedocumentreferenceid,



        totalnetamount

          AS sourcebillingnetamount,



        payerparty

          AS customer,



        soldtoparty

          AS sucursal,



        companycode

          AS companycode,



        transactioncurrency

          AS transactioncurrency



      FROM i_billingdocumentbasic



      FOR ALL ENTRIES IN @lt_sucursales



      WHERE accountingpostingstatus =

              @gc_status_not_posted



        AND billingdocumentdate

              BETWEEN @lv_from_date AND @lv_today



        AND companycode =

              @lt_sucursales-company_code



        AND soldtoparty =

              @lt_sucursales-sucursal



      INTO TABLE @DATA(lt_selected_documents).



    DATA lt_billing_documents TYPE tt_billing_documents.



    lt_billing_documents =

  CORRESPONDING #( lt_selected_documents ).



    SORT lt_billing_documents BY

      sourcebillingdate

      sourcebillingdocument.



    lv_selected_count =

      lines( lt_billing_documents ).



    add_message(

      iv_message_number = '024'

      iv_variable_1     = |{ lv_selected_count }|

    ).



*--------------------------------------------------------------------*

* Remove documents already present in control table

*--------------------------------------------------------------------*

*--------------------------------------------------------------------*

* Detect and process auxiliary cancellation documents

*--------------------------------------------------------------------*

    DATA:

      lt_cancellation_pairs TYPE tt_cancellation_pairs,

      lt_required_documents TYPE tt_billing_documents.



    resolve_cancellations(

      EXPORTING

        it_selected_documents = lt_billing_documents

      IMPORTING

        et_cancellation_pairs = lt_cancellation_pairs

        et_required_documents = lt_required_documents

    ).



    IF lt_required_documents IS NOT INITIAL.



      DATA(lv_monitor_records_created) =

        ensure_monitor_records(

          lt_required_documents

        ).



      IF lv_monitor_records_created = abap_false.



        add_log(

          iv_text =

            'Cancellation monitor records could not be created'

          iv_severity =

            if_bali_constants=>c_severity_error

        ).



        save_log( ).

        RETURN.



      ENDIF.



    ENDIF.



    IF lt_cancellation_pairs IS NOT INITIAL.



      process_cancellation_pairs(

        lt_cancellation_pairs

      ).



    ENDIF.



*--------------------------------------------------------------------*

* Remove cancellation pairs from normal READY collection

*--------------------------------------------------------------------*

    LOOP AT lt_cancellation_pairs

      INTO DATA(ls_cancellation_pair).



* An unmatched cancellation blocks its complete BDR grouping key.

      IF ls_cancellation_pair-is_matched = abap_false.



        DELETE lt_billing_documents

          WHERE companycode = ls_cancellation_pair-company_code

            AND sucursal = ls_cancellation_pair-sucursal

            AND sourcebillingdate = ls_cancellation_pair-billing_date

            AND transactioncurrency = ls_cancellation_pair-currency.



        add_message(

          iv_message_number = '040'

          iv_severity       = if_bali_constants=>c_severity_error

          iv_variable_1     = |{ ls_cancellation_pair-company_code }|

          iv_variable_2     = |{ ls_cancellation_pair-sucursal }|

          iv_variable_3     = |{ ls_cancellation_pair-billing_date DATE = ISO }|

          iv_variable_4     = |{ ls_cancellation_pair-currency }|

        ).



        CONTINUE.



      ENDIF.



* A matched cancellation removes only the negative and positive pair.

      DELETE lt_billing_documents

        WHERE sourcebillingdocument =

          ls_cancellation_pair-cancellation_document.



      DELETE lt_billing_documents

        WHERE sourcebillingdocument =

          ls_cancellation_pair-original_document.



    ENDLOOP.



    IF lt_billing_documents IS NOT INITIAL.



      SELECT FROM zbc_billcons

        FIELDS

          source_billing_document

        FOR ALL ENTRIES IN @lt_billing_documents

        WHERE source_billing_document =

                @lt_billing_documents-sourcebillingdocument

        INTO TABLE @DATA(lt_existing_documents).



      lv_existing_count =

        lines( lt_existing_documents ).



      DATA:

        lr_existing_documents TYPE ty_billing_document_range,

        ls_existing_document  LIKE LINE OF lt_existing_documents,

        ls_existing_range     LIKE LINE OF lr_existing_documents.



      LOOP AT lt_existing_documents

        INTO ls_existing_document.



        CLEAR ls_existing_range.



        ls_existing_range-sign   = 'I'.

        ls_existing_range-option = 'EQ'.

        ls_existing_range-low    =

          ls_existing_document-source_billing_document.



        APPEND ls_existing_range

          TO lr_existing_documents.



      ENDLOOP.



      IF lr_existing_documents IS NOT INITIAL.



        DELETE lt_billing_documents

          WHERE sourcebillingdocument

            IN lr_existing_documents.



      ENDIF.



    ENDIF.



    lv_after_duplicate_count =

      lines( lt_billing_documents ).



    add_message(

      iv_message_number = '025'

      iv_variable_1     = |{ lv_existing_count }|

      iv_variable_2     = |{ lv_after_duplicate_count }|

    ).



*--------------------------------------------------------------------*

* Apply maximum-record limit

*--------------------------------------------------------------------*

    DATA:

      lv_number_of_documents TYPE i,

      lv_delete_from         TYPE i.



    lv_number_of_documents =

      lines( lt_billing_documents ).



    IF lv_number_of_documents > lv_maxrec.



      lv_delete_from = lv_maxrec + 1.



      DELETE lt_billing_documents

        FROM lv_delete_from.



      add_message(

        iv_message_number = '034'

        iv_severity       = if_bali_constants=>c_severity_warning

        iv_variable_1     = |{ lv_number_of_documents }|

        iv_variable_2     = |{ lv_maxrec }|

      ).



    ENDIF.



    lv_limited_count =

      lines( lt_billing_documents ).



*--------------------------------------------------------------------*

* Nothing eligible was found

*--------------------------------------------------------------------*

    IF lt_billing_documents IS INITIAL.



      add_message(

        iv_message_number = '029'

        iv_severity       = if_bali_constants=>c_severity_status

      ).



      save_log( ).

      RETURN.



    ENDIF.



*--------------------------------------------------------------------*

* Prepare RAP create request

*--------------------------------------------------------------------*

    DATA:

      lt_create           TYPE TABLE FOR CREATE zr_bcbillcons,

      ls_create           LIKE LINE OF lt_create,

      ls_billing_document LIKE LINE OF lt_billing_documents.



    LOOP AT lt_billing_documents

      INTO ls_billing_document.



      CLEAR ls_create.



*--------------------------------------------------------------------*

* RAP content identifier

*--------------------------------------------------------------------*

      CONCATENATE

        'BC\_'

        ls_billing_document-sourcebillingdocument

        INTO ls_create-%cid.



*--------------------------------------------------------------------*

* Source billing-document fields

*--------------------------------------------------------------------*

      ls_create-sourcebillingdocument =

        ls_billing_document-sourcebillingdocument.



      ls_create-sourcebillingdate =

        ls_billing_document-sourcebillingdate.



      ls_create-sourcedocumentreferenceid =

        ls_billing_document-sourcedocumentreferenceid.



      ls_create-sourcebillingnetamount =

        ls_billing_document-sourcebillingnetamount.



      ls_create-customer =

        ls_billing_document-customer.



      ls_create-sucursal =

        ls_billing_document-sucursal.



      ls_create-companycode =

        ls_billing_document-companycode.



      ls_create-transactioncurrency =

        ls_billing_document-transactioncurrency.



*--------------------------------------------------------------------*

* Mark supplied fields for RAP

*--------------------------------------------------------------------*

      ls_create-%control-sourcebillingdocument =

        if_abap_behv=>mk-on.



      ls_create-%control-sourcebillingdate =

        if_abap_behv=>mk-on.



      ls_create-%control-sourcedocumentreferenceid =

        if_abap_behv=>mk-on.



      ls_create-%control-sourcebillingnetamount =

        if_abap_behv=>mk-on.



      ls_create-%control-customer =

        if_abap_behv=>mk-on.



      ls_create-%control-sucursal =

        if_abap_behv=>mk-on.



      ls_create-%control-companycode =

        if_abap_behv=>mk-on.



      ls_create-%control-transactioncurrency =

        if_abap_behv=>mk-on.



      APPEND ls_create TO lt_create.



    ENDLOOP.



*--------------------------------------------------------------------*

* Safety check

*--------------------------------------------------------------------*

    IF lt_create IS INITIAL.



      add_message(

        iv_message_number = '029'

        iv_severity       = if_bali_constants=>c_severity_warning

      ).



      save_log( ).

      RETURN.



    ENDIF.



    add_message(

      iv_message_number = '026'

      iv_variable_1     = |{ lines( lt_create ) }|

    ).



*--------------------------------------------------------------------*

* Create control records using RAP EML

*--------------------------------------------------------------------*

    MODIFY ENTITIES OF zr_bcbillcons

      ENTITY zrbcbillcons

        CREATE FROM lt_create

      MAPPED DATA(ls_mapped)

      FAILED DATA(ls_failed)

      REPORTED DATA(ls_reported).



*--------------------------------------------------------------------*

* Roll back complete batch if creation fails

*--------------------------------------------------------------------*

    IF ls_failed IS NOT INITIAL.



      add_message(

        iv_message_number = '027'

        iv_severity       = if_bali_constants=>c_severity_error

      ).



*--------------------------------------------------------------------*

* Add technical RAP messages

*--------------------------------------------------------------------*

      LOOP AT ls_reported-zrbcbillcons

        ASSIGNING FIELD-SYMBOL(<ls_create_reported>).



        IF <ls_create_reported>-%msg IS BOUND.



          add_log(

            iv_text =

              <ls_create_reported>-%msg->if_message~get_text( )

            iv_severity =

              if_bali_constants=>c_severity_error

          ).



        ENDIF.



      ENDLOOP.



      ROLLBACK ENTITIES.



      add_message(

        iv_message_number = '032'

        iv_severity       = if_bali_constants=>c_severity_error

      ).



      save_log( ).

      RETURN.



    ENDIF.



*--------------------------------------------------------------------*

* Persist RAP transaction

*--------------------------------------------------------------------*

    COMMIT ENTITIES

      RESPONSE OF zr_bcbillcons

      FAILED DATA(ls_commit_failed)

      REPORTED DATA(ls_commit_reported).



*--------------------------------------------------------------------*

* Roll back if save sequence fails

*--------------------------------------------------------------------*

    IF ls_commit_failed IS NOT INITIAL.



      add_message(

        iv_message_number = '028'

        iv_severity       = if_bali_constants=>c_severity_error

      ).



*--------------------------------------------------------------------*

* Add technical RAP commit messages

*--------------------------------------------------------------------*

      LOOP AT ls_commit_reported-zrbcbillcons

        ASSIGNING FIELD-SYMBOL(<ls_commit_reported>).



        IF <ls_commit_reported>-%msg IS BOUND.



          add_log(

            iv_text =

              <ls_commit_reported>-%msg->if_message~get_text( )

            iv_severity =

              if_bali_constants=>c_severity_error

          ).



        ENDIF.



      ENDLOOP.



      ROLLBACK ENTITIES.



      add_message(

        iv_message_number = '032'

        iv_severity       = if_bali_constants=>c_severity_error

      ).



      save_log( ).

      RETURN.



    ENDIF.



*--------------------------------------------------------------------*

* Log every successfully collected billing document

*--------------------------------------------------------------------*

    LOOP AT lt_billing_documents

      INTO ls_billing_document.



      add_message(

        iv_message_number = '035'

        iv_severity       = if_bali_constants=>c_severity_information

        iv_variable_1 =

          |{ ls_billing_document-sourcebillingdocument }|

        iv_variable_2 =

          |{ ls_billing_document-sucursal }|

      ).



    ENDLOOP.



*--------------------------------------------------------------------*

* Successful completion

*--------------------------------------------------------------------*

    lv_created_count =

      lines( lt_create ).



    add_message(

      iv_message_number = '030'

      iv_severity       = if_bali_constants=>c_severity_status

      iv_variable_1     = |{ lv_selected_count }|

      iv_variable_2     = |{ lv_existing_count }|

      iv_variable_3     = |{ lv_created_count }|

    ).



    save_log( ).



  ENDMETHOD.


  METHOD resolve_cancellations.

    CLEAR:
      et_cancellation_pairs,
      et_required_documents.

    DATA lr_used_originals TYPE ty_billing_document_range.

    LOOP AT it_selected_documents
      INTO DATA(ls_cancellation)
      WHERE sourcebillingnetamount < 0.

      add_message(
        iv_message_number = '036'
        iv_variable_1 = |{ ls_cancellation-sourcebillingdocument }|
      ).

      APPEND ls_cancellation TO et_required_documents.

      DATA(ls_original) = find_original_document(
        is_cancellation   = ls_cancellation
        it_used_originals = lr_used_originals
      ).

      DATA(ls_pair) = VALUE ty_cancellation_pair(
        cancellation_document =
          ls_cancellation-sourcebillingdocument
        company_code =
          ls_cancellation-companycode
        sucursal =
          ls_cancellation-sucursal
        billing_date =
          ls_cancellation-sourcebillingdate
        currency =
          ls_cancellation-transactioncurrency
        cancellation_amount =
          ls_cancellation-sourcebillingnetamount
      ).

      IF ls_original-sourcebillingdocument IS NOT INITIAL.

        ls_pair-original_document =
          ls_original-sourcebillingdocument.

        ls_pair-original_amount =
          ls_original-sourcebillingnetamount.

        ls_pair-is_matched = abap_true.

        APPEND ls_original TO et_required_documents.

        APPEND VALUE #(
          sign   = 'I'
          option = 'EQ'
          low    = ls_original-sourcebillingdocument
        ) TO lr_used_originals.

        add_message(
          iv_message_number = '037'
          iv_variable_1 =
            |{ ls_cancellation-sourcebillingdocument }|
          iv_variable_2 =
            |{ ls_original-sourcebillingdocument }|
        ).

      ELSE.

        ls_pair-is_matched = abap_false.
        ls_pair-error_message =
          'CANCELLATION_ORIGINAL_NOT_FOUND'.

        add_message(
          iv_message_number = '039'
          iv_severity = if_bali_constants=>c_severity_error
          iv_variable_1 =
            |{ ls_cancellation-sourcebillingdocument }|
        ).

      ENDIF.

      APPEND ls_pair TO et_cancellation_pairs.

    ENDLOOP.

    SORT et_required_documents BY sourcebillingdocument.

    DELETE ADJACENT DUPLICATES FROM et_required_documents
      COMPARING sourcebillingdocument.

  ENDMETHOD.


  METHOD find_original_document.

    CLEAR rs_original.

    DATA:
      lv_original_document TYPE
        zbc_billcons-source_billing_document,
      lv_positive_amount TYPE
        zbc_billcons-source_billing_net_amount.

    lv_positive_amount =
      is_cancellation-sourcebillingnetamount * -1.

*--------------------------------------------------------------------*
* First choice: SAP standard cancellation relationship.
* The original document normally contains the cancellation document
* in CancelledBillingDocument.
*--------------------------------------------------------------------*
    SELECT SINGLE
      billingdocument AS sourcebillingdocument,
      billingdocumentdate AS sourcebillingdate,
      documentreferenceid AS sourcedocumentreferenceid,
      totalnetamount AS sourcebillingnetamount,
      payerparty AS customer,
      soldtoparty AS sucursal,
      companycode AS companycode,
      transactioncurrency AS transactioncurrency
      FROM i_billingdocumentbasic
      WITH PRIVILEGED ACCESS
      WHERE cancelledbillingdocument =
              @is_cancellation-sourcebillingdocument
        AND totalnetamount > 0
      INTO @rs_original.

    IF sy-subrc = 0.

      IF NOT line_exists(
        it_used_originals[
          sign   = 'I'
          option = 'EQ'
          low    = rs_original-sourcebillingdocument
        ]
      ).
        RETURN.
      ENDIF.

      CLEAR rs_original.

    ENDIF.

*--------------------------------------------------------------------*
* Defensive reverse lookup in case the tenant exposes the relationship
* on the cancellation document instead.
*--------------------------------------------------------------------*
    SELECT SINGLE cancelledbillingdocument
      FROM i_billingdocumentbasic
      WITH PRIVILEGED ACCESS
      WHERE billingdocument =
              @is_cancellation-sourcebillingdocument
        AND cancelledbillingdocument IS NOT INITIAL
      INTO @lv_original_document.

    IF sy-subrc = 0
       AND lv_original_document IS NOT INITIAL
       AND lv_original_document <>
             is_cancellation-sourcebillingdocument.

      SELECT SINGLE
        billingdocument AS sourcebillingdocument,
        billingdocumentdate AS sourcebillingdate,
        documentreferenceid AS sourcedocumentreferenceid,
        totalnetamount AS sourcebillingnetamount,
        payerparty AS customer,
        soldtoparty AS sucursal,
        companycode AS companycode,
        transactioncurrency AS transactioncurrency
        FROM i_billingdocumentbasic
        WITH PRIVILEGED ACCESS
        WHERE billingdocument = @lv_original_document
          AND totalnetamount > 0
        INTO @rs_original.

      IF sy-subrc = 0.

        IF NOT line_exists(
          it_used_originals[
            sign   = 'I'
            option = 'EQ'
            low    = rs_original-sourcebillingdocument
          ]
        ).
          RETURN.
        ENDIF.

        CLEAR rs_original.

      ENDIF.

    ENDIF.

*--------------------------------------------------------------------*
* Fallback: same consolidation key and opposite amount. Candidates are
* evaluated newest first. A candidate already CANCELLED or already used
* by BDR/final-invoice processing cannot be selected.
*--------------------------------------------------------------------*
    SELECT
      billingdocument AS sourcebillingdocument,
      billingdocumentdate AS sourcebillingdate,
      documentreferenceid AS sourcedocumentreferenceid,
      totalnetamount AS sourcebillingnetamount,
      payerparty AS customer,
      soldtoparty AS sucursal,
      companycode AS companycode,
      transactioncurrency AS transactioncurrency
      FROM i_billingdocumentbasic
      WITH PRIVILEGED ACCESS
      WHERE companycode = @is_cancellation-companycode
        AND soldtoparty = @is_cancellation-sucursal
        AND transactioncurrency =
              @is_cancellation-transactioncurrency
        AND billingdocumentdate <=
              @is_cancellation-sourcebillingdate
        AND billingdocument <>
              @is_cancellation-sourcebillingdocument
        AND totalnetamount = @lv_positive_amount
      ORDER BY billingdocumentdate DESCENDING,
               billingdocument DESCENDING
      INTO TABLE @DATA(lt_candidates)
      UP TO 50 ROWS.

    LOOP AT lt_candidates INTO DATA(ls_candidate).

      IF line_exists(
        it_used_originals[
          sign   = 'I'
          option = 'EQ'
          low    = ls_candidate-sourcebillingdocument
        ]
      ).
        CONTINUE.
      ENDIF.

      SELECT SINGLE
        processing_status,
        billing_document_request,
        consolidated_billing_doc
        FROM zbc_billcons
        WHERE source_billing_document =
                @ls_candidate-sourcebillingdocument
        INTO @DATA(ls_monitor_record).

      IF sy-subrc = 0.

        IF ls_monitor_record-processing_status =
             gc_status_cancelled
           OR ls_monitor_record-billing_document_request
                IS NOT INITIAL
           OR ls_monitor_record-consolidated_billing_doc
                IS NOT INITIAL.
          CONTINUE.
        ENDIF.

      ENDIF.

      rs_original = CORRESPONDING #( ls_candidate ).
      RETURN.

    ENDLOOP.

  ENDMETHOD.


  METHOD ensure_monitor_records.

    rv_successful = abap_true.

    IF it_documents IS INITIAL.
      RETURN.
    ENDIF.

    DATA lt_documents TYPE tt_billing_documents.

    lt_documents = it_documents.

    SORT lt_documents BY sourcebillingdocument.

    DELETE ADJACENT DUPLICATES FROM lt_documents
      COMPARING sourcebillingdocument.

    SELECT FROM zbc_billcons
      FIELDS source_billing_document
      FOR ALL ENTRIES IN @lt_documents
      WHERE source_billing_document =
              @lt_documents-sourcebillingdocument
      INTO TABLE @DATA(lt_existing_documents).

    DATA lr_existing_documents TYPE ty_billing_document_range.

    lr_existing_documents = VALUE #(
      FOR ls_existing IN lt_existing_documents
      (
        sign   = 'I'
        option = 'EQ'
        low    = ls_existing-source_billing_document
      )
    ).

    DATA lt_create TYPE TABLE FOR CREATE zr_bcbillcons.

    LOOP AT lt_documents INTO DATA(ls_document).

      IF ls_document-sourcebillingdocument
           IN lr_existing_documents.
        CONTINUE.
      ENDIF.

      APPEND VALUE #(
        %cid = |CAN_{ ls_document-sourcebillingdocument }|

        sourcebillingdocument =
          ls_document-sourcebillingdocument
        sourcebillingdate =
          ls_document-sourcebillingdate
        sourcedocumentreferenceid =
          ls_document-sourcedocumentreferenceid
        sourcebillingnetamount =
          ls_document-sourcebillingnetamount
        customer =
          ls_document-customer
        sucursal =
          ls_document-sucursal
        companycode =
          ls_document-companycode
        transactioncurrency =
          ls_document-transactioncurrency

        %control-sourcebillingdocument =
          if_abap_behv=>mk-on
        %control-sourcebillingdate =
          if_abap_behv=>mk-on
        %control-sourcedocumentreferenceid =
          if_abap_behv=>mk-on
        %control-sourcebillingnetamount =
          if_abap_behv=>mk-on
        %control-customer =
          if_abap_behv=>mk-on
        %control-sucursal =
          if_abap_behv=>mk-on
        %control-companycode =
          if_abap_behv=>mk-on
        %control-transactioncurrency =
          if_abap_behv=>mk-on
      ) TO lt_create.

    ENDLOOP.

    IF lt_create IS INITIAL.
      RETURN.
    ENDIF.

    MODIFY ENTITIES OF zr_bcbillcons
      ENTITY zrbcbillcons
      CREATE FROM lt_create
      FAILED DATA(ls_create_failed)
      REPORTED DATA(ls_create_reported).

    IF ls_create_failed IS NOT INITIAL.

      LOOP AT ls_create_reported-zrbcbillcons
        ASSIGNING FIELD-SYMBOL(<ls_create_reported>).

        IF <ls_create_reported>-%msg IS BOUND.
          add_log(
            iv_text =
              <ls_create_reported>-%msg->if_message~get_text( )
            iv_severity =
              if_bali_constants=>c_severity_error
          ).
        ENDIF.

      ENDLOOP.

      ROLLBACK ENTITIES.
      rv_successful = abap_false.
      RETURN.

    ENDIF.

    COMMIT ENTITIES
      RESPONSE OF zr_bcbillcons
      FAILED DATA(ls_commit_failed)
      REPORTED DATA(ls_commit_reported).

    IF ls_commit_failed IS NOT INITIAL.

      LOOP AT ls_commit_reported-zrbcbillcons
        ASSIGNING FIELD-SYMBOL(<ls_commit_reported>).

        IF <ls_commit_reported>-%msg IS BOUND.
          add_log(
            iv_text =
              <ls_commit_reported>-%msg->if_message~get_text( )
            iv_severity =
              if_bali_constants=>c_severity_error
          ).
        ENDIF.

      ENDLOOP.

      ROLLBACK ENTITIES.
      rv_successful = abap_false.

    ENDIF.

  ENDMETHOD.


  METHOD process_cancellation_pairs.

    LOOP AT it_cancellation_pairs INTO DATA(ls_pair).

*--------------------------------------------------------------------*
* Unmatched cancellation: set its monitor record to ERROR by using the
* existing FinishProcessing action with an unsuccessful result.
*--------------------------------------------------------------------*
      IF ls_pair-is_matched = abap_false.

        SELECT SINGLE consolidation_uuid
          FROM zbc_billcons
          WHERE source_billing_document =
                  @ls_pair-cancellation_document
          INTO @DATA(lv_error_uuid).

        IF sy-subrc <> 0.
          add_log(
            iv_text =
              |Monitor record missing for cancellation { ls_pair-cancellation_document }|
            iv_severity =
              if_bali_constants=>c_severity_error
          ).
          CONTINUE.
        ENDIF.

        DATA lt_error_requests
          TYPE TABLE FOR ACTION IMPORT
            zr_bcbillcons~finishprocessing.

        lt_error_requests = VALUE #(
          (
            consolidationuuid = lv_error_uuid
            %is_draft = if_abap_behv=>mk-off
            %param = VALUE #(
              issuccessful = abap_false
              remarks = ls_pair-error_message
            )
          )
        ).

        MODIFY ENTITIES OF zr_bcbillcons
          ENTITY zrbcbillcons
          EXECUTE finishprocessing
          FROM lt_error_requests
          FAILED DATA(ls_error_failed)
          REPORTED DATA(ls_error_reported).

        IF ls_error_failed IS NOT INITIAL.
          ROLLBACK ENTITIES.
          add_log(
            iv_text =
              |Unable to set cancellation { ls_pair-cancellation_document } to ERROR|
            iv_severity =
              if_bali_constants=>c_severity_error
          ).
          CONTINUE.
        ENDIF.

        COMMIT ENTITIES
          RESPONSE OF zr_bcbillcons
          FAILED DATA(ls_error_commit_failed)
          REPORTED DATA(ls_error_commit_reported).

        IF ls_error_commit_failed IS NOT INITIAL.
          ROLLBACK ENTITIES.
          add_log(
            iv_text =
              |Unable to save ERROR for cancellation { ls_pair-cancellation_document }|
            iv_severity =
              if_bali_constants=>c_severity_error
          ).
        ENDIF.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------------*
* Matched pair: retrieve both active monitor UUIDs.
*--------------------------------------------------------------------*
      SELECT
        consolidation_uuid,
        source_billing_document
        FROM zbc_billcons
        WHERE source_billing_document =
                @ls_pair-cancellation_document
           OR source_billing_document =
                @ls_pair-original_document
        INTO TABLE @DATA(lt_pair_records).

      IF lines( lt_pair_records ) <> 2.
        DATA(lv_pair_error_set) = mark_monitor_error(
          iv_billing_document =
            ls_pair-cancellation_document
          iv_error_message =
            'CANCELLATION_MONITOR_PAIR_INCOMPLETE'
        ).

        add_log(
          iv_text =
            |Monitor pair incomplete: cancellation { ls_pair-cancellation_document }, original { ls_pair-original_document }|
          iv_severity =
            if_bali_constants=>c_severity_error
        ).
        CONTINUE.
      ENDIF.

      DATA lt_cancel_requests
        TYPE TABLE FOR ACTION IMPORT
          zr_bcbillcons~markcancelled.

      lt_cancel_requests = VALUE #(
        FOR ls_pair_record IN lt_pair_records
        (
          consolidationuuid =
            ls_pair_record-consolidation_uuid
          %is_draft =
            if_abap_behv=>mk-off
        )
      ).

*--------------------------------------------------------------------*
* Both records are changed within the same RAP transaction.
*--------------------------------------------------------------------*
      MODIFY ENTITIES OF zr_bcbillcons
        ENTITY zrbcbillcons
        EXECUTE markcancelled
        FROM lt_cancel_requests
        FAILED DATA(ls_cancel_failed)
        REPORTED DATA(ls_cancel_reported).

      IF ls_cancel_failed IS NOT INITIAL.
        ROLLBACK ENTITIES.

        lv_pair_error_set = mark_monitor_error(
          iv_billing_document =
            ls_pair-cancellation_document
          iv_error_message =
            'CANCELLATION_PAIR_UPDATE_FAILED'
        ).

        add_log(
          iv_text =
            |Unable to cancel pair { ls_pair-cancellation_document } / { ls_pair-original_document }|
          iv_severity =
            if_bali_constants=>c_severity_error
        ).
        CONTINUE.
      ENDIF.

      COMMIT ENTITIES
        RESPONSE OF zr_bcbillcons
        FAILED DATA(ls_cancel_commit_failed)
        REPORTED DATA(ls_cancel_commit_reported).

      IF ls_cancel_commit_failed IS NOT INITIAL.
        ROLLBACK ENTITIES.

        lv_pair_error_set = mark_monitor_error(
          iv_billing_document =
            ls_pair-cancellation_document
          iv_error_message =
            'CANCELLATION_PAIR_SAVE_FAILED'
        ).

        add_log(
          iv_text =
            |Unable to save cancelled pair { ls_pair-cancellation_document } / { ls_pair-original_document }|
          iv_severity =
            if_bali_constants=>c_severity_error
        ).
        CONTINUE.
      ENDIF.

      add_message(
        iv_message_number = '038'
        iv_variable_1 = |{ ls_pair-cancellation_document }|
        iv_variable_2 = |{ ls_pair-original_document }|
      ).

    ENDLOOP.

  ENDMETHOD.


  METHOD mark_monitor_error.

    rv_successful = abap_false.

    SELECT SINGLE consolidation_uuid
      FROM zbc_billcons
      WHERE source_billing_document = @iv_billing_document
      INTO @DATA(lv_consolidation_uuid).

    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    DATA lt_error_requests
      TYPE TABLE FOR ACTION IMPORT
        zr_bcbillcons~finishprocessing.

    lt_error_requests = VALUE #(
      (
        consolidationuuid = lv_consolidation_uuid
        %is_draft = if_abap_behv=>mk-off
        %param = VALUE #(
          issuccessful = abap_false
          remarks = iv_error_message
        )
      )
    ).

    MODIFY ENTITIES OF zr_bcbillcons
      ENTITY zrbcbillcons
      EXECUTE finishprocessing
      FROM lt_error_requests
      FAILED DATA(ls_action_failed)
      REPORTED DATA(ls_action_reported).

    IF ls_action_failed IS NOT INITIAL.
      ROLLBACK ENTITIES.
      RETURN.
    ENDIF.

    COMMIT ENTITIES
      RESPONSE OF zr_bcbillcons
      FAILED DATA(ls_commit_failed)
      REPORTED DATA(ls_commit_reported).

    IF ls_commit_failed IS NOT INITIAL.
      ROLLBACK ENTITIES.
      RETURN.
    ENDIF.

    rv_successful = abap_true.

  ENDMETHOD.
ENDCLASS.
