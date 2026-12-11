CLASS lhc_zr_bcbillcons DEFINITION
  INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_instance_features
      FOR INSTANCE FEATURES
      IMPORTING
                keys   REQUEST requested_features
                  FOR zrbcbillcons
      RESULT    result.

    METHODS resettoready
      FOR MODIFY
      IMPORTING
                keys   FOR ACTION zrbcbillcons~resettoready
      RESULT    result.

    METHODS get_global_authorizations
      FOR GLOBAL AUTHORIZATION
      IMPORTING
      REQUEST requested_authorizations
      FOR zrbcbillcons
      RESULT result.

    METHODS setinitialvalues
      FOR DETERMINE ON MODIFY
      IMPORTING
        keys FOR zrbcbillcons~setinitialvalues.

    METHODS validatesourcedocument
      FOR VALIDATE ON SAVE
      IMPORTING
        keys FOR zrbcbillcons~validatesourcedocument.

    METHODS startprocessing
      FOR MODIFY
      IMPORTING
                keys   FOR ACTION zrbcbillcons~startprocessing
      RESULT    result.

    METHODS finishprocessing
      FOR MODIFY
      IMPORTING
                keys   FOR ACTION zrbcbillcons~finishprocessing
      RESULT    result.

    METHODS checkdeletedbdr
      FOR MODIFY
      IMPORTING
                keys   FOR ACTION zrbcbillcons~checkdeletedbdr
      RESULT    result.

    METHODS checkbillingdocument
      FOR MODIFY
      IMPORTING
                keys   FOR ACTION zrbcbillcons~checkbillingdocument
      RESULT    result.

    METHODS markcancelled
      FOR MODIFY
      IMPORTING
                keys   FOR ACTION zrbcbillcons~markcancelled
      RESULT    result.

ENDCLASS.


CLASS lhc_zr_bcbillcons IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD checkbillingdocument.

    DATA:
      lv_bdr_number
        TYPE zbc_billcons-billing_document_request,
      lv_billing_document
        TYPE zbc_billcons-consolidated_billing_doc,
      lv_timestamp
        TYPE timestampl,
      lt_checked_bdrs
        TYPE SORTED TABLE OF
          zbc_billcons-billing_document_request
          WITH UNIQUE KEY table_line,
      lt_records_to_update
        TYPE TABLE FOR UPDATE zr_bcbillcons.

* Read the selected records
    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      FIELDS (
        billingdocumentrequest
        consolidatedbillingdoc
        processingstatus
      )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_selected_records)
      FAILED DATA(lt_read_failed)
      REPORTED DATA(lt_read_reported).

    APPEND LINES OF lt_read_failed-zrbcbillcons
      TO failed-zrbcbillcons.
    APPEND LINES OF lt_read_reported-zrbcbillcons
      TO reported-zrbcbillcons.

    LOOP AT lt_selected_records INTO DATA(ls_selected_record).

      CLEAR:
        lv_billing_document,
        lt_records_to_update.

      lv_bdr_number =
        ls_selected_record-billingdocumentrequest.

* This action updates active records, not drafts
      IF ls_selected_record-%is_draft <> if_abap_behv=>mk-off.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '012'
            v1       = 'ACTIVE_RECORD_REQUIRED'
            severity = if_abap_behv_message=>severity-error
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

      IF lv_bdr_number IS INITIAL.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '008'
            severity = if_abap_behv_message=>severity-error
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

      IF ls_selected_record-consolidatedbillingdoc IS NOT INITIAL.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '018'
            v1       = lv_bdr_number
            severity = if_abap_behv_message=>severity-information
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

      IF ls_selected_record-processingstatus <> 'BDR_CREATE'.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '013'
            v1       = 'BDR_CREATE'
            v2       = lv_bdr_number
            severity = if_abap_behv_message=>severity-error
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

* Check each BDR once per action request
      INSERT lv_bdr_number INTO TABLE lt_checked_bdrs.
      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.

* Read all source documents for this BDR for the safety check
      SELECT
        FROM zbc_billcons
        FIELDS
          consolidation_uuid,
          source_billing_document,
          consolidated_billing_doc,
          processing_status
        WHERE billing_document_request = @lv_bdr_number
        INTO TABLE @DATA(lt_related_records).

      IF lt_related_records IS INITIAL.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '019'
            v1       = lv_bdr_number
            severity = if_abap_behv_message=>severity-warning
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

* Correct lookup: invoice items reference the BDR.
* DISTINCT turns several items of one invoice into one result.
      SELECT
     FROM i_billingdocumentitembasic
     WITH PRIVILEGED ACCESS
     FIELDS DISTINCT
       billingdocument
     WHERE referencesddocument = @lv_bdr_number
       AND billingdocument <> @space
       AND billingdocument <> @lv_bdr_number
     INTO TABLE @DATA(lt_invoice_candidates).

* Remove any auxiliary source documents from the candidates
      LOOP AT lt_related_records INTO DATA(ls_related_record).
        DELETE lt_invoice_candidates
          WHERE billingdocument =
            ls_related_record-source_billing_document.
      ENDLOOP.

      IF lt_invoice_candidates IS INITIAL.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '006'
            v1       = lv_bdr_number
            severity = if_abap_behv_message=>severity-information
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

* Never choose an arbitrary invoice when several match
      IF lines( lt_invoice_candidates ) <> 1.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '012'
            v1       = 'MULTIPLE_INVOICES_FOR_BDR'
            severity = if_abap_behv_message=>severity-error
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.
      ENDIF.

      lv_billing_document =
        lt_invoice_candidates[ 1 ]-billingdocument.

      GET TIME STAMP FIELD lv_timestamp.

* Preserve existing invoices and records in other processing states
      LOOP AT lt_related_records INTO ls_related_record
        WHERE consolidated_billing_doc IS INITIAL
          AND processing_status = 'BDR_CREATE'.

        APPEND VALUE #(
          %key-consolidationuuid =
            ls_related_record-consolidation_uuid
          %is_draft =
            if_abap_behv=>mk-off
          consolidatedbillingdoc =
            lv_billing_document
          processingstatus =
            'FINAL_BILL'
          remarks =
            ''
          processingcompletedat =
            lv_timestamp
          %control-consolidatedbillingdoc =
            if_abap_behv=>mk-on
          %control-processingstatus =
            if_abap_behv=>mk-on
          %control-remarks =
            if_abap_behv=>mk-on
          %control-processingcompletedat =
            if_abap_behv=>mk-on
        ) TO lt_records_to_update.

      ENDLOOP.

      IF lt_records_to_update IS INITIAL.
        CONTINUE.
      ENDIF.

      MODIFY ENTITIES OF zr_bcbillcons
        IN LOCAL MODE
        ENTITY zrbcbillcons
        UPDATE FROM lt_records_to_update
        FAILED DATA(lt_update_failed)
        REPORTED DATA(lt_update_reported).

      APPEND LINES OF lt_update_failed-zrbcbillcons
        TO failed-zrbcbillcons.
      APPEND LINES OF lt_update_reported-zrbcbillcons
        TO reported-zrbcbillcons.

      IF lt_update_failed-zrbcbillcons IS INITIAL.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '005'
            v1       = lv_billing_document
            severity = if_abap_behv_message=>severity-success
          )
        ) TO reported-zrbcbillcons.

      ENDIF.

    ENDLOOP.

* Return refreshed selected instances
    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_result_records)
      FAILED DATA(lt_result_failed)
      REPORTED DATA(lt_result_reported).

    APPEND LINES OF lt_result_failed-zrbcbillcons
      TO failed-zrbcbillcons.
    APPEND LINES OF lt_result_reported-zrbcbillcons
      TO reported-zrbcbillcons.

    result = VALUE #(
      FOR ls_result_record IN lt_result_records
      (
        %tky   = ls_result_record-%tky
        %param = ls_result_record
      )
    ).

  ENDMETHOD.


  METHOD get_instance_features.

    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      FIELDS (
        processingstatus
        billingdocumentrequest
        consolidatedbillingdoc
      )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_records)
      FAILED DATA(lt_failed)
      REPORTED DATA(lt_reported).

    LOOP AT lt_records INTO DATA(ls_record).

      DATA(lv_reset_feature) =
        if_abap_behv=>fc-o-disabled.

      DATA(lv_deleted_bdr_feature) =
        if_abap_behv=>fc-o-disabled.

      DATA(lv_billing_document_feature) =
        if_abap_behv=>fc-o-disabled.

      DATA(lv_cancel_feature) =
        if_abap_behv=>fc-o-disabled.

*--------------------------------------------------------------*
* ResetToReady
*--------------------------------------------------------------*
      IF ls_record-processingstatus = 'ERROR'.

        lv_reset_feature =
          if_abap_behv=>fc-o-enabled.

      ENDIF.

*--------------------------------------------------------------*
* CheckDeletedBDR and CheckBillingDocument
*--------------------------------------------------------------*
      IF ls_record-processingstatus = 'BDR_CREATE'
         AND ls_record-billingdocumentrequest IS NOT INITIAL
         AND ls_record-consolidatedbillingdoc IS INITIAL.

        lv_deleted_bdr_feature =
          if_abap_behv=>fc-o-enabled.

        lv_billing_document_feature =
          if_abap_behv=>fc-o-enabled.

      ENDIF.

*--------------------------------------------------------------*
* MarkCancelled
*
* Allowed only before creation of a BDR or final invoice.
* It is enabled for READY and ERROR records.
*--------------------------------------------------------------*
      IF ( ls_record-processingstatus = 'READY'
           OR ls_record-processingstatus = 'ERROR' )
         AND ls_record-billingdocumentrequest IS INITIAL
         AND ls_record-consolidatedbillingdoc IS INITIAL.

        lv_cancel_feature =
          if_abap_behv=>fc-o-enabled.

      ENDIF.

      APPEND VALUE #(
        %tky = ls_record-%tky

        %features-%action-resettoready =
          lv_reset_feature

        %features-%action-checkdeletedbdr =
          lv_deleted_bdr_feature

        %features-%action-checkbillingdocument =
          lv_billing_document_feature

        %features-%action-markcancelled =
          lv_cancel_feature
      ) TO result.

    ENDLOOP.

  ENDMETHOD.
  METHOD markcancelled.

    DATA:
      lv_completed_at TYPE timestampl,
      lv_remarks      TYPE zbc_billcons-remarks.

*--------------------------------------------------------------*
* 1. Read selected monitor records
*--------------------------------------------------------------*
    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      FIELDS (
        consolidationuuid
        sourcebillingdocument
        sourcebillingnetamount
        processingstatus
        billingdocumentrequest
        consolidatedbillingdoc
      )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_records)
      FAILED DATA(lt_read_failed)
      REPORTED DATA(lt_read_reported).

    APPEND LINES OF lt_read_failed-zrbcbillcons
      TO failed-zrbcbillcons.

    APPEND LINES OF lt_read_reported-zrbcbillcons
      TO reported-zrbcbillcons.

    GET TIME STAMP FIELD lv_completed_at.

*--------------------------------------------------------------*
* 2. Validate and update every selected record
*--------------------------------------------------------------*
    LOOP AT lt_records INTO DATA(ls_record).

*--------------------------------------------------------------*
* Already cancelled: action is idempotent
*--------------------------------------------------------------*
      IF ls_record-processingstatus = 'CANCELLED'.

        APPEND VALUE #(
          %tky = ls_record-%tky
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-information
            text     =
              |Document { ls_record-sourcebillingdocument } | &&
              |is already cancelled|
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------*
* Do not cancel a record currently being processed
*--------------------------------------------------------------*
      IF ls_record-processingstatus = 'IN_PROCESS'.

        APPEND VALUE #(
          %tky = ls_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_record-%tky
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     =
              |Document { ls_record-sourcebillingdocument } | &&
              |is currently being processed|
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------*
* Do not cancel a record that already belongs to a BDR
*--------------------------------------------------------------*
      IF ls_record-billingdocumentrequest IS NOT INITIAL.

        APPEND VALUE #(
          %tky = ls_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_record-%tky
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     =
              |Document { ls_record-sourcebillingdocument } | &&
              |already belongs to BDR | &&
              |{ ls_record-billingdocumentrequest }|
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------*
* Do not cancel a record that already belongs to a final invoice
*--------------------------------------------------------------*
      IF ls_record-consolidatedbillingdoc IS NOT INITIAL.

        APPEND VALUE #(
          %tky = ls_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_record-%tky
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     =
              |Document { ls_record-sourcebillingdocument } | &&
              |already belongs to final invoice | &&
              |{ ls_record-consolidatedbillingdoc }|
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------*
* Only READY and ERROR records may be cancelled
*--------------------------------------------------------------*
      IF ls_record-processingstatus <> 'READY'
         AND ls_record-processingstatus <> 'ERROR'.

        APPEND VALUE #(
          %tky = ls_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_record-%tky
          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     =
              |Document { ls_record-sourcebillingdocument } | &&
              |cannot be cancelled from status | &&
              |{ ls_record-processingstatus }|
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------*
* 3. Build the cancellation remark
*
* Negative value = auxiliary cancellation document.
* Positive value = matching original sales document.
*--------------------------------------------------------------*
      IF ls_record-sourcebillingnetamount < 0.

        lv_remarks =
          |Cancellation document | &&
          |{ ls_record-sourcebillingdocument } excluded from BDR|.

      ELSE.

        lv_remarks =
          |Original document | &&
          |{ ls_record-sourcebillingdocument } matched with | &&
          |an auxiliary cancellation document and excluded from BDR|.

      ENDIF.

*--------------------------------------------------------------*
* 4. Set monitor status to CANCELLED
*--------------------------------------------------------------*
      MODIFY ENTITIES OF zr_bcbillcons
        IN LOCAL MODE
        ENTITY zrbcbillcons
        UPDATE FIELDS (
          processingstatus
          remarks
          processingstartedat
          processingcompletedat
        )
        WITH VALUE #(
          (
            %tky = ls_record-%tky

            processingstatus =
              'CANCELLED'

            remarks =
              lv_remarks

            processingstartedat =
              VALUE #( )

            processingcompletedat =
              lv_completed_at
          )
        )
        FAILED DATA(lt_update_failed)
        REPORTED DATA(lt_update_reported).

      APPEND LINES OF lt_update_failed-zrbcbillcons
        TO failed-zrbcbillcons.

      APPEND LINES OF lt_update_reported-zrbcbillcons
        TO reported-zrbcbillcons.

      IF lt_update_failed-zrbcbillcons IS NOT INITIAL.
        CONTINUE.
      ENDIF.

      APPEND VALUE #(
        %tky = ls_record-%tky
        %msg = new_message_with_text(
          severity = if_abap_behv_message=>severity-success
          text     =
            |Document { ls_record-sourcebillingdocument } | &&
            |was marked as cancelled|
        )
      ) TO reported-zrbcbillcons.

    ENDLOOP.

*--------------------------------------------------------------*
* 5. Return refreshed records
*--------------------------------------------------------------*
    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_updated_records).

    result = VALUE #(
      FOR ls_updated_record IN lt_updated_records
      (
        %tky   = ls_updated_record-%tky
        %param = ls_updated_record
      )
    ).

  ENDMETHOD.

  METHOD startprocessing.

    DATA job_name  TYPE cl_apj_rt_api=>ty_jobname.
    DATA job_count TYPE cl_apj_rt_api=>ty_jobcount.

    TRY.

        cl_apj_rt_api=>get_job_runtime_info(
          IMPORTING
            ev_jobname  = job_name
            ev_jobcount = job_count
        ).

      CATCH cx_apj_rt.
        CLEAR:
          job_name,
          job_count.
    ENDTRY.

    GET TIME STAMP FIELD DATA(processing_timestamp).

    READ ENTITIES OF zr_bcbillcons IN LOCAL MODE
      ENTITY zrbcbillcons
        FIELDS (
          processingstatus )
        WITH CORRESPONDING #( keys )
      RESULT DATA(control_records).

    MODIFY ENTITIES OF zr_bcbillcons IN LOCAL MODE
      ENTITY zrbcbillcons
        UPDATE FIELDS (
          processingstatus
          applicationjobname
          applicationjobrunid
          processingstartedat
          remarks )
        WITH VALUE #(
          FOR control_record IN control_records
          WHERE ( processingstatus = 'READY' )
          (
            %tky                 = control_record-%tky
            processingstatus     = 'IN_PROCESS'
            applicationjobname   = job_name
            applicationjobrunid  = job_count
            processingstartedat  = processing_timestamp
            remarks              = ''
          )
        )
      FAILED DATA(update_failed)
      REPORTED DATA(update_reported).

    failed   = CORRESPONDING #( DEEP update_failed ).
    reported = CORRESPONDING #( DEEP update_reported ).

    READ ENTITIES OF zr_bcbillcons IN LOCAL MODE
      ENTITY zrbcbillcons
        ALL FIELDS
        WITH CORRESPONDING #( keys )
      RESULT DATA(updated_records).

    result = VALUE #(
      FOR updated_record IN updated_records
      (
        %tky   = updated_record-%tky
        %param = updated_record
      )
    ).

  ENDMETHOD.

  METHOD validatesourcedocument.

    READ ENTITIES OF zr_bcbillcons IN LOCAL MODE
      ENTITY zrbcbillcons
        FIELDS ( sourcebillingdocument )
        WITH CORRESPONDING #( keys )
      RESULT DATA(control_records).

    LOOP AT control_records INTO DATA(control_record).

      SELECT SINGLE
        FROM zbc_billcons
        FIELDS consolidation_uuid
        WHERE source_billing_document =
              @control_record-sourcebillingdocument
        INTO @DATA(existing_uuid).

      IF sy-subrc = 0.

        APPEND VALUE #(
          %tky = control_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = control_record-%tky

          %element-sourcebillingdocument =
            if_abap_behv=>mk-on

          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = 'Source billing document already exists'
          )
        ) TO reported-zrbcbillcons.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD setinitialvalues.

    MODIFY ENTITIES OF zr_bcbillcons IN LOCAL MODE
      ENTITY zrbcbillcons
        UPDATE FIELDS (
          processingstatus
          retrycount )
        WITH VALUE #(
          FOR key IN keys
          (
            %tky             = key-%tky
            processingstatus = 'READY'
            retrycount       = 0
          )
        )
      REPORTED DATA(update_reported).

    reported = CORRESPONDING #( DEEP update_reported ).

  ENDMETHOD.

  METHOD finishprocessing.

* Set completion information for successful and failed API calls
    DATA lv_timestamp TYPE timestampl.

    GET TIME STAMP FIELD lv_timestamp.

    LOOP AT keys INTO DATA(ls_key).

      DATA:
        lv_processing_status
          TYPE zbc_billcons-processing_status,
        lv_bdr_number
          TYPE zbc_billcons-billing_document_request,
        lv_remarks
          TYPE zbc_billcons-remarks.

      CLEAR:
        lv_processing_status,
        lv_bdr_number,
        lv_remarks.

* A successful result stores the generated BDR number
      IF ls_key-%param-issuccessful = abap_true.

        lv_processing_status = 'BDR_CREATE'.

        lv_bdr_number =
          ls_key-%param-billingdocumentrequest.

* Status description and BDR number already communicate success.
* Do not persist a translated success sentence.
        CLEAR lv_remarks.

* A failed result stores only technical error information
      ELSE.

        lv_processing_status = 'ERROR'.
        CLEAR lv_bdr_number.

        IF ls_key-%param-remarks IS INITIAL.

          lv_remarks =
            'BDR_CREATION_FAILED'.

        ELSE.

          lv_remarks =
            ls_key-%param-remarks.

        ENDIF.

      ENDIF.

* Update read-only processing fields in local behavior mode
      MODIFY ENTITIES OF zr_bcbillcons
        IN LOCAL MODE
        ENTITY zrbcbillcons
        UPDATE FIELDS (
          billingdocumentrequest
          processingstatus
          remarks
          processingcompletedat
        )
        WITH VALUE #(
          (
            %tky =
              ls_key-%tky
            billingdocumentrequest =
              lv_bdr_number
            processingstatus =
              lv_processing_status
            remarks =
              lv_remarks
            processingcompletedat =
              lv_timestamp
          )
        )
        FAILED DATA(ls_update_failed)
        REPORTED DATA(ls_update_reported).

      IF ls_update_failed-zrbcbillcons IS NOT INITIAL.

        APPEND LINES OF
          ls_update_failed-zrbcbillcons
          TO failed-zrbcbillcons.

        APPEND LINES OF
          ls_update_reported-zrbcbillcons
          TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

* Return the updated active instance
      READ ENTITIES OF zr_bcbillcons
        IN LOCAL MODE
        ENTITY zrbcbillcons
        ALL FIELDS
        WITH VALUE #(
          (
            %tky = ls_key-%tky
          )
        )
        RESULT DATA(lt_updated_records).

      IF line_exists(
           lt_updated_records[
             KEY id
             %tky = ls_key-%tky
           ]
         ).

        APPEND VALUE #(
          %tky =
            ls_key-%tky
          %param =
            lt_updated_records[
              KEY id
              %tky = ls_key-%tky
            ]
        ) TO result.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.
  METHOD checkdeletedbdr.

    DATA:

      lv_bdr_number

        TYPE zbc_billcons-billing_document_request,

      lv_existing_bdr

        TYPE zbc_billcons-billing_document_request,

      lv_deleted_remarks

        TYPE zbc_billcons-remarks,

      lv_record_count_text

        TYPE symsgv,

      lt_checked_bdrs

        TYPE SORTED TABLE OF

          zbc_billcons-billing_document_request

          WITH UNIQUE KEY table_line,

      lt_related_uuids

        TYPE STANDARD TABLE OF

          zbc_billcons-consolidation_uuid

          WITH EMPTY KEY,

      lt_records_to_update

        TYPE TABLE FOR UPDATE zr_bcbillcons.


*--------------------------------------------------------------------*
* Read the records selected by the user
*--------------------------------------------------------------------*

    READ ENTITIES OF zr_bcbillcons

      IN LOCAL MODE

      ENTITY zrbcbillcons

      FIELDS (

        consolidationuuid

        billingdocumentrequest

        consolidatedbillingdoc

        processingstatus

      )

      WITH CORRESPONDING #( keys )

      RESULT DATA(lt_selected_records)

      FAILED DATA(lt_read_failed)

      REPORTED DATA(lt_read_reported).


*--------------------------------------------------------------------*
* Return read errors and messages
*--------------------------------------------------------------------*

    APPEND LINES OF

      lt_read_failed-zrbcbillcons

      TO failed-zrbcbillcons.


    APPEND LINES OF

      lt_read_reported-zrbcbillcons

      TO reported-zrbcbillcons.


*--------------------------------------------------------------------*
* Process each selected record
*--------------------------------------------------------------------*

    LOOP AT lt_selected_records

      INTO DATA(ls_selected_record).


      CLEAR:

        lv_bdr_number,

        lv_existing_bdr,

        lv_deleted_remarks,

        lv_record_count_text,

        lt_related_uuids,

        lt_records_to_update.


      lv_bdr_number =

        ls_selected_record-billingdocumentrequest.


*--------------------------------------------------------------------*
* Mandatory protection:
* Never execute the existence check with an empty BDR number
*--------------------------------------------------------------------*

      IF lv_bdr_number IS INITIAL.


        APPEND VALUE #(

          %tky =

            ls_selected_record-%tky

          %msg =

            new_message(

              id =

                'ZBC_BILL_CONS'

              number =

                '008'

              severity =

                if_abap_behv_message=>severity-error

            )

        ) TO reported-zrbcbillcons.


        CONTINUE.


      ENDIF.


*--------------------------------------------------------------------*
* The action is valid only for records whose BDR was created
*
* Important:
* The correct technical status is BDR_CREATED, not BDR_CREATE.
*--------------------------------------------------------------------*

      IF ls_selected_record-processingstatus <> 'BDR_CREATE'.


        APPEND VALUE #(

          %tky =

            ls_selected_record-%tky

          %msg =

            new_message(

              id =

                'ZBC_BILL_CONS'

              number =

                '013'

              severity =

                if_abap_behv_message=>severity-error

              v1 =

                'BDR_CREATE'

              v2 =

                lv_bdr_number

            )

        ) TO reported-zrbcbillcons.


        CONTINUE.


      ENDIF.


*--------------------------------------------------------------------*
* Do not reopen records that already have a final billing document
*--------------------------------------------------------------------*

      IF ls_selected_record-consolidatedbillingdoc

           IS NOT INITIAL.


        APPEND VALUE #(

          %tky =

            ls_selected_record-%tky

          %msg =

            new_message(

              id =

                'ZBC_BILL_CONS'

              number =

                '018'

              severity =

                if_abap_behv_message=>severity-error

              v1 =

                lv_bdr_number

            )

        ) TO reported-zrbcbillcons.


        CONTINUE.


      ENDIF.


*--------------------------------------------------------------------*
* Check each BDR only once when multiple related rows are selected
*--------------------------------------------------------------------*

      INSERT lv_bdr_number

        INTO TABLE lt_checked_bdrs.


      IF sy-subrc <> 0.

        CONTINUE.

      ENDIF.


*--------------------------------------------------------------------*
* Check whether the BDR still exists in SAP
*--------------------------------------------------------------------*

      CLEAR lv_existing_bdr.


      SELECT SINGLE

        FROM i_billingdocumentrequest

        WITH PRIVILEGED ACCESS

        FIELDS

          billingdocumentrequest

        WHERE billingdocumentrequest =

                @lv_bdr_number

        INTO @lv_existing_bdr.


*--------------------------------------------------------------------*
* BDR found:
* Do not modify any control records
*--------------------------------------------------------------------*

      IF sy-subrc = 0.


        APPEND VALUE #(

          %tky =

            ls_selected_record-%tky

          %msg =

            new_message(

              id =

                'ZBC_BILL_CONS'

              number =

                '004'

              severity =

                if_abap_behv_message=>severity-information

              v1 =

                lv_bdr_number

            )

        ) TO reported-zrbcbillcons.


        CONTINUE.


      ENDIF.


*--------------------------------------------------------------------*
* The BDR was not found.
*
* Find every active control record associated with the deleted BDR.
*
* The explicit non-empty condition prevents an empty BDR from
* matching every control record whose BDR field is empty.
*--------------------------------------------------------------------*

      SELECT

        FROM zbc_billcons

        FIELDS

          consolidation_uuid

        WHERE billing_document_request =

                @lv_bdr_number

          AND billing_document_request <>

                @space

          AND consolidated_billing_doc =

                @space

        INTO TABLE @lt_related_uuids.


*--------------------------------------------------------------------*
* No related records were found
*--------------------------------------------------------------------*

      IF lt_related_uuids IS INITIAL.


        APPEND VALUE #(

          %tky =

            ls_selected_record-%tky

          %msg =

            new_message(

              id =

                'ZBC_BILL_CONS'

              number =

                '019'

              severity =

                if_abap_behv_message=>severity-warning

              v1 =

                lv_bdr_number

            )

        ) TO reported-zrbcbillcons.


        CONTINUE.


      ENDIF.


*--------------------------------------------------------------------*
* Build the translated remark that will be saved on every related row
*--------------------------------------------------------------------*

      MESSAGE s003(zbc_bill_cons)

        WITH lv_bdr_number

        INTO lv_deleted_remarks.


*--------------------------------------------------------------------*
* Prepare updates for all active records belonging to the deleted BDR
*--------------------------------------------------------------------*

      LOOP AT lt_related_uuids

        INTO DATA(lv_related_uuid).


        APPEND VALUE #(

          %key-consolidationuuid =

            lv_related_uuid

          %is_draft =

            if_abap_behv=>mk-off

          processingstatus =

            'READY'

          billingdocumentrequest =

            ''

          consolidatedbillingdoc =

            ''

          remarks =

            lv_deleted_remarks

          applicationjobname =

            ''

          applicationjobrunid =

            ''

          processingstartedat =

            VALUE #( )

          processingcompletedat =

            VALUE #( )

          %control-processingstatus =

            if_abap_behv=>mk-on

          %control-billingdocumentrequest =

            if_abap_behv=>mk-on

          %control-consolidatedbillingdoc =

            if_abap_behv=>mk-on

          %control-remarks =

            if_abap_behv=>mk-on

          %control-applicationjobname =

            if_abap_behv=>mk-on

          %control-applicationjobrunid =

            if_abap_behv=>mk-on

          %control-processingstartedat =

            if_abap_behv=>mk-on

          %control-processingcompletedat =

            if_abap_behv=>mk-on

        ) TO lt_records_to_update.


      ENDLOOP.


*--------------------------------------------------------------------*
* Reset every control record belonging to the deleted BDR
*--------------------------------------------------------------------*

      MODIFY ENTITIES OF zr_bcbillcons

        IN LOCAL MODE

        ENTITY zrbcbillcons

        UPDATE FROM lt_records_to_update

        FAILED DATA(lt_update_failed)

        REPORTED DATA(lt_update_reported).


*--------------------------------------------------------------------*
* Return RAP update errors and messages
*--------------------------------------------------------------------*

      APPEND LINES OF

        lt_update_failed-zrbcbillcons

        TO failed-zrbcbillcons.


      APPEND LINES OF

        lt_update_reported-zrbcbillcons

        TO reported-zrbcbillcons.


*--------------------------------------------------------------------*
* Report success only when RAP accepted all related updates
*--------------------------------------------------------------------*

      IF lt_update_failed-zrbcbillcons IS INITIAL.


        lv_record_count_text =

          lines( lt_related_uuids ).


        APPEND VALUE #(

          %tky =

            ls_selected_record-%tky

          %msg =

            new_message(

              id =

                'ZBC_BILL_CONS'

              number =

                '020'

              severity =

                if_abap_behv_message=>severity-success

              v1 =

                lv_bdr_number

              v2 =

                lv_record_count_text

            )

        ) TO reported-zrbcbillcons.


      ENDIF.


    ENDLOOP.


*--------------------------------------------------------------------*
* Return the current state of the selected records
*--------------------------------------------------------------------*

    READ ENTITIES OF zr_bcbillcons

      IN LOCAL MODE

      ENTITY zrbcbillcons

      ALL FIELDS

      WITH CORRESPONDING #( keys )

      RESULT DATA(lt_result_records)

      FAILED DATA(lt_result_failed)

      REPORTED DATA(lt_result_reported).


*--------------------------------------------------------------------*
* Return any errors produced by the final read
*--------------------------------------------------------------------*

    APPEND LINES OF

      lt_result_failed-zrbcbillcons

      TO failed-zrbcbillcons.


    APPEND LINES OF

      lt_result_reported-zrbcbillcons

      TO reported-zrbcbillcons.


*--------------------------------------------------------------------*
* Populate the action result
*--------------------------------------------------------------------*

    result =

      VALUE #(

        FOR ls_result_record IN lt_result_records

        (

          %tky =

            ls_result_record-%tky

          %param =

            ls_result_record

        )

      ).


  ENDMETHOD.

  METHOD resettoready.

    TYPES:
      BEGIN OF ty_final_invoice,
        billingdocument TYPE i_billingdocumentbasic-billingdocument,
        factura_global  TYPE i_billingdocumentbasic-yys4205890facturagloba_bdh,
        periodicidad    TYPE i_billingdocumentbasic-yys4205890periodicidad_bdh,
        meses           TYPE i_billingdocumentbasic-yys4205890meses_bdh,
        ano             TYPE i_billingdocumentbasic-yys4205890ano_bdh,
      END OF ty_final_invoice.

    DATA:
      ls_final_invoice TYPE ty_final_invoice,
      lv_new_status    TYPE zbc_billcons-processing_status,
      lv_new_remark    TYPE zbc_billcons-remarks.

*--------------------------------------------------------------*
* 1. Read selected monitor records
*--------------------------------------------------------------*
    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_selected_records)
      FAILED DATA(lt_read_failed)
      REPORTED DATA(lt_read_reported).

    APPEND LINES OF lt_read_failed-zrbcbillcons
      TO failed-zrbcbillcons.

    APPEND LINES OF lt_read_reported-zrbcbillcons
      TO reported-zrbcbillcons.

*--------------------------------------------------------------*
* 2. Evaluate every selected record
*--------------------------------------------------------------*
    LOOP AT lt_selected_records
      INTO DATA(ls_selected_record).

*   Reset action is permitted only for ERROR records
      IF ls_selected_record-processingstatus <> 'ERROR'.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
        ) TO failed-zrbcbillcons.

        APPEND VALUE #(
          %tky = ls_selected_record-%tky
          %msg = new_message(
            id       = 'ZBC_BILL_CONS'
            number   = '021'
            v1       = ls_selected_record-processingstatus
            v2       = 'ERROR'
            severity = if_abap_behv_message=>severity-error
          )
        ) TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

      CLEAR:
        ls_final_invoice,
        lv_new_status,
        lv_new_remark.

*--------------------------------------------------------------*
* 3. Search for a final invoice referencing the BDR
*--------------------------------------------------------------*
      SELECT DISTINCT
             billingdocument
        FROM i_billingdocumentitembasic
               WITH PRIVILEGED ACCESS
        WHERE referencesddocument =
                @ls_selected_record-billingdocumentrequest
          AND referencesddocumentcategory = 'EBDR'
        ORDER BY billingdocument DESCENDING
        INTO TABLE @DATA(lt_final_documents)
        UP TO 1 ROWS.

      IF lt_final_documents IS NOT INITIAL.

        DATA(lv_final_document) =
          lt_final_documents[ 1 ]-billingdocument.

*--------------------------------------------------------------*
* 4. Read global header fields from the existing final invoice
*--------------------------------------------------------------*
        SELECT SINGLE
               billingdocument,
               yys4205890facturagloba_bdh AS factura_global,
               yys4205890periodicidad_bdh AS periodicidad,
               yys4205890meses_bdh        AS meses,
               yys4205890ano_bdh          AS ano
          FROM i_billingdocumentbasic
                 WITH PRIVILEGED ACCESS
          WHERE billingdocument = @lv_final_document
          INTO CORRESPONDING FIELDS OF @ls_final_invoice.

*--------------------------------------------------------------*
* 5. Determine the correct restart checkpoint
*--------------------------------------------------------------*
        IF sy-subrc = 0
           AND ls_final_invoice-factura_global = 'X'
           AND ls_final_invoice-periodicidad IS NOT INITIAL
           AND ls_final_invoice-meses        IS NOT INITIAL
           AND ls_final_invoice-ano          IS NOT INITIAL.

          lv_new_status = 'HEADER_UPDATED'.
          lv_new_remark =
            |Final invoice { lv_final_document }: | &&
            |global header updated; accounting posting pending|.

        ELSE.

          lv_new_status = 'FINAL_CREATED'.
          lv_new_remark =
            |Final invoice { lv_final_document } exists; | &&
            |global header update pending|.

        ENDIF.

      ELSEIF
        ls_selected_record-billingdocumentrequest IS NOT INITIAL.

        CLEAR lv_final_document.

        lv_new_status = 'BDR_CREATED'.
        lv_new_remark =
          |BDR { ls_selected_record-billingdocumentrequest } exists; | &&
          |final invoice creation pending|.

      ELSE.

        CLEAR lv_final_document.

        lv_new_status = 'READY'.
        lv_new_remark = 'Ready for processing'.

      ENDIF.

*--------------------------------------------------------------*
* 6. Update selected monitor record
*
* Do not clear BillingDocumentRequest.
* Populate ConsolidatedBillingDoc when the invoice was found.
*--------------------------------------------------------------*
      MODIFY ENTITIES OF zr_bcbillcons
        IN LOCAL MODE
        ENTITY zrbcbillcons
        UPDATE FIELDS (
          processingstatus
          remarks
          consolidatedbillingdoc
          processingstartedat
          processingcompletedat
          retrycount
        )
        WITH VALUE #(
          (
            %tky = ls_selected_record-%tky

            processingstatus =
              lv_new_status

            remarks =
              lv_new_remark

            consolidatedbillingdoc =
              COND #(
                WHEN lv_final_document IS NOT INITIAL
                  THEN lv_final_document
                ELSE
                  ls_selected_record-consolidatedbillingdoc
              )

            processingstartedat =
              VALUE #( )

            processingcompletedat =
              VALUE #( )

            retrycount =
              ls_selected_record-retrycount + 1
          )
        )
        FAILED DATA(lt_update_failed)
        REPORTED DATA(lt_update_reported).

      IF lt_update_failed-zrbcbillcons IS NOT INITIAL.

        APPEND LINES OF lt_update_failed-zrbcbillcons
          TO failed-zrbcbillcons.

        APPEND LINES OF lt_update_reported-zrbcbillcons
          TO reported-zrbcbillcons.

        CONTINUE.

      ENDIF.

      APPEND VALUE #(
        %tky = ls_selected_record-%tky
        %msg = new_message_with_text(
          severity = if_abap_behv_message=>severity-success
          text     = lv_new_remark
        )
      ) TO reported-zrbcbillcons.

    ENDLOOP.

*--------------------------------------------------------------*
* 7. Return refreshed records
*--------------------------------------------------------------*
    READ ENTITIES OF zr_bcbillcons
      IN LOCAL MODE
      ENTITY zrbcbillcons
      ALL FIELDS
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_updated_records).

    result = VALUE #(
      FOR ls_updated_record IN lt_updated_records
      (
        %tky   = ls_updated_record-%tky
        %param = ls_updated_record
      )
    ).

  ENDMETHOD.

ENDCLASS.
