CLASS zcl_bc_bdr_http_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.

    CONSTANTS:
      gc_comm_scenario TYPE if_com_management=>ty_cscn_id
        VALUE 'ZCS_BDR_OUT',

      gc_comm_system TYPE if_com_management=>ty_cs_id
        VALUE 'ZBCBDR100',

      gc_service_id TYPE if_com_management=>ty_cscn_outb_srv_id
        VALUE 'Z_OUT_SRV_BDR_REST',

      gc_service_root TYPE string
        VALUE
          '/sap/opu/odata4/sap/api_billingdocumentrequest/srvd_a2x/sap/billingdocumentrequest/0001',

      gc_action_path TYPE string
        VALUE
          '/sap/opu/odata4/sap/api_billingdocumentrequest/srvd_a2x/sap/billingdocumentrequest/0001/BillingDocumentRequest/SAP__self.CreateFromExternalData'.

ENDCLASS.



CLASS ZCL_BC_BDR_HTTP_TEST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA:
      lo_http_client TYPE REF TO if_web_http_client,
      lv_csrf_token TYPE string,
      lv_json       TYPE string.

    TRY.

*---------------------------------------------------------------*
* Create destination from the communication arrangement
*---------------------------------------------------------------*
        DATA(lo_destination) =
          cl_http_destination_provider=>create_by_comm_arrangement(
            comm_scenario  = gc_comm_scenario
            comm_system_id = gc_comm_system
            service_id     = gc_service_id
          ).

        lo_http_client =
          cl_web_http_client_manager=>create_by_http_destination(
            i_destination = lo_destination
          ).

*---------------------------------------------------------------*
* Fetch CSRF token
*---------------------------------------------------------------*
        DATA(lo_request) =
          lo_http_client->get_http_request( ).

        lo_request->set_uri_path(
          i_uri_path = gc_service_root
        ).

        lo_request->set_header_field(
          i_name  = 'Accept'
          i_value = 'application/json'
        ).

        lo_request->set_header_field(
          i_name  = 'X-CSRF-Token'
          i_value = 'Fetch'
        ).

        DATA(lo_token_response) =
          lo_http_client->execute(
            i_method = if_web_http_client=>get
          ).

        DATA(ls_token_status) =
          lo_token_response->get_status( ).

        lv_csrf_token =
          lo_token_response->get_header_field(
            i_name = 'X-CSRF-Token'
          ).

        out->write(
          |Token request HTTP status: { ls_token_status-code }|
        ).

        IF lv_csrf_token IS INITIAL.

          out->write(
            |No CSRF token was returned|
          ).

          out->write(
            lo_token_response->get_text( )
          ).

          lo_http_client->close( ).
          RETURN.

        ENDIF.

*---------------------------------------------------------------*
* Exact payload already tested successfully in Postman
*---------------------------------------------------------------*
        lv_json =
          `{` &&
          `"ReferenceLogicalSystem":"ZBCBDR100",` &&
          `"_BillableDocument":[` &&
            `{` &&
              `"ReferenceDocument":"90022249",` &&
              `"_Item":[` &&
                `{` &&
                  `"ReferenceDocumentItem":"000001",` &&
                  `"ReferenceDocumentItemText":"90022249/000001",` &&
                  `"SalesDocumentType":"EO01",` &&
                  `"SalesDocumentItemCategory":"ED01",` &&
                  `"BillingDocumentRequestType":"BDR1",` &&
                  `"SalesOrganization":"PLFN",` &&
                  `"DistributionChannel":"10",` &&
                  `"Division":"00",` &&
                  `"SoldToParty":"N001",` &&
                  `"TransactionCurrency":"MXN",` &&
                  `"Product":"A00182",` &&
                  `"Plant":"N001",` &&
                  `"BillingQuantity":10,` &&
                  `"BillingQuantityUnitSAPCode":"KG",` &&
                  `"BillingQuantityUnitISOCode":"KGM",` &&
                  `"BillingDocumentDate":"2026-08-27",` &&
                  `"_PricingElement":[` &&
                    `{` &&
                      `"ConditionType":"PPR0",` &&
                      `"ConditionRateAmount":400.00,` &&
                      `"ConditionCurrency":"MXN"` &&
                    `}` &&
                  `]` &&
                `},` &&
                `{` &&
                  `"ReferenceDocumentItem":"000002",` &&
                  `"ReferenceDocumentItemText":"90022377/000001",` &&
                  `"SalesDocumentType":"EO01",` &&
                  `"SalesDocumentItemCategory":"ED01",` &&
                  `"BillingDocumentRequestType":"BDR1",` &&
                  `"SalesOrganization":"PLFN",` &&
                  `"DistributionChannel":"10",` &&
                  `"Division":"00",` &&
                  `"SoldToParty":"N001",` &&
                  `"TransactionCurrency":"MXN",` &&
                  `"Product":"A00184",` &&
                  `"Plant":"N001",` &&
                  `"BillingQuantity":20,` &&
                  `"BillingQuantityUnitSAPCode":"KG",` &&
                  `"BillingQuantityUnitISOCode":"KGM",` &&
                  `"BillingDocumentDate":"2026-08-27",` &&
                  `"_PricingElement":[` &&
                    `{` &&
                      `"ConditionType":"PPR0",` &&
                      `"ConditionRateAmount":207.00,` &&
                      `"ConditionCurrency":"MXN"` &&
                    `}` &&
                  `]` &&
                `}` &&
              `]` &&
            `}` &&
          `]` &&
          `}`.

*---------------------------------------------------------------*
* Prepare POST request
*---------------------------------------------------------------*
        lo_request =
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
          i_text = lv_json
        ).

*---------------------------------------------------------------*
* Execute BDR creation
*---------------------------------------------------------------*
        DATA(lo_post_response) =
          lo_http_client->execute(
            i_method = if_web_http_client=>post
          ).

        DATA(ls_post_status) =
          lo_post_response->get_status( ).

        DATA(lv_response_json) =
          lo_post_response->get_text( ).

        out->write(
          |POST HTTP status: { ls_post_status-code } { ls_post_status-reason }|
        ).

        out->write(
          lv_response_json
        ).

        lo_http_client->close( ).

      CATCH cx_http_dest_provider_error INTO DATA(lx_destination).

        out->write(
          |Destination error: { lx_destination->get_text( ) }|
        ).

      CATCH cx_web_http_client_error INTO DATA(lx_http).

        out->write(
          |HTTP client error: { lx_http->get_text( ) }|
        ).

      CATCH cx_root INTO DATA(lx_root).

        out->write(
          |Unexpected error: { lx_root->get_text( ) }|
        ).

    ENDTRY.

  ENDMETHOD.
ENDCLASS.
