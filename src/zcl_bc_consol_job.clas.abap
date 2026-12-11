CLASS zcl_bc_consol_job DEFINITION

  PUBLIC

  FINAL

  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_apj_dt_exec_object.

    INTERFACES if_apj_rt_exec_object.

    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.

    CONSTANTS:

      gc_parameter_billing_date   TYPE c LENGTH 8

        VALUE 'BILLDATE',

      gc_parameter_sucursal       TYPE c LENGTH 8

        VALUE 'SUCURSAL',

      gc_parameter_maxrec         TYPE c LENGTH 8

        VALUE 'MAXREC',

      gc_parameter_billing_type   TYPE c LENGTH 8

        VALUE 'BILLTYPE',


      gc_default_maxrec           TYPE i

        VALUE 100,

      gc_max_allowed_records      TYPE i

        VALUE 1000,

      gc_reference_logical_system TYPE string

        VALUE 'ZBCBDR100',

      gc_sales_document_type      TYPE string

        VALUE 'EO01',

      gc_item_category            TYPE string

        VALUE 'ED01',

      gc_bdr_type                 TYPE string

        VALUE 'BDR1',

      gc_distribution_channel     TYPE string

        VALUE '10',

      gc_division                 TYPE string

        VALUE '00',

      gc_condition_type           TYPE string

        VALUE 'PPR0',

      gc_token_path               TYPE string

        VALUE

          '/sap/opu/odata4/sap/api_billingdocumentrequest/srvd_a2x/sap/billingdocumentrequest/0001/',

      gc_comm_scenario            TYPE string

        VALUE 'ZCS_BDR_OUT',

      gc_comm_system              TYPE string

        VALUE 'ZBCBDR100',

      gc_outbound_service         TYPE string

        VALUE 'Z_OUT_SRV_BDR_REST',

      gc_action_path              TYPE string

        VALUE

          '/sap/opu/odata4/sap/api_billingdocumentrequest/srvd_a2x/sap/billingdocumentrequest/0001/BillingDocumentRequest/SAP__self.CreateFromExternalData'.


    TYPES:

      ty_sucursal_range     TYPE RANGE OF kunnr,

      ty_billing_type_range
          TYPE RANGE OF i_billingdocumentbasic-billingdocumenttype,

      BEGIN OF ty_pricing_element,

        condition_type        TYPE string,

        condition_rate_amount TYPE decfloat34,

        condition_currency    TYPE string,

      END OF ty_pricing_element,

      tt_pricing_elements TYPE STANDARD TABLE OF

        ty_pricing_element WITH EMPTY KEY,

      BEGIN OF ty_ready_record,

        consolidation_uuid

          TYPE zbc_billcons-consolidation_uuid,

        source_billing_document

          TYPE zbc_billcons-source_billing_document,

        source_billing_date

          TYPE zbc_billcons-source_billing_date,

        source_document_reference_id

          TYPE zbc_billcons-source_document_reference_id,

        source_billing_net_amount

          TYPE zbc_billcons-source_billing_net_amount,

        customer

          TYPE zbc_billcons-customer,

        sucursal

          TYPE zbc_billcons-sucursal,

        company_code

          TYPE zbc_billcons-company_code,

        transaction_currency

          TYPE zbc_billcons-transaction_currency,

      END OF ty_ready_record,

      tt_ready_records TYPE STANDARD TABLE OF ty_ready_record

        WITH EMPTY KEY,



      BEGIN OF ty_payment_condition,

        billing_document
                             TYPE i_billingdocumentprcgelmnt-billingdocument,

        condition_type
                             TYPE i_billingdocumentprcgelmnt-conditiontype,

        condition_amount
                             TYPE i_billingdocumentprcgelmnt-conditionamount,

        condition_currency
                             TYPE i_billingdocumentprcgelmnt-conditioncurrency,

      END OF ty_payment_condition,

      tt_payment_conditions
        TYPE STANDARD TABLE OF ty_payment_condition
        WITH EMPTY KEY,

      BEGIN OF ty_consolidated_payment,

        sucursal
                               TYPE zbc_billcons-sucursal,

        company_code
                               TYPE zbc_billcons-company_code,

        billing_date
                               TYPE zbc_billcons-source_billing_date,

        transaction_currency
                               TYPE zbc_billcons-transaction_currency,

        condition_type
                               TYPE i_billingdocumentprcgelmnt-conditiontype,

        condition_amount
                               TYPE i_billingdocumentprcgelmnt-conditionamount,

        condition_currency
                               TYPE i_billingdocumentprcgelmnt-conditioncurrency,

      END OF ty_consolidated_payment,

      tt_consolidated_payments
        TYPE STANDARD TABLE OF ty_consolidated_payment
        WITH EMPTY KEY,

      BEGIN OF ty_billing_item,

        billing_document        TYPE i_billingdocumentitem-billingdocument,

        billing_document_item   TYPE i_billingdocumentitem-billingdocumentitem,

        sales_organization      TYPE i_billingdocumentbasic-salesorganization,

        product                 TYPE i_billingdocumentitem-product,

        item_description        TYPE i_billingdocumentitem-billingdocumentitemtext,

        plant                   TYPE i_billingdocumentitem-plant,

        billing_quantity        TYPE i_billingdocumentitem-billingquantity,

        billing_quantity_unit   TYPE i_billingdocumentitem-billingquantityunit,

        net_amount              TYPE i_billingdocumentitem-netamount,

        transaction_currency    TYPE i_billingdocumentitem-transactioncurrency,

        condition_type          TYPE i_billingdocumentitemprcgelmnt-conditiontype,

        condition_rate_amount   TYPE i_billingdocumentitemprcgelmnt-conditionrateamount,

        condition_currency      TYPE i_billingdocumentitemprcgelmnt-conditioncurrency,

        condition_quantity      TYPE i_billingdocumentitemprcgelmnt-conditionquantity,

        condition_quantity_unit TYPE i_billingdocumentitemprcgelmnt-conditionquantityunit,

      END OF ty_billing_item,

      tt_billing_items TYPE STANDARD TABLE OF ty_billing_item

                         WITH EMPTY KEY,

      BEGIN OF ty_condensed_item,

        sucursal                    TYPE zbc_billcons-sucursal,

        company_code                TYPE zbc_billcons-company_code,

        source_billing_date         TYPE zbc_billcons-source_billing_date,

        transaction_currency        TYPE zbc_billcons-transaction_currency,

        sales_organization          TYPE i_billingdocumentbasic-salesorganization,

        product                     TYPE i_billingdocumentitem-product,

        item_description            TYPE i_billingdocumentitem-billingdocumentitemtext,

        plant                       TYPE i_billingdocumentitem-plant,

        billing_quantity_unit       TYPE i_billingdocumentitem-billingquantityunit,

        billing_quantity_unit_iso   TYPE i_unitofmeasure-unitofmeasureisocode,

        billing_quantity            TYPE i_billingdocumentitem-billingquantity,

        net_amount                  TYPE i_billingdocumentitem-netamount,

        condition_type              TYPE i_billingdocumentitemprcgelmnt-conditiontype,

        condition_rate_amount       TYPE i_billingdocumentitemprcgelmnt-conditionrateamount,

        condition_currency          TYPE i_billingdocumentitemprcgelmnt-conditioncurrency,

        condition_quantity          TYPE i_billingdocumentitemprcgelmnt-conditionquantity,

        condition_quantity_unit     TYPE i_billingdocumentitemprcgelmnt-conditionquantityunit,

        first_billing_document      TYPE i_billingdocumentitem-billingdocument,

        first_billing_document_item TYPE i_billingdocumentitem-billingdocumentitem,

      END OF ty_condensed_item,

      tt_condensed_items TYPE STANDARD TABLE OF ty_condensed_item

                           WITH EMPTY KEY,

      BEGIN OF ty_unit_mapping,

        sap_unit

                   TYPE i_unitofmeasure-unitofmeasure,

        iso_unit

                   TYPE i_unitofmeasure-unitofmeasureisocode,

      END OF ty_unit_mapping,

      tt_unit_mapping TYPE STANDARD TABLE OF ty_unit_mapping

                        WITH EMPTY KEY,

      BEGIN OF ty_bdr_payload,

        sucursal

                               TYPE zbc_billcons-sucursal,

        company_code

                               TYPE zbc_billcons-company_code,

        billing_date

                               TYPE zbc_billcons-source_billing_date,

        transaction_currency

                               TYPE zbc_billcons-transaction_currency,

        reference_document

                               TYPE zbc_billcons-source_billing_document,

        json

                               TYPE string,

      END OF ty_bdr_payload,

      tt_bdr_payloads TYPE STANDARD TABLE OF ty_bdr_payload

                        WITH EMPTY KEY,

      BEGIN OF ty_bdr_result,

        sucursal

                                   TYPE zbc_billcons-sucursal,

        company_code

                                   TYPE zbc_billcons-company_code,

        billing_date

                                   TYPE zbc_billcons-source_billing_date,

        transaction_currency

                                   TYPE zbc_billcons-transaction_currency,

        reference_document

                                   TYPE zbc_billcons-source_billing_document,

        http_status_code

                                   TYPE i,

        http_status_reason

                                   TYPE string,

        success

                                   TYPE abap_bool,

        billing_document_request

                                   TYPE string,

        response_json

                                   TYPE string,

      END OF ty_bdr_result,

      tt_bdr_results TYPE STANDARD TABLE OF ty_bdr_result

                       WITH EMPTY KEY,

      BEGIN OF ty_api_response_value,

        billing_document_request TYPE string,

      END OF ty_api_response_value,

      tt_api_response_values TYPE STANDARD TABLE

                               OF ty_api_response_value

                               WITH EMPTY KEY,

      BEGIN OF ty_api_response,

        value TYPE tt_api_response_values,

      END OF ty_api_response.

    METHODS build_item_description
      IMPORTING
        iv_item_description   TYPE string
        iv_billing_document   TYPE zbc_billcons-source_billing_document
      RETURNING
        VALUE(rv_description) TYPE string.

    METHODS read_payment_conditions
      IMPORTING
        it_ready_records             TYPE tt_ready_records
      RETURNING
        VALUE(rt_payment_conditions) TYPE tt_payment_conditions.

    METHODS aggregate_payment_conditions
      IMPORTING
        it_ready_records      TYPE tt_ready_records
        it_payment_conditions TYPE tt_payment_conditions
      RETURNING
        VALUE(rt_payments)    TYPE tt_consolidated_payments.

    METHODS create_bdr

      IMPORTING

        it_payloads       TYPE tt_bdr_payloads

      RETURNING

        VALUE(rt_results) TYPE tt_bdr_results.

    METHODS parse_bdr_response

      IMPORTING

        iv_response_json     TYPE string

      RETURNING

        VALUE(rv_bdr_number) TYPE string.


    METHODS read_parameters
      IMPORTING
        it_parameters      TYPE if_apj_rt_exec_object=>tt_templ_val
      EXPORTING
        ev_billing_date    TYPE d
        ev_billing_date_to TYPE d
        ev_maxrec          TYPE i
        et_sucursal        TYPE ty_sucursal_range
        et_billing_type    TYPE ty_billing_type_range
      RAISING
        cx_apj_rt_content.


    METHODS select_ready_records
      IMPORTING
        iv_billing_date         TYPE d
        iv_billing_date_to      TYPE d
        iv_maxrec               TYPE i
        it_sucursal             TYPE ty_sucursal_range
        it_billing_type         TYPE ty_billing_type_range
      RETURNING
        VALUE(rt_ready_records) TYPE tt_ready_records.


    METHODS read_billing_items

      IMPORTING

        it_ready_records        TYPE tt_ready_records

      RETURNING

        VALUE(rt_billing_items) TYPE tt_billing_items.

    METHODS reconcile_existing_bdrs
      CHANGING
        ct_ready_records  TYPE tt_ready_records
      RETURNING
        VALUE(rv_success) TYPE abap_bool.

    METHODS condense_items

      IMPORTING

        it_ready_records          TYPE tt_ready_records

        it_billing_items          TYPE tt_billing_items

      RETURNING

        VALUE(rt_condensed_items) TYPE tt_condensed_items.

    METHODS map_iso_units

      IMPORTING

        it_condensed_items        TYPE tt_condensed_items

      RETURNING

        VALUE(rt_condensed_items) TYPE tt_condensed_items.

    METHODS build_bdr_json
      IMPORTING
        it_condensed_items TYPE tt_condensed_items
        it_payments        TYPE tt_consolidated_payments
      RETURNING
        VALUE(rt_payloads) TYPE tt_bdr_payloads.

    METHODS fetch_csrf_token

      IMPORTING

        io_http_client       TYPE REF TO if_web_http_client

      RETURNING

        VALUE(rv_csrf_token) TYPE string

      RAISING

        cx_web_http_client_error.

    METHODS start_processing

      IMPORTING

        it_ready_records  TYPE tt_ready_records

      RETURNING

        VALUE(rv_success) TYPE abap_bool.

    METHODS finish_processing

      IMPORTING

        it_ready_records  TYPE tt_ready_records

        it_bdr_results    TYPE tt_bdr_results

      RETURNING

        VALUE(rv_success) TYPE abap_bool.

ENDCLASS.



CLASS ZCL_BC_CONSOL_JOB IMPLEMENTATION.


  METHOD aggregate_payment_conditions.

    DATA:
      lt_prepared_payments TYPE tt_consolidated_payments.

*--------------------------------------------------------------------*
* Nothing to aggregate
*--------------------------------------------------------------------*
    IF it_ready_records IS INITIAL
       OR it_payment_conditions IS INITIAL.

      RETURN.

    ENDIF.

*--------------------------------------------------------------------*
* Build a lookup table for the billing consolidation records
*--------------------------------------------------------------------*
    DATA lt_ready_by_document
      TYPE HASHED TABLE OF ty_ready_record
      WITH UNIQUE KEY source_billing_document.

    LOOP AT it_ready_records
      INTO DATA(ls_ready_record).

      INSERT ls_ready_record
        INTO TABLE lt_ready_by_document.

    ENDLOOP.

*--------------------------------------------------------------------*
* Add the BDR grouping information to every payment condition
*
* IT_PAYMENT_CONDITIONS already contains only condition types
* configured in ZC_FORMADEPAGO. No hard-coded validation is required.
*--------------------------------------------------------------------*
    LOOP AT it_payment_conditions
      INTO DATA(ls_payment_condition).

*   Find the control record for the auxiliary billing document
      READ TABLE lt_ready_by_document
        WITH TABLE KEY
          source_billing_document =
            ls_payment_condition-billing_document
        INTO DATA(ls_control_record).

      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.

*--------------------------------------------------------------------*
* Ignore incomplete payment conditions
*--------------------------------------------------------------------*
      IF ls_payment_condition-condition_type IS INITIAL.
        CONTINUE.
      ENDIF.

*--------------------------------------------------------------------*
* Use the BDR currency when the pricing condition has no currency
*--------------------------------------------------------------------*
      DATA(lv_condition_currency) =
        ls_payment_condition-condition_currency.

      IF lv_condition_currency IS INITIAL.

        lv_condition_currency =
          ls_control_record-transaction_currency.

      ENDIF.

*--------------------------------------------------------------------*
* Do not aggregate payment conditions in a different currency
*--------------------------------------------------------------------*
      IF lv_condition_currency <>
           ls_control_record-transaction_currency.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------------*
* Zero-value conditions do not need to be transferred to the BDR
*--------------------------------------------------------------------*
      IF ls_payment_condition-condition_amount = 0.
        CONTINUE.
      ENDIF.

*--------------------------------------------------------------------*
* Prepare the payment condition with its BDR grouping information
*--------------------------------------------------------------------*
      APPEND VALUE #(
        sucursal =
          ls_control_record-sucursal

        company_code =
          ls_control_record-company_code

        billing_date =
          ls_control_record-source_billing_date

        transaction_currency =
          ls_control_record-transaction_currency

        condition_type =
          ls_payment_condition-condition_type

        condition_amount =
          ls_payment_condition-condition_amount

        condition_currency =
          lv_condition_currency
      ) TO lt_prepared_payments.

    ENDLOOP.

*--------------------------------------------------------------------*
* No valid payment conditions were found
*--------------------------------------------------------------------*
    IF lt_prepared_payments IS INITIAL.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Sort before grouping to produce deterministic results
*--------------------------------------------------------------------*
    SORT lt_prepared_payments BY
      sucursal
      company_code
      billing_date
      transaction_currency
      condition_type
      condition_currency.

*--------------------------------------------------------------------*
* Aggregate amounts by:
*
* - Sucursal
* - Company code
* - Billing date
* - Transaction currency
* - Payment condition type
* - Condition currency
*--------------------------------------------------------------------*
    LOOP AT lt_prepared_payments
      INTO DATA(ls_prepared_payment)

      GROUP BY (
        sucursal =
          ls_prepared_payment-sucursal

        company_code =
          ls_prepared_payment-company_code

        billing_date =
          ls_prepared_payment-billing_date

        transaction_currency =
          ls_prepared_payment-transaction_currency

        condition_type =
          ls_prepared_payment-condition_type

        condition_currency =
          ls_prepared_payment-condition_currency
      )

      ASCENDING
      INTO DATA(ls_payment_group).

*--------------------------------------------------------------------*
* Initialize the consolidated payment-condition result
*--------------------------------------------------------------------*
      DATA(ls_consolidated_payment) =
        VALUE ty_consolidated_payment(
          sucursal =
            ls_payment_group-sucursal

          company_code =
            ls_payment_group-company_code

          billing_date =
            ls_payment_group-billing_date

          transaction_currency =
            ls_payment_group-transaction_currency

          condition_type =
            ls_payment_group-condition_type

          condition_currency =
            ls_payment_group-condition_currency

          condition_amount = 0
        ).

*--------------------------------------------------------------------*
* Sum values from all auxiliary billing documents in this BDR group
*--------------------------------------------------------------------*
      LOOP AT GROUP ls_payment_group
        INTO DATA(ls_group_payment).

        ls_consolidated_payment-condition_amount =
          ls_consolidated_payment-condition_amount
          + ls_group_payment-condition_amount.

      ENDLOOP.

*--------------------------------------------------------------------*
* Do not return a condition when positive and negative values cancel
*--------------------------------------------------------------------*
      IF ls_consolidated_payment-condition_amount = 0.
        CONTINUE.
      ENDIF.

      APPEND ls_consolidated_payment
        TO rt_payments.

    ENDLOOP.

*--------------------------------------------------------------------*
* Return the consolidated conditions in a stable order
*--------------------------------------------------------------------*
    SORT rt_payments BY
      sucursal
      company_code
      billing_date
      transaction_currency
      condition_type
      condition_currency.

  ENDMETHOD.


  METHOD reconcile_existing_bdrs.

    DATA:
      lt_finish_requests
        TYPE TABLE FOR ACTION IMPORT
          zr_bcbillcons~finishprocessing,

      lt_resolved_uuids
        TYPE SORTED TABLE OF
          zbc_billcons-consolidation_uuid
          WITH UNIQUE KEY table_line,

      lv_existing_bdr
        TYPE zbc_billcons-billing_document_request.

    rv_success = abap_false.

    IF ct_ready_records IS INITIAL.
      rv_success = abap_true.
      RETURN.
    ENDIF.

* Check whether each auxiliary billing document already belongs to a BDR
    LOOP AT ct_ready_records
      INTO DATA(ls_ready_record).

      CLEAR lv_existing_bdr.

      SELECT SINGLE
        FROM i_billingdocumentrequest
        WITH PRIVILEGED ACCESS
        FIELDS billingdocumentrequest
        WHERE referencedocument =
                @ls_ready_record-source_billing_document
          AND billingdocumentrequest <>
                @space
        INTO @lv_existing_bdr.

      IF sy-subrc <> 0
         OR lv_existing_bdr IS INITIAL.
        CONTINUE.
      ENDIF.

* Prepare a successful FinishProcessing request for this exact record
      APPEND VALUE #(
        consolidationuuid =
          ls_ready_record-consolidation_uuid

        %is_draft =
          if_abap_behv=>mk-off

        %param = VALUE #(
          issuccessful =
            abap_true

          billingdocumentrequest =
            lv_existing_bdr

          remarks =
            ''
        )
      ) TO lt_finish_requests.

      INSERT ls_ready_record-consolidation_uuid
        INTO TABLE lt_resolved_uuids.

    ENDLOOP.

* No existing BDRs were found; normal creation can continue
    IF lt_finish_requests IS INITIAL.
      rv_success = abap_true.
      RETURN.
    ENDIF.

* Update the control records with their existing BDR numbers
    MODIFY ENTITIES OF zr_bcbillcons
      ENTITY zrbcbillcons
      EXECUTE finishprocessing
        FROM lt_finish_requests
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

* Remove reconciled records from this execution.
* They must not be included in a new BDR payload.
    LOOP AT ct_ready_records
      ASSIGNING FIELD-SYMBOL(<ls_ready_record>).

      IF line_exists(
           lt_resolved_uuids[
             table_line = <ls_ready_record>-consolidation_uuid
           ]
         ).

        DELETE ct_ready_records INDEX sy-tabix.

      ENDIF.

    ENDLOOP.

    rv_success = abap_true.

  ENDMETHOD.


  METHOD build_item_description.

* Build the auxiliary billing-document suffix

    CONSTANTS:
      lc_maximum_length TYPE i VALUE 40.

    DATA:

      lv_description_prefix TYPE string,

      lv_description_suffix TYPE string,

      lv_document_text      TYPE string,

      lv_available_length   TYPE i.

    lv_document_text =

      |{ iv_billing_document }|.

* Remove the first two characters when they are 00

    IF strlen( lv_document_text ) >= 2
       AND lv_document_text(2) = '00'.

      lv_document_text =

        lv_document_text+2.

    ENDIF.

* Add the document number without spaces around the separator

    lv_description_suffix =

      `~` &&

      lv_document_text.

* Reserve enough space for the complete document suffix

    lv_available_length =

      lc_maximum_length -

      strlen( lv_description_suffix ).

    IF lv_available_length <= 0.

      rv_description =

        lv_description_suffix(lc_maximum_length).

      RETURN.

    ENDIF.

    lv_description_prefix =

      iv_item_description.

* Truncate only the standard SAP material description

    IF strlen( lv_description_prefix ) >
         lv_available_length.

      lv_description_prefix =

        lv_description_prefix(lv_available_length).

    ENDIF.

* Return the API-compatible 40-character description

    rv_description =

      lv_description_prefix &&

      lv_description_suffix.

  ENDMETHOD.


  METHOD read_payment_conditions.

    TYPES:
      ty_condition_type       TYPE
              i_billingdocumentprcgelmnt-conditiontype,

      ty_condition_type_table
        TYPE SORTED TABLE OF ty_condition_type
        WITH UNIQUE KEY table_line,

      ty_condition_type_range
        TYPE RANGE OF ty_condition_type.

    DATA:
      lt_configured_condition_types
        TYPE ty_condition_type_table,

      lr_condition_types
        TYPE ty_condition_type_range.

*--------------------------------------------------------------------*
* The pricing-element selection requires auxiliary billing documents
*--------------------------------------------------------------------*
    IF it_ready_records IS INITIAL.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Read the supported payment conditions from configuration
*
* ZC_FORMADEPAGO:
*
*   TIPOCONMDICIONCCO = SAP pricing condition type
*   FORMADEPAGOSAT    = SAT payment form
*--------------------------------------------------------------------*
    SELECT FROM zc_formadepago
           WITH PRIVILEGED ACCESS

      FIELDS
        tipoconmdicioncco

      WHERE tipoconmdicioncco <> @space

      INTO TABLE @lt_configured_condition_types.

*--------------------------------------------------------------------*
* An empty configuration must return no payment conditions.
*
* This check is important because an empty range in Open SQL can mean
* that no restriction is applied.
*--------------------------------------------------------------------*
    IF lt_configured_condition_types IS INITIAL.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Convert configured condition types to an Open SQL range
*--------------------------------------------------------------------*
    lr_condition_types = VALUE #(
      FOR lv_condition_type
      IN lt_configured_condition_types
      (
        sign   = 'I'
        option = 'EQ'
        low    = lv_condition_type
      )
    ).

*--------------------------------------------------------------------*
* Read payment conditions from the auxiliary billing documents
*--------------------------------------------------------------------*
    SELECT FROM i_billingdocumentprcgelmnt

      FIELDS
        billingdocument     AS billing_document,
        conditiontype       AS condition_type,
        conditionrateamount AS condition_amount,
        conditioncurrency   AS condition_currency

      FOR ALL ENTRIES IN @it_ready_records

      WHERE billingdocument =
              @it_ready_records-source_billing_document

        AND conditiontype IN @lr_condition_types

        AND conditioninactivereason = @space

      INTO TABLE @rt_payment_conditions.

  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

* Execute the BDR consolidation job interactively from ADT

    DATA lt_parameters
      TYPE if_apj_rt_exec_object=>tt_templ_val.

    CONSTANTS:
      lc_test_billing_date TYPE d
        VALUE '20261009',

      lc_test_sucursal     TYPE zbc_billcons-sucursal
            VALUE 'N003'.

    lt_parameters = VALUE #(

*--------------------------------------------------------------------*
* Billing Date: October 9, 2026
*--------------------------------------------------------------------*
      (
        selname = gc_parameter_billing_date
        kind    = if_apj_dt_exec_object=>select_option
        sign    = 'I'
        option  = 'EQ'
        low     = lc_test_billing_date
      )

*--------------------------------------------------------------------*
* Sucursal: N003
*--------------------------------------------------------------------*
      (
        selname = gc_parameter_sucursal
        kind    = if_apj_dt_exec_object=>select_option
        sign    = 'I'
        option  = 'EQ'
        low     = lc_test_sucursal
      )

*--------------------------------------------------------------------*
* Billing Type: FP
*--------------------------------------------------------------------*
      (
        selname = gc_parameter_billing_type
        kind    = if_apj_dt_exec_object=>select_option
        sign    = 'I'
        option  = 'EQ'
        low     = 'FP'
      )

*--------------------------------------------------------------------*
* Maximum records
*--------------------------------------------------------------------*
      (
        selname = gc_parameter_maxrec
        kind    = if_apj_dt_exec_object=>parameter
        sign    = 'I'
        option  = 'EQ'
        low     = '100'
      )

    ).

    out->write(
      |Starting BDR consolidation: date | &&
      |{ lc_test_billing_date DATE = ISO }, | &&
      |sucursal { lc_test_sucursal }, billing type FP|
    ).

    TRY.

        if_apj_rt_exec_object~execute(
          it_parameters = lt_parameters
        ).

        out->write(
          |BDR consolidation execution completed|
        ).

      CATCH cx_root INTO DATA(lx_error).

        out->write(
          |Execution error: { lx_error->get_text( ) }|
        ).

    ENDTRY.

  ENDMETHOD.


  METHOD start_processing.

* Move every selected active record from READY to PROCESSING

    rv_success =

      abap_false.

    IF it_ready_records IS INITIAL.

      RETURN.

    ENDIF.

    MODIFY ENTITIES OF zr_bcbillcons

      ENTITY zrbcbillcons

      EXECUTE startprocessing

      FROM VALUE #(

        FOR ls_ready_record IN it_ready_records

        (

          consolidationuuid =

            ls_ready_record-consolidation_uuid

          %is_draft =

            if_abap_behv=>mk-off

        )

      )

      FAILED DATA(ls_action_failed)

      REPORTED DATA(ls_action_reported).

* Do not call the external API when any record cannot be reserved

    IF ls_action_failed IS NOT INITIAL.

      ROLLBACK ENTITIES.

      RETURN.

    ENDIF.

* Persist PROCESSING before making the external HTTP request

    COMMIT ENTITIES

      RESPONSE OF zr_bcbillcons

      FAILED DATA(ls_commit_failed)

      REPORTED DATA(ls_commit_reported).

    IF ls_commit_failed IS NOT INITIAL.

      ROLLBACK ENTITIES.

      RETURN.

    ENDIF.

    rv_success =

      abap_true.

  ENDMETHOD.


  METHOD finish_processing.

* Complete every started control record with success or error information
    DATA lt_finish_requests
      TYPE TABLE FOR ACTION IMPORT
        zr_bcbillcons~finishprocessing.

    rv_success = abap_false.

    IF it_ready_records IS INITIAL.
      RETURN.
    ENDIF.

* Build one FinishProcessing request for every selected control record
    LOOP AT it_ready_records
      INTO DATA(ls_ready_record).

      DATA:
        lv_is_successful TYPE abap_bool,
        lv_bdr_number
          TYPE zbc_billcons-billing_document_request,
        lv_remarks
          TYPE zbc_billcons-remarks.

      CLEAR:
        lv_is_successful,
        lv_bdr_number,
        lv_remarks.

* Find the API result belonging to the record's BDR grouping key
      READ TABLE it_bdr_results
        WITH KEY
          sucursal =
            ls_ready_record-sucursal
          company_code =
            ls_ready_record-company_code
          billing_date =
            ls_ready_record-source_billing_date
          transaction_currency =
            ls_ready_record-transaction_currency
        INTO DATA(ls_bdr_result).

      IF sy-subrc = 0.

* Successful API result
        IF ls_bdr_result-success = abap_true
           AND ls_bdr_result-billing_document_request
                 IS NOT INITIAL.

          lv_is_successful = abap_true.

          lv_bdr_number =
            ls_bdr_result-billing_document_request.

* Do not persist a language-dependent success message
          CLEAR lv_remarks.

* API returned an error or its response could not be parsed
        ELSE.

          lv_is_successful = abap_false.
          CLEAR lv_bdr_number.

* Preserve raw technical information only
          IF ls_bdr_result-response_json IS NOT INITIAL.

            lv_remarks =
              ls_bdr_result-response_json.

          ELSEIF ls_bdr_result-http_status_code IS NOT INITIAL.

            lv_remarks =
              |HTTP { ls_bdr_result-http_status_code }: | &&
              ls_bdr_result-http_status_reason.

          ELSE.

            lv_remarks =
              'BDR_CREATION_FAILED'.

          ENDIF.

        ENDIF.

* No result was returned for this grouping key
      ELSE.

        lv_is_successful = abap_false.
        CLEAR lv_bdr_number.

        lv_remarks =
          'NO_API_RESULT_FOR_BDR_GROUP'.

      ENDIF.

* Prepare the RAP action request
      APPEND VALUE #(
        consolidationuuid =
          ls_ready_record-consolidation_uuid
        %is_draft =
          if_abap_behv=>mk-off
        %param = VALUE #(
          issuccessful =
            lv_is_successful
          billingdocumentrequest =
            lv_bdr_number
          remarks =
            lv_remarks
        )
      ) TO lt_finish_requests.

    ENDLOOP.

    IF lt_finish_requests IS INITIAL.
      RETURN.
    ENDIF.

* Execute completion action for all selected records
    MODIFY ENTITIES OF zr_bcbillcons
      ENTITY zrbcbillcons
      EXECUTE finishprocessing
        FROM lt_finish_requests
      FAILED DATA(ls_action_failed)
      REPORTED DATA(ls_action_reported).

    IF ls_action_failed IS NOT INITIAL.
      ROLLBACK ENTITIES.
      RETURN.
    ENDIF.

* Persist BDR_CREATE and ERROR results
    COMMIT ENTITIES
      RESPONSE OF zr_bcbillcons
      FAILED DATA(ls_commit_failed)
      REPORTED DATA(ls_commit_reported).

    IF ls_commit_failed IS NOT INITIAL.
      ROLLBACK ENTITIES.
      RETURN.
    ENDIF.

    rv_success = abap_true.

  ENDMETHOD.


  METHOD create_bdr.

* Create the HTTP client from the communication arrangement

    DATA:

      lo_http_client TYPE REF TO if_web_http_client.

    IF it_payloads IS INITIAL.

      RETURN.

    ENDIF.

    TRY.

        DATA(lo_destination) =

          cl_http_destination_provider=>create_by_comm_arrangement(

            comm_scenario =

              CONV #( gc_comm_scenario )

            comm_system_id =

              CONV #( gc_comm_system )

            service_id =

              CONV #( gc_outbound_service )

          ).

        lo_http_client =

          cl_web_http_client_manager=>create_by_http_destination(

            i_destination = lo_destination

          ).

      CATCH cx_http_dest_provider_error INTO DATA(lx_destination).

        APPEND VALUE #(

          success       = abap_false

          response_json = lx_destination->get_text( )

        ) TO rt_results.

        RETURN.

      CATCH cx_web_http_client_error INTO DATA(lx_client_creation).

        APPEND VALUE #(

          success       = abap_false

          response_json = lx_client_creation->get_text( )

        ) TO rt_results.

        RETURN.

    ENDTRY.

* Fetch one CSRF token for the current HTTP session

    TRY.

        DATA(lv_csrf_token) =

          fetch_csrf_token(

            io_http_client = lo_http_client

          ).

      CATCH cx_web_http_client_error INTO DATA(lx_token).

        APPEND VALUE #(

          success       = abap_false

          response_json = lx_token->get_text( )

        ) TO rt_results.

        TRY.

            lo_http_client->close( ).

          CATCH cx_web_http_client_error.

              "##NO_HANDLER
              return.

        ENDTRY.

        RETURN.

    ENDTRY.

    IF lv_csrf_token IS INITIAL.

      APPEND VALUE #(

        success       = abap_false

        response_json = 'No CSRF token was returned'

      ) TO rt_results.

      TRY.

          lo_http_client->close( ).

        CATCH cx_web_http_client_error.

            "##NO_HANDLER
            return.

      ENDTRY.

      RETURN.

    ENDIF.

* Post each BDR payload independently

    LOOP AT it_payloads INTO DATA(ls_payload).

      DATA(ls_result) =

        VALUE ty_bdr_result(

          sucursal =

            ls_payload-sucursal

          company_code =

            ls_payload-company_code

          billing_date =

            ls_payload-billing_date

          transaction_currency =

            ls_payload-transaction_currency

          reference_document =

            ls_payload-reference_document

        ).

      TRY.

          DATA(lo_request) =

            lo_http_client->get_http_request( ).

          lo_request->set_uri_path(

            i_uri_path = gc_action_path

          ).

          lo_request->set_header_field(

            i_name  = 'Accept'

            i_value = 'application/json'

          ).

          lo_request->set_header_field(

            i_name  = 'Content-Type'

            i_value = 'application/json'

          ).

          lo_request->set_header_field(

            i_name  = 'X-CSRF-Token'

            i_value = lv_csrf_token

          ).

          lo_request->set_text(

            i_text = ls_payload-json

          ).

          DATA(lo_response) =

            lo_http_client->execute(

              i_method = if_web_http_client=>post

            ).

          DATA(ls_http_status) =

            lo_response->get_status( ).

          ls_result-http_status_code =

            ls_http_status-code.

          ls_result-http_status_reason =

            ls_http_status-reason.

          ls_result-response_json =

            lo_response->get_text( ).

* A successful action normally returns HTTP 200

          IF ls_http_status-code >= 200

             AND ls_http_status-code < 300.

            ls_result-billing_document_request =

              parse_bdr_response(

                iv_response_json =

                  ls_result-response_json

              ).

            IF ls_result-billing_document_request

                 IS NOT INITIAL.

              ls_result-success =

                abap_true.

            ENDIF.

          ENDIF.

        CATCH cx_web_http_client_error INTO DATA(lx_post).

          ls_result-success =

            abap_false.

          ls_result-response_json =

            lx_post->get_text( ).

      ENDTRY.

      APPEND ls_result

        TO rt_results.

    ENDLOOP.

* Close the HTTP client after every payload has been processed

    TRY.

        lo_http_client->close( ).

      CATCH cx_web_http_client_error.


           "##NO_HANDLER
       return.

* Closing failure does not change an already completed API result

    ENDTRY.

  ENDMETHOD.


  METHOD parse_bdr_response.

* Extract BillingDocumentRequest directly from the successful JSON response

    DATA:

      lv_marker        TYPE string,

      lv_marker_offset TYPE i,

      lv_value_offset  TYPE i,

      lv_end_offset    TYPE i,

      lv_remaining     TYPE string.

    CLEAR rv_bdr_number.

    IF iv_response_json IS INITIAL.

      RETURN.

    ENDIF.

    lv_marker =

      `"BillingDocumentRequest":"`.

* Find the BillingDocumentRequest JSON property

    FIND FIRST OCCURRENCE OF lv_marker

      IN iv_response_json

      MATCH OFFSET lv_marker_offset.

    IF sy-subrc <> 0.

      RETURN.

    ENDIF.

* Position immediately after the opening quotation mark

    lv_value_offset =

      lv_marker_offset

      + strlen( lv_marker ).

    lv_remaining =

      substring(

        val = iv_response_json

        off = lv_value_offset

      ).

* Find the closing quotation mark

    FIND FIRST OCCURRENCE OF `"`

      IN lv_remaining

      MATCH OFFSET lv_end_offset.

    IF sy-subrc <> 0

       OR lv_end_offset <= 0.

      RETURN.

    ENDIF.

* Return the generated BDR number

    rv_bdr_number =

      substring(

        val = lv_remaining

        len = lv_end_offset

      ).

  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.

* Define the parameters displayed in the Application Jobs application

    DATA(lv_today) =
      cl_abap_context_info=>get_system_date( ).

    et_parameter_def = VALUE #(
      (
        selname        = gc_parameter_billing_date
        kind           = if_apj_dt_exec_object=>select_option
        datatype       = 'D'
        length         = 8
        param_text     = 'Billing Date'
        changeable_ind = abap_true
        mandatory_ind  = abap_true
      )
      (
        selname        = gc_parameter_sucursal
        kind           = if_apj_dt_exec_object=>select_option
        datatype       = 'C'
        length         = 10
        param_text     = 'Sucursal'
        changeable_ind = abap_true
        mandatory_ind  = abap_false
      )
      (
        selname        = gc_parameter_billing_type
        kind           = if_apj_dt_exec_object=>select_option
        datatype       = 'C'
        length         = 4
        param_text     = 'Billing Type'
        changeable_ind = abap_true
        mandatory_ind  = abap_false
      )
      (
        selname        = gc_parameter_maxrec
        kind           = if_apj_dt_exec_object=>parameter
        datatype       = 'N'
        length         = 5
        param_text     = 'Maximum Records'
        changeable_ind = abap_true
        mandatory_ind  = abap_true
      )
    ).

* Default Billing Date is today.
* Billing Type and Sucursal remain empty, meaning all values.

    et_parameter_val = VALUE #(
      (
        selname = gc_parameter_billing_date
        kind    = if_apj_dt_exec_object=>select_option
        sign    = 'I'
        option  = 'EQ'
        low     = lv_today
      )
      (
        selname = gc_parameter_maxrec
        kind    = if_apj_dt_exec_object=>parameter
        sign    = 'I'
        option  = 'EQ'
        low     = gc_default_maxrec
      )
    ).

  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.

* Read and validate the application-job parameters

    DATA:
      lv_billing_date    TYPE d,
      lv_billing_date_to TYPE d,
      lv_maxrec          TYPE i,
      lr_sucursal        TYPE ty_sucursal_range,
      lr_billing_type    TYPE ty_billing_type_range.

    read_parameters(
      EXPORTING
        it_parameters      = it_parameters
      IMPORTING
        ev_billing_date    = lv_billing_date
        ev_billing_date_to = lv_billing_date_to
        ev_maxrec          = lv_maxrec
        et_sucursal        = lr_sucursal
        et_billing_type    = lr_billing_type
    ).

    DATA(lt_ready_records) =
      select_ready_records(
        iv_billing_date    = lv_billing_date
        iv_billing_date_to = lv_billing_date_to
        iv_maxrec          = lv_maxrec
        it_sucursal        = lr_sucursal
        it_billing_type    = lr_billing_type
      ).

    IF lt_ready_records IS INITIAL.
      RETURN.
    ENDIF.

* Continue with the remainder of your existing EXECUTE method...

    DATA(lt_billing_items) =
      read_billing_items(
        it_ready_records = lt_ready_records
      ).

    IF lt_billing_items IS INITIAL.
      RETURN.
    ENDIF.

    DATA(lv_reconcile_success) =
      reconcile_existing_bdrs(
        CHANGING
          ct_ready_records = lt_ready_records
      ).

    IF lv_reconcile_success = abap_false.
      RETURN.
    ENDIF.

    IF lt_ready_records IS INITIAL.
      RETURN.
    ENDIF.

    DATA(lt_payment_conditions) =
      read_payment_conditions(
        it_ready_records = lt_ready_records
      ).

    DATA(lt_consolidated_payments) =
      aggregate_payment_conditions(
        it_ready_records      = lt_ready_records
        it_payment_conditions = lt_payment_conditions
      ).

    DATA(lt_condensed_items) =
      condense_items(
        it_ready_records = lt_ready_records
        it_billing_items = lt_billing_items
      ).

    IF lt_condensed_items IS INITIAL.
      RETURN.
    ENDIF.

    lt_condensed_items =
      map_iso_units(
        it_condensed_items = lt_condensed_items
      ).

    IF line_exists(
         lt_condensed_items[
           billing_quantity_unit_iso = ''
         ]
       ).

      RETURN.

    ENDIF.

    DATA(lt_bdr_payloads) =
      build_bdr_json(
        it_condensed_items = lt_condensed_items
        it_payments        = lt_consolidated_payments
      ).

    IF lt_bdr_payloads IS INITIAL.
      RETURN.
    ENDIF.

    DATA(lt_bdr_results) =
      create_bdr(
        it_payloads = lt_bdr_payloads
      ).

    DATA(lv_finish_success) =
      finish_processing(
        it_ready_records = lt_ready_records
        it_bdr_results   = lt_bdr_results
      ).

    IF lv_finish_success = abap_false.
      RETURN.
    ENDIF.

  ENDMETHOD.


  METHOD read_parameters.

    DATA:
      lv_date_entries TYPE i,
      lv_sign         TYPE c LENGTH 1,
      lv_option       TYPE c LENGTH 2.

    CLEAR:
      ev_billing_date,
      ev_billing_date_to,
      et_sucursal,
      et_billing_type.

    ev_maxrec = gc_default_maxrec.

    LOOP AT it_parameters
      INTO DATA(ls_parameter).

      CASE ls_parameter-selname.

*--------------------------------------------------------------------*
* Billing Date: one date or one interval
*--------------------------------------------------------------------*
        WHEN gc_parameter_billing_date.

          lv_date_entries += 1.

          IF lv_date_entries > 1
             OR ls_parameter-low IS INITIAL.

            RAISE EXCEPTION TYPE cx_apj_rt_content.

          ENDIF.

          lv_sign   = ls_parameter-sign.
          lv_option = ls_parameter-option.

          IF lv_sign IS INITIAL.
            lv_sign = 'I'.
          ENDIF.

          IF lv_option IS INITIAL.

            IF ls_parameter-high IS INITIAL.
              lv_option = 'EQ'.
            ELSE.
              lv_option = 'BT'.
            ENDIF.

          ENDIF.

          IF lv_sign <> 'I'.
            RAISE EXCEPTION TYPE cx_apj_rt_content.
          ENDIF.

          IF strlen( ls_parameter-low ) <> 8.
            RAISE EXCEPTION TYPE cx_apj_rt_content.
          ENDIF.

          ev_billing_date = ls_parameter-low.

          IF ev_billing_date IS INITIAL.
            RAISE EXCEPTION TYPE cx_apj_rt_content.
          ENDIF.

          CASE lv_option.

            WHEN 'EQ'.

              IF ls_parameter-high IS NOT INITIAL.
                RAISE EXCEPTION TYPE cx_apj_rt_content.
              ENDIF.

              ev_billing_date_to = ev_billing_date.

            WHEN 'BT'.

              IF ls_parameter-high IS INITIAL
                 OR strlen( ls_parameter-high ) <> 8.

                RAISE EXCEPTION TYPE cx_apj_rt_content.

              ENDIF.

              ev_billing_date_to = ls_parameter-high.

              IF ev_billing_date_to IS INITIAL
                 OR ev_billing_date_to < ev_billing_date.

                RAISE EXCEPTION TYPE cx_apj_rt_content.

              ENDIF.

            WHEN OTHERS.

              RAISE EXCEPTION TYPE cx_apj_rt_content.

          ENDCASE.

*--------------------------------------------------------------------*
* Optional Sucursal range
*--------------------------------------------------------------------*
        WHEN gc_parameter_sucursal.

          IF ls_parameter-low IS NOT INITIAL.

            APPEND VALUE #(
              sign = COND #(
                WHEN ls_parameter-sign IS INITIAL
                THEN 'I'
                ELSE ls_parameter-sign
              )
              option = COND #(
                WHEN ls_parameter-option IS INITIAL
                THEN 'EQ'
                ELSE ls_parameter-option
              )
              low  = ls_parameter-low
              high = ls_parameter-high
            ) TO et_sucursal.

          ENDIF.

*--------------------------------------------------------------------*
* Optional multiple-value Billing Type range
*--------------------------------------------------------------------*
        WHEN gc_parameter_billing_type.

          IF ls_parameter-low IS NOT INITIAL.

            APPEND VALUE #(
              sign = COND #(
                WHEN ls_parameter-sign IS INITIAL
                THEN 'I'
                ELSE ls_parameter-sign
              )
              option = COND #(
                WHEN ls_parameter-option IS INITIAL
                THEN 'EQ'
                ELSE ls_parameter-option
              )
              low  = ls_parameter-low
              high = ls_parameter-high
            ) TO et_billing_type.

          ENDIF.

*--------------------------------------------------------------------*
* Maximum number of selected records
*--------------------------------------------------------------------*
        WHEN gc_parameter_maxrec.

          IF ls_parameter-low IS NOT INITIAL.

            TRY.

                ev_maxrec =
                  CONV i( ls_parameter-low ).

              CATCH cx_sy_conversion_no_number
                    cx_sy_conversion_overflow.

                ev_maxrec = gc_default_maxrec.

            ENDTRY.

          ENDIF.

      ENDCASE.

    ENDLOOP.

*--------------------------------------------------------------------*
* Final validation
*--------------------------------------------------------------------*
    IF lv_date_entries <> 1.
      RAISE EXCEPTION TYPE cx_apj_rt_content.
    ENDIF.

    IF ev_maxrec <= 0.

      ev_maxrec = gc_default_maxrec.

    ELSEIF ev_maxrec > gc_max_allowed_records.

      ev_maxrec = gc_max_allowed_records.

    ENDIF.

*--------------------------------------------------------------------*
* Normalize optional ranges
*--------------------------------------------------------------------*
    SORT et_sucursal
      BY sign option low high.

    DELETE ADJACENT DUPLICATES FROM et_sucursal
      COMPARING sign option low high.

    SORT et_billing_type
      BY sign option low high.

    DELETE ADJACENT DUPLICATES FROM et_billing_type
      COMPARING sign option low high.

  ENDMETHOD.


  METHOD select_ready_records.

* Billing Date is mandatory.

    IF iv_billing_date IS INITIAL.
      RETURN.
    ENDIF.

*--------------------------------------------------------------------*
* Billing Type is obtained from I_BillingDocumentBasic.
*
* Empty ranges have the following meaning:
*
*   IT_SUCURSAL     empty = all sucursales
*   IT_BILLING_TYPE empty = all billing types
*--------------------------------------------------------------------*
    SELECT FROM zbc_billcons AS control_record

      INNER JOIN i_billingdocumentbasic AS billing_header
        ON billing_header~billingdocument =
           control_record~source_billing_document

      FIELDS
        control_record~consolidation_uuid,
        control_record~source_billing_document,
        control_record~source_billing_date,
        control_record~source_document_reference_id,
        control_record~source_billing_net_amount,
        control_record~customer,
        control_record~sucursal,
        control_record~company_code,
        control_record~transaction_currency

      WHERE control_record~processing_status = 'READY'

        AND control_record~source_billing_net_amount >= 0

        AND control_record~source_billing_date
          BETWEEN @iv_billing_date
              AND @iv_billing_date_to

        AND control_record~sucursal
          IN @it_sucursal

        AND billing_header~billingdocumenttype
          IN @it_billing_type

      ORDER BY
        control_record~sucursal,
        control_record~company_code,
        control_record~source_billing_date,
        control_record~transaction_currency,
        control_record~source_billing_document

      INTO TABLE @rt_ready_records

      UP TO @iv_maxrec ROWS.

  ENDMETHOD.


  METHOD read_billing_items.

* FOR ALL ENTRIES must not run with an empty source table

    FIELD-SYMBOLS: <fs_billing_item>  TYPE ty_billing_item.

    IF lines( it_ready_records ) = 0.

      RETURN.

    ENDIF.

* Read billing items and Sales Organization from the document header

    SELECT FROM i_billingdocumentitem AS billing_item "#EC CI_NO_TRANSFORM

      INNER JOIN i_billingdocumentbasic AS billing_header

        ON billing_header~billingdocument =

           billing_item~billingdocument

      FIELDS

        billing_item~billingdocument

          AS billing_document,

        billing_item~billingdocumentitem

          AS billing_document_item,

        billing_header~salesorganization

          AS sales_organization,

        billing_item~product

          AS product,

        billing_item~billingdocumentitemtext
          AS item_description,

        billing_item~plant

          AS plant,

        billing_item~billingquantity

          AS billing_quantity,

        billing_item~billingquantityunit

          AS billing_quantity_unit,

        billing_item~netamount

          AS net_amount,

        billing_item~transactioncurrency

          AS transaction_currency

      FOR ALL ENTRIES IN @it_ready_records

      WHERE billing_item~billingdocument =

              @it_ready_records-source_billing_document

      INTO TABLE @rt_billing_items.

    SORT rt_billing_items BY

      billing_document

      billing_document_item.


    SELECT

    billingdocument,

    billingdocumentitem,

    conditiontype,

    conditionratevalue,

    conditioncurrency,

    conditionquantity,

    conditionquantityunit

  FROM i_billingdocumentitemprcgelmnt

  FOR ALL ENTRIES IN @rt_billing_items

  WHERE billingdocument =

          @rt_billing_items-billing_document

    AND billingdocumentitem =

          @rt_billing_items-billing_document_item

    AND conditiontype = 'EPV0'

  INTO TABLE @DATA(lt_pricing_conditions).

    LOOP AT rt_billing_items

      ASSIGNING <fs_billing_item>.

      READ TABLE lt_pricing_conditions

    WITH KEY

      billingdocument     = <fs_billing_item>-billing_document

      billingdocumentitem = <fs_billing_item>-billing_document_item

    INTO DATA(ls_pricing_condition).

      IF sy-subrc <> 0.

        "Do not create an incorrectly priced BDR

        CONTINUE.

      ENDIF.


      <fs_billing_item>-condition_type =
        ls_pricing_condition-ConditionType.

      <fs_billing_item>-condition_rate_amount =

        ls_pricing_condition-conditionratevalue.

      <fs_billing_item>-condition_currency =

        ls_pricing_condition-conditioncurrency.

      <fs_billing_item>-condition_quantity =

        ls_pricing_condition-conditionquantity.

      <fs_billing_item>-condition_quantity_unit =

        ls_pricing_condition-conditionquantityunit.

    ENDLOOP.


  ENDMETHOD.


  METHOD condense_items.

* The method name is retained to avoid changing the caller.
* Each auxiliary billing item is now copied independently.

    IF it_ready_records IS INITIAL
       OR it_billing_items IS INITIAL.

      RETURN.

    ENDIF.

* Build a source-document lookup table

    DATA lt_ready_by_document
      TYPE HASHED TABLE OF ty_ready_record
      WITH UNIQUE KEY source_billing_document.

    LOOP AT it_ready_records INTO DATA(ls_ready_record).

      INSERT ls_ready_record
        INTO TABLE lt_ready_by_document.

    ENDLOOP.

* Copy every auxiliary billing item without SKU consolidation

    LOOP AT it_billing_items INTO DATA(ls_billing_item).

      READ TABLE lt_ready_by_document
        WITH TABLE KEY
          source_billing_document =
            ls_billing_item-billing_document
        INTO DATA(ls_control_record).

      IF sy-subrc <> 0.

        CONTINUE.

      ENDIF.

* The item currency must match the control record

      IF ls_billing_item-transaction_currency <>
           ls_control_record-transaction_currency.

        CONTINUE.

      ENDIF.

* The manual-price condition currency must match the BDR currency

      IF ls_billing_item-condition_currency <>
           ls_control_record-transaction_currency.

        CONTINUE.

      ENDIF.

* Validate fields required by CreateFromExternalData

      IF ls_billing_item-sales_organization IS INITIAL
         OR ls_billing_item-product IS INITIAL
         OR ls_billing_item-plant IS INITIAL
         OR ls_billing_item-billing_quantity_unit IS INITIAL
         OR ls_billing_item-condition_type IS INITIAL
         OR ls_billing_item-condition_currency IS INITIAL.

        CONTINUE.

      ENDIF.

* Copy the source item exactly as it exists

      APPEND VALUE ty_condensed_item(

        sucursal =
          ls_control_record-sucursal

        company_code =
          ls_control_record-company_code

        source_billing_date =
          ls_control_record-source_billing_date

        transaction_currency =
          ls_control_record-transaction_currency

        sales_organization =
          ls_billing_item-sales_organization

        product =
          ls_billing_item-product

        item_description =
          ls_billing_item-item_description

        plant =
          ls_billing_item-plant

        billing_quantity_unit =
          ls_billing_item-billing_quantity_unit

        billing_quantity =
          ls_billing_item-billing_quantity

        net_amount =
          ls_billing_item-net_amount

        condition_type =
          ls_billing_item-condition_type

        condition_rate_amount =
          ls_billing_item-condition_rate_amount

        condition_currency =
          ls_billing_item-condition_currency

        condition_quantity =
          ls_billing_item-condition_quantity

        condition_quantity_unit =
          ls_billing_item-condition_quantity_unit

        first_billing_document =
          ls_billing_item-billing_document

        first_billing_document_item =
          ls_billing_item-billing_document_item

      ) TO rt_condensed_items.

    ENDLOOP.

* Return items in a deterministic order

    SORT rt_condensed_items BY
      sucursal
      company_code
      source_billing_date
      transaction_currency
      first_billing_document
      first_billing_document_item.

  ENDMETHOD.


  METHOD map_iso_units.

* Copy the condensed items before adding ISO codes

    rt_condensed_items =

      it_condensed_items.

    IF rt_condensed_items IS INITIAL.

      RETURN.

    ENDIF.

* Read only the unit mappings needed by the selected items

    SELECT

        unitofmeasure

          AS sap_unit,

        unitofmeasureisocode

          AS iso_unit

      FROM i_unitofmeasure

      FOR ALL ENTRIES IN @rt_condensed_items

      WHERE unitofmeasure =

              @rt_condensed_items-billing_quantity_unit

      INTO TABLE @DATA(lt_unit_mapping).

    SORT lt_unit_mapping BY

      sap_unit.

    DELETE ADJACENT DUPLICATES FROM lt_unit_mapping

      COMPARING sap_unit.

* Assign the corresponding ISO unit to every condensed item

    LOOP AT rt_condensed_items

      ASSIGNING FIELD-SYMBOL(<ls_condensed_item>).

      READ TABLE lt_unit_mapping

        WITH KEY

          sap_unit =

            <ls_condensed_item>-billing_quantity_unit

        INTO DATA(ls_unit_mapping)

        BINARY SEARCH.

      IF sy-subrc = 0.

        <ls_condensed_item>-billing_quantity_unit_iso =

          ls_unit_mapping-iso_unit.

      ELSE.

        CLEAR

          <ls_condensed_item>-billing_quantity_unit_iso.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD build_bdr_json.

* Generate one payload for every BDR grouping key

    IF it_condensed_items IS INITIAL.
      RETURN.
    ENDIF.

    LOOP AT it_condensed_items

      INTO DATA(ls_condensed_item)

      GROUP BY (

        sucursal =

          ls_condensed_item-sucursal

        company_code =

          ls_condensed_item-company_code

        billing_date =

          ls_condensed_item-source_billing_date

        transaction_currency =

          ls_condensed_item-transaction_currency

      )

      ASCENDING

      INTO DATA(ls_bdr_group).

      DATA:

        lv_items_json
          TYPE string,

        lv_item_json
          TYPE string,

        lv_item_pricing_json
          TYPE string,

        lv_payment_pricing_json
          TYPE string,

        lv_payment_json
          TYPE string,

        lv_reference_document
          TYPE zbc_billcons-source_billing_document,

        lv_item_counter
          TYPE i,

        lv_reference_item
          TYPE n LENGTH 6,

        lv_billing_date_iso
          TYPE string,

        lv_quantity_text
          TYPE string,

        lv_condition_rate_text
          TYPE string,

        lv_condition_quantity_text
          TYPE string,

        lv_payment_amount_text
          TYPE string,

        lv_item_description
          TYPE string.

      CLEAR:

        lv_items_json,

        lv_payment_pricing_json,

        lv_reference_document,

        lv_item_counter.

      lv_billing_date_iso =

        |{ ls_bdr_group-billing_date DATE = ISO }|.

* Build the aggregated payment-condition JSON for this BDR group

      LOOP AT it_payments

        INTO DATA(ls_payment)

        WHERE sucursal =

                ls_bdr_group-sucursal

          AND company_code =

                ls_bdr_group-company_code

          AND billing_date =

                ls_bdr_group-billing_date

          AND transaction_currency =

                ls_bdr_group-transaction_currency.

        IF ls_payment-condition_type IS INITIAL

           OR ls_payment-condition_amount = 0.

          CONTINUE.

        ENDIF.

* Produce a JSON-compatible payment amount

        lv_payment_amount_text =

          |{ ls_payment-condition_amount NUMBER = RAW }|.

* Build one payment pricing element

        lv_payment_json =

          `{` &&

            `"ConditionType":"` &&

              ls_payment-condition_type && `",` &&

            `"ConditionRateAmount":` &&

              lv_payment_amount_text && `,` &&

            `"ConditionCurrency":"` &&

              ls_payment-condition_currency && `"` &&

          `}`.

* Separate multiple payment conditions with commas

        IF lv_payment_pricing_json IS INITIAL.

          lv_payment_pricing_json =

            lv_payment_json.

        ELSE.

          lv_payment_pricing_json =

            lv_payment_pricing_json &&

            `,` &&

            lv_payment_json.

        ENDIF.

      ENDLOOP.

* Build all source billing items belonging to this BDR group

      LOOP AT GROUP ls_bdr_group

        INTO DATA(ls_group_item).

        lv_item_counter =

          lv_item_counter + 1.

        lv_reference_item =

          lv_item_counter.

* Use the first auxiliary invoice as the billable-document reference

        IF lv_reference_document IS INITIAL.

          lv_reference_document =

            ls_group_item-first_billing_document.

        ENDIF.

* Produce JSON-compatible numeric values

        lv_quantity_text =

          |{ ls_group_item-billing_quantity NUMBER = RAW }|.

        lv_condition_rate_text =

          |{ ls_group_item-condition_rate_amount NUMBER = RAW }|.

* Build an API-compatible item description

        lv_item_description =

          build_item_description(

            iv_item_description =

              CONV string(
                ls_group_item-item_description
              )

            iv_billing_document =

              ls_group_item-first_billing_document

          ).

* Build the material price condition

        lv_item_pricing_json =

          `{` &&

            `"ConditionType":"` &&

              ls_group_item-condition_type && `",` &&

            `"ConditionRateAmount":` &&

              lv_condition_rate_text && `,` &&

            `"ConditionCurrency":"` &&

              ls_group_item-condition_currency && `"`.

* Add the price condition quantity when it is populated

        IF ls_group_item-condition_quantity IS NOT INITIAL.

          lv_condition_quantity_text =

            |{ ls_group_item-condition_quantity NUMBER = RAW }|.

          lv_item_pricing_json =

            lv_item_pricing_json &&

            `,"ConditionQuantity":` &&

            lv_condition_quantity_text.

        ENDIF.

        lv_item_pricing_json =

          lv_item_pricing_json &&

          `}`.

* Add consolidated payment conditions only to the first BDR item

        IF lv_item_counter = 1

           AND lv_payment_pricing_json IS NOT INITIAL.

           lv_item_pricing_json =

            lv_item_pricing_json &&

            `,` &&

            lv_payment_pricing_json.

        ENDIF.

* Build one complete BDR item

        lv_item_json =

          `{` &&

            `"ReferenceDocumentItem":"` &&

              lv_reference_item && `",` &&

            `"ReferenceDocumentItemText":"` &&

              lv_item_description && `",` &&

            `"SalesDocumentType":"` &&

              gc_sales_document_type && `",` &&

            `"SalesDocumentItemCategory":"` &&

              gc_item_category && `",` &&

            `"BillingDocumentRequestType":"` &&

              gc_bdr_type && `",` &&

            `"SalesOrganization":"` &&

              ls_group_item-sales_organization && `",` &&

            `"DistributionChannel":"` &&

              gc_distribution_channel && `",` &&

            `"Division":"` &&

              gc_division && `",` &&

            `"SoldToParty":"` &&

              ls_bdr_group-sucursal && `",` &&

            `"TransactionCurrency":"` &&

              ls_bdr_group-transaction_currency && `",` &&

            `"Product":"` &&

              ls_group_item-product && `",` &&

            `"Plant":"` &&

              ls_group_item-plant && `",` &&

            `"BillingQuantity":` &&

              lv_quantity_text && `,` &&

            `"BillingQuantityUnitSAPCode":"` &&

              ls_group_item-billing_quantity_unit && `",` &&

            `"BillingQuantityUnitISOCode":"` &&

              ls_group_item-billing_quantity_unit_iso && `",` &&

            `"BillingDocumentDate":"` &&

              lv_billing_date_iso && `",` &&

            `"_PricingElement":[` &&

              lv_item_pricing_json &&

            `]` &&

          `}`.

* Separate multiple BDR items with commas

        IF lv_items_json IS INITIAL.

          lv_items_json =

            lv_item_json.

        ELSE.

          lv_items_json =

            lv_items_json &&

            `,` &&

            lv_item_json.

        ENDIF.

      ENDLOOP.

* Build the complete CreateFromExternalData request body

      DATA(lv_payload_json) =

        `{` &&

          `"ReferenceLogicalSystem":"` &&

            gc_reference_logical_system && `",` &&

          `"_BillableDocument":[` &&

            `{` &&

              `"ReferenceDocument":"` &&

                lv_reference_document && `",` &&

              `"_Item":[` &&

                lv_items_json &&

              `]` &&

            `}` &&

          `]` &&

        `}`.

* Store the payload with its grouping information

      APPEND VALUE #(

        sucursal =

          ls_bdr_group-sucursal

        company_code =

          ls_bdr_group-company_code

        billing_date =

          ls_bdr_group-billing_date

        transaction_currency =

          ls_bdr_group-transaction_currency

        reference_document =

          lv_reference_document

        json =

          lv_payload_json

      ) TO rt_payloads.

    ENDLOOP.

  ENDMETHOD.


  METHOD fetch_csrf_token.

* Use the existing client so the token and cookies remain in one session

    CLEAR rv_csrf_token.

    IF io_http_client IS NOT BOUND.

      RETURN.

    ENDIF.

* Request a CSRF token from the OData service root

    DATA(lo_request) =

      io_http_client->get_http_request( ).

    lo_request->set_uri_path(

      i_uri_path = gc_token_path

    ).

    lo_request->set_header_field(

      i_name  = 'Accept'

      i_value = 'application/json'

    ).

    lo_request->set_header_field(

      i_name  = 'X-CSRF-Token'

      i_value = 'Fetch'

    ).

    DATA(lo_response) =

      io_http_client->execute(

        i_method = if_web_http_client=>get

      ).

* Return the token supplied by the remote service

    rv_csrf_token =

      lo_response->get_header_field(

        i_name = 'X-CSRF-Token'

      ).

  ENDMETHOD.
ENDCLASS.
