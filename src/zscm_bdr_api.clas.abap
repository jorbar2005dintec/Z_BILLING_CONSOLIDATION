"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>com.sap.gateway.srvd_a2x.api_billingdocumentrequest.v0001</em>
CLASS zscm_bdr_api DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type REFERENCE_LOGICAL_SYSTEM
        reference_logical_system TYPE c LENGTH 10,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Types for primitive collection fields</p>
      BEGIN OF tys_types_for_prim_colls,
        "! additionalTargets
        "! Used for TYS_SAP_MESSAGE-ADDITIONAL_TARGETS
        additional_targets TYPE string,
      END OF tys_types_for_prim_colls.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of D_BDRCRTE_FRM_EXT_BLLBLE_D</p>
      BEGIN OF tys_value_controls_1,
        "! BILLING_DOCUMENT_DATE
        billing_document_date  TYPE /iwbep/v4_value_control,
        "! SERVICES_RENDERED_DATE
        services_rendered_date TYPE /iwbep/v4_value_control,
        "! PRICING_DATE
        pricing_date           TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_1.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of D_BDRCRTE_FRM_EXT_PARTNER</p>
      BEGIN OF tys_value_controls_2,
        "! BUSINESS_PARTNER_ADDRESS_U
        business_partner_address_u TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_2.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtPartnerPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_partner,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_2,
        "! PartnerFunction
        partner_function           TYPE c LENGTH 2,
        "! Customer
        customer                   TYPE c LENGTH 10,
        "! BusinessPartnerAddressUUID
        business_partner_address_u TYPE sysuuid_x16,
        "! ContactPerson
        contact_person             TYPE c LENGTH 10,
        "! Personnel
        personnel                  TYPE c LENGTH 8,
        "! Supplier
        supplier                   TYPE c LENGTH 10,
      END OF tys_d_bdrcrte_frm_ext_partner,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtPartnerPP</p>
      tyt_d_bdrcrte_frm_ext_partner TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_partner WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtPrcgElmntPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_prcg_elm,
        "! ConditionType
        condition_type             TYPE c LENGTH 4,
        "! ConditionRateAmount
        condition_rate_amount      TYPE p LENGTH 13 DECIMALS 9,
        "! ConditionCurrency
        condition_currency         TYPE c LENGTH 3,
        "! ConditionQuantity
        condition_quantity         TYPE p LENGTH 3 DECIMALS 0,
        "! ConditionQuantitySAPUnit
        condition_quantity_sapunit TYPE c LENGTH 3,
        "! ConditionQuantityISOUnit
        condition_quantity_isounit TYPE c LENGTH 3,
        "! ConditionRateRatio
        condition_rate_ratio       TYPE p LENGTH 13 DECIMALS 9,
        "! ConditionRateRatioUnitSAPCode
        condition_rate_ratio_unit  TYPE c LENGTH 3,
        "! ConditionRateRatioUnitISOCode
        condition_rate_ratio_uni_2 TYPE c LENGTH 3,
      END OF tys_d_bdrcrte_frm_ext_prcg_elm,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtPrcgElmntPP</p>
      tyt_d_bdrcrte_frm_ext_prcg_elm TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_prcg_elm WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtTextPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_text_pp,
        "! LongTextID
        long_text_id TYPE c LENGTH 4,
        "! Language
        language     TYPE c LENGTH 2,
        "! LongText
        long_text    TYPE string,
      END OF tys_d_bdrcrte_frm_ext_text_pp,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtTextPP</p>
      tyt_d_bdrcrte_frm_ext_text_pp TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_text_pp WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtBllbleDocItemPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_bllble_d,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_1,
        "! ReferenceDocumentItem
        reference_document_item    TYPE c LENGTH 6,
        "! SalesDocumentType
        sales_document_type        TYPE c LENGTH 4,
        "! SalesDocumentItemCategory
        sales_document_item_catego TYPE c LENGTH 4,
        "! ReferenceDocumentItemText
        reference_document_item_te TYPE c LENGTH 40,
        "! BillingDocumentRequestType
        billing_document_request_t TYPE c LENGTH 4,
        "! SalesOrganization
        sales_organization         TYPE c LENGTH 4,
        "! DistributionChannel
        distribution_channel       TYPE c LENGTH 2,
        "! Division
        division                   TYPE c LENGTH 2,
        "! BillingDocumentDate
        billing_document_date      TYPE datn,
        "! SoldToParty
        sold_to_party              TYPE c LENGTH 10,
        "! TransactionCurrency
        transaction_currency       TYPE c LENGTH 3,
        "! TaxDepartureCountry
        tax_departure_country      TYPE c LENGTH 3,
        "! PurchaseOrderByCustomer
        purchase_order_by_customer TYPE c LENGTH 35,
        "! CustomerPaymentTerms
        customer_payment_terms     TYPE c LENGTH 4,
        "! PaymentMethod
        payment_method             TYPE c LENGTH 1,
        "! Product
        product                    TYPE c LENGTH 18,
        "! IncotermsClassification
        incoterms_classification   TYPE c LENGTH 3,
        "! IncotermsTransferLocation
        incoterms_transfer_locatio TYPE c LENGTH 28,
        "! IncotermsVersion
        incoterms_version          TYPE c LENGTH 4,
        "! IncotermsLocation1
        incoterms_location_1       TYPE c LENGTH 70,
        "! IncotermsLocation2
        incoterms_location_2       TYPE c LENGTH 70,
        "! MatlAccountAssignmentGroup
        matl_account_assignment_gr TYPE c LENGTH 2,
        "! BillingQuantity
        billing_quantity           TYPE p LENGTH 7 DECIMALS 3,
        "! BillingQuantityUnitSAPCode
        billing_quantity_unit_sapc TYPE c LENGTH 3,
        "! BillingQuantityUnitISOCode
        billing_quantity_unit_isoc TYPE c LENGTH 3,
        "! ServicesRenderedDate
        services_rendered_date     TYPE datn,
        "! PricingDate
        pricing_date               TYPE datn,
        "! AbsltPriceDetnExchangeRate
        abslt_price_detn_exchange  TYPE p LENGTH 5 DECIMALS 5,
        "! PriceDetnExchRateIsIndrctQtan
        price_detn_exch_rate_is_in TYPE abap_bool,
        "! TaxJurisdiction
        tax_jurisdiction           TYPE c LENGTH 15,
        "! ProductTaxClassification1
        product_tax_classification TYPE c LENGTH 1,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! DepartureCountry
        departure_country          TYPE c LENGTH 3,
        "! ProfitCenter
        profit_center              TYPE c LENGTH 10,
        "! ContractAccount
        contract_account           TYPE c LENGTH 12,
        "! CostCenter
        cost_center                TYPE c LENGTH 10,
        "! WBSElementExternalID
        wbselement_external_id     TYPE c LENGTH 24,
        "! SEPAMandate
        sepamandate                TYPE c LENGTH 35,
        "! _Partner
        partner                    TYPE tyt_d_bdrcrte_frm_ext_partner,
        "! _PricingElement
        pricing_element            TYPE tyt_d_bdrcrte_frm_ext_prcg_elm,
        "! _Text
        text                       TYPE tyt_d_bdrcrte_frm_ext_text_pp,
      END OF tys_d_bdrcrte_frm_ext_bllble_d,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtBllbleDocItemPP</p>
      tyt_d_bdrcrte_frm_ext_bllble_d TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_bllble_d WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of D_BDRCRTE_FRM_EXT_PAYT_CAR</p>
      BEGIN OF tys_value_controls_3,
        "! EPAYT_VALIDITY_START_DATE
        epayt_validity_start_date TYPE /iwbep/v4_value_control,
        "! EPAYT_VALIDITY_END_DATE
        epayt_validity_end_date   TYPE /iwbep/v4_value_control,
        "! AUTHORIZATION_DATE
        authorization_date        TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_3.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtPaytCardPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_payt_car,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_3,
        "! ElectronicPaymentType
        electronic_payment_type    TYPE c LENGTH 4,
        "! EPaytByDigitalPaymentSrvc
        epayt_by_digital_payment_s TYPE c LENGTH 25,
        "! ElectronicPayment
        electronic_payment         TYPE c LENGTH 25,
        "! EPaytValidityStartDate
        epayt_validity_start_date  TYPE datn,
        "! EPaytValidityEndDate
        epayt_validity_end_date    TYPE datn,
        "! ElectronicPaymentHolderName
        electronic_payment_holder  TYPE c LENGTH 40,
        "! AuthorizedAmountInAuthznCrcy
        authorized_amount_in_authz TYPE decfloat16,
        "! AuthorizationCurrency
        authorization_currency     TYPE c LENGTH 3,
        "! AuthorizationDate
        authorization_date         TYPE datn,
        "! AuthorizationTime
        authorization_time         TYPE timn,
        "! AuthorizationByDigitalPaytSrvc
        authorization_by_digital_p TYPE c LENGTH 10,
        "! AuthorizationByAcquirer
        authorization_by_acquirer  TYPE c LENGTH 15,
        "! MerchantByClearingHouse
        merchant_by_clearing_house TYPE c LENGTH 15,
        "! PreauthorizationIsRequested
        preauthorization_is_reques TYPE abap_bool,
        "! PaymentServiceProvider
        payment_service_provider   TYPE c LENGTH 4,
        "! PaymentByPaymentServicePrvdr
        payment_by_payment_service TYPE c LENGTH 40,
        "! TransactionByPaytSrvcPrvdr
        transaction_by_payt_srvc_p TYPE c LENGTH 40,
      END OF tys_d_bdrcrte_frm_ext_payt_car,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtPaytCardPP</p>
      tyt_d_bdrcrte_frm_ext_payt_car TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_payt_car WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtBllbleDocPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_bllble_2,
        "! ReferenceDocument
        reference_document TYPE c LENGTH 10,
        "! _Item
        item               TYPE tyt_d_bdrcrte_frm_ext_bllble_d,
        "! _PaymentCard
        payment_card       TYPE tyt_d_bdrcrte_frm_ext_payt_car,
        "! _Text
        text               TYPE tyt_d_bdrcrte_frm_ext_text_pp,
      END OF tys_d_bdrcrte_frm_ext_bllble_2,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtBllbleDocPP</p>
      tyt_d_bdrcrte_frm_ext_bllble_2 TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_bllble_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">D_BDRCrteFrmExtDataControlPP</p>
      BEGIN OF tys_d_bdrcrte_frm_ext_data_con,
        "! BillableDocValidityIsChecked
        billable_doc_validity_is_c TYPE abap_bool,
      END OF tys_d_bdrcrte_frm_ext_data_con,
      "! <p class="shorttext synchronized">List of D_BDRCrteFrmExtDataControlPP</p>
      tyt_d_bdrcrte_frm_ext_data_con TYPE STANDARD TABLE OF tys_d_bdrcrte_frm_ext_data_con WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of SAP_MESSAGE</p>
      BEGIN OF tys_value_controls_4,
        "! TARGET
        target       TYPE /iwbep/v4_value_control,
        "! LONGTEXT_URL
        longtext_url TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_4.

    TYPES:
      "! <p class="shorttext synchronized">SAP__Message</p>
      BEGIN OF tys_sap_message,
        "! <em>Value Control Structure</em>
        value_controls     TYPE tys_value_controls_4,
        "! code
        code               TYPE string,
        "! message
        message            TYPE string,
        "! target
        target             TYPE string,
        "! additionalTargets
        additional_targets TYPE STANDARD TABLE OF tys_types_for_prim_colls-additional_targets WITH DEFAULT KEY,
        "! transition
        transition         TYPE abap_bool,
        "! numericSeverity
        numeric_severity   TYPE int1,
        "! longtextUrl
        longtext_url       TYPE string,
      END OF tys_sap_message,
      "! <p class="shorttext synchronized">List of SAP__Message</p>
      tyt_sap_message TYPE STANDARD TABLE OF tys_sap_message WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BILLING_DOCUMENT_REQUEST_3</p>
      BEGIN OF tys_value_controls_5,
        "! CREATION_DATE
        creation_date              TYPE /iwbep/v4_value_control,
        "! SERVICES_RENDERED_DATE
        services_rendered_date     TYPE /iwbep/v4_value_control,
        "! PRICING_DATE
        pricing_date               TYPE /iwbep/v4_value_control,
        "! BILLING_PERIOD_OF_PERF_STA
        billing_period_of_perf_sta TYPE /iwbep/v4_value_control,
        "! BILLING_PERIOD_OF_PERF_END
        billing_period_of_perf_end TYPE /iwbep/v4_value_control,
        "! PRICE_DETN_EXCHANGE_RATE_D
        price_detn_exchange_rate_d TYPE /iwbep/v4_value_control,
        "! HIGHER_LEVEL_ITEM
        higher_level_item          TYPE /iwbep/v4_value_control,
        "! ITEM_PARTNER
        item_partner               TYPE /iwbep/v4_value_control,
        "! ITEM_TEXT
        item_text                  TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_5.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BILLING_DOCUMENT_REQUEST_4</p>
      BEGIN OF tys_value_controls_6,
        "! CREATION_DATE
        creation_date         TYPE /iwbep/v4_value_control,
        "! LAST_CHANGE_DATE
        last_change_date      TYPE /iwbep/v4_value_control,
        "! LAST_CHANGE_DATE_TIME
        last_change_date_time TYPE /iwbep/v4_value_control,
        "! BILLING_DOCUMENT_DATE
        billing_document_date TYPE /iwbep/v4_value_control,
        "! FIXED_VALUE_DATE
        fixed_value_date      TYPE /iwbep/v4_value_control,
        "! EXCHANGE_RATE_DATE
        exchange_rate_date    TYPE /iwbep/v4_value_control,
        "! ITEM
        item                  TYPE /iwbep/v4_value_control,
        "! PARTNER
        partner               TYPE /iwbep/v4_value_control,
        "! TEXT
        text                  TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_6.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BILLING_DOCUMENT_REQUEST_5</p>
      BEGIN OF tys_value_controls_7,
        "! CUSTOMER
        customer                   TYPE /iwbep/v4_value_control,
        "! SUPPLIER
        supplier                   TYPE /iwbep/v4_value_control,
        "! PERSONNEL
        personnel                  TYPE /iwbep/v4_value_control,
        "! CONTACT_PERSON
        contact_person             TYPE /iwbep/v4_value_control,
        "! BUSINESS_PARTNER_ADDRESS_U
        business_partner_address_u TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_7.

    TYPES:
      "! <p class="shorttext synchronized">Value Control Structure of BILLING_DOCUMENT_REQUEST_6</p>
      BEGIN OF tys_value_controls_8,
        "! CUSTOMER
        customer                   TYPE /iwbep/v4_value_control,
        "! SUPPLIER
        supplier                   TYPE /iwbep/v4_value_control,
        "! PERSONNEL
        personnel                  TYPE /iwbep/v4_value_control,
        "! CONTACT_PERSON
        contact_person             TYPE /iwbep/v4_value_control,
        "! BUSINESS_PARTNER_ADDRESS_U
        business_partner_address_u TYPE /iwbep/v4_value_control,
      END OF tys_value_controls_8.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of action CreateFromExternalData</p>
      "! <em>with the internal name</em> CREATE_FROM_EXTERNAL_DATA
      BEGIN OF tys_parameters_1,
        "! ReferenceLogicalSystem
        reference_logical_system TYPE c LENGTH 10,
        "! _BillableDocument
        billable_document        TYPE tyt_d_bdrcrte_frm_ext_bllble_2,
        "! _Control
        control                  TYPE tys_d_bdrcrte_frm_ext_data_con,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BillingDocumentRequestItem_Type</p>
      BEGIN OF tys_billing_document_request_3,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_5,
        "! <em>Key property</em> BillingDocumentRequest
        billing_document_request   TYPE c LENGTH 10,
        "! <em>Key property</em> BillingDocumentRequestItem
        billing_document_request_i TYPE c LENGTH 6,
        "! SalesDocumentItemCategory
        sales_document_item_catego TYPE c LENGTH 4,
        "! SalesDocumentItemType
        sales_document_item_type   TYPE c LENGTH 1,
        "! ReturnItemProcessingType
        return_item_processing_typ TYPE c LENGTH 1,
        "! CreatedByUser
        created_by_user            TYPE c LENGTH 12,
        "! CreationDate
        creation_date              TYPE datn,
        "! CreationTime
        creation_time              TYPE timn,
        "! ReferenceLogicalSystem
        reference_logical_system   TYPE c LENGTH 10,
        "! OrganizationDivision
        organization_division      TYPE c LENGTH 2,
        "! Division
        division                   TYPE c LENGTH 2,
        "! SalesOffice
        sales_office               TYPE c LENGTH 4,
        "! Product
        product                    TYPE c LENGTH 18,
        "! InternationalArticleNumber
        international_article_numb TYPE c LENGTH 18,
        "! PricingReferenceMaterial
        pricing_reference_material TYPE c LENGTH 18,
        "! ProductHierarchyNode
        product_hierarchy_node     TYPE c LENGTH 18,
        "! ProductGroup
        product_group              TYPE c LENGTH 9,
        "! AdditionalMaterialGroup1
        additional_material_group  TYPE c LENGTH 3,
        "! AdditionalMaterialGroup2
        additional_material_grou_2 TYPE c LENGTH 3,
        "! AdditionalMaterialGroup3
        additional_material_grou_3 TYPE c LENGTH 3,
        "! AdditionalMaterialGroup4
        additional_material_grou_4 TYPE c LENGTH 3,
        "! AdditionalMaterialGroup5
        additional_material_grou_5 TYPE c LENGTH 3,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! StorageLocation
        storage_location           TYPE c LENGTH 4,
        "! BillingDocumentRequestItemText
        billing_document_request_2 TYPE c LENGTH 40,
        "! ServicesRenderedDate
        services_rendered_date     TYPE datn,
        "! BillingQuantity
        billing_quantity           TYPE p LENGTH 7 DECIMALS 3,
        "! BillingQuantityUnitSAPCode
        billing_quantity_unit_sapc TYPE c LENGTH 3,
        "! BillingQuantityUnitISOCode
        billing_quantity_unit_isoc TYPE c LENGTH 3,
        "! BillingQuantityInBaseUnit
        billing_quantity_in_base_u TYPE p LENGTH 7 DECIMALS 3,
        "! BaseUnitSAPCode
        base_unit_sapcode          TYPE c LENGTH 3,
        "! BaseUnitISOCode
        base_unit_isocode          TYPE c LENGTH 3,
        "! MRPRequiredQuantityInBaseUnit
        mrprequired_quantity_in_ba TYPE p LENGTH 7 DECIMALS 3,
        "! BillingToBaseQuantityDnmntr
        billing_to_base_quantity_d TYPE p LENGTH 3 DECIMALS 0,
        "! BillingToBaseQuantityNmrtr
        billing_to_base_quantity_n TYPE p LENGTH 3 DECIMALS 0,
        "! ItemGrossWeight
        item_gross_weight          TYPE p LENGTH 8 DECIMALS 3,
        "! ItemNetWeight
        item_net_weight            TYPE p LENGTH 8 DECIMALS 3,
        "! ItemWeightUnitSAPCode
        item_weight_unit_sapcode   TYPE c LENGTH 3,
        "! ItemWeightUnitISOCode
        item_weight_unit_isocode   TYPE c LENGTH 3,
        "! ItemVolume
        item_volume                TYPE p LENGTH 8 DECIMALS 3,
        "! ItemVolumeUnitSAPCode
        item_volume_unit_sapcode   TYPE c LENGTH 3,
        "! ItemVolumeUnitISOCode
        item_volume_unit_isocode   TYPE c LENGTH 3,
        "! NetAmount
        net_amount                 TYPE decfloat16,
        "! TransactionCurrency
        transaction_currency       TYPE c LENGTH 3,
        "! GrossAmount
        gross_amount               TYPE decfloat16,
        "! PricingDate
        pricing_date               TYPE datn,
        "! AbsltPriceDetnExchangeRate
        abslt_price_detn_exchange  TYPE p LENGTH 5 DECIMALS 5,
        "! PriceDetnExchRateIsIndrctQtan
        price_detn_exch_rate_is_in TYPE abap_bool,
        "! PricingScaleQuantityInBaseUnit
        pricing_scale_quantity_in  TYPE p LENGTH 7 DECIMALS 3,
        "! TaxAmount
        tax_amount                 TYPE decfloat16,
        "! CostAmount
        cost_amount                TYPE decfloat16,
        "! Subtotal1Amount
        subtotal_1_amount          TYPE decfloat16,
        "! Subtotal2Amount
        subtotal_2_amount          TYPE decfloat16,
        "! Subtotal3Amount
        subtotal_3_amount          TYPE decfloat16,
        "! Subtotal4Amount
        subtotal_4_amount          TYPE decfloat16,
        "! Subtotal5Amount
        subtotal_5_amount          TYPE decfloat16,
        "! Subtotal6Amount
        subtotal_6_amount          TYPE decfloat16,
        "! StatisticalValueControl
        statistical_value_control  TYPE c LENGTH 1,
        "! CashDiscountIsDeductible
        cash_discount_is_deductibl TYPE abap_bool,
        "! TimeSheetOvertimeCategory
        time_sheet_overtime_catego TYPE c LENGTH 4,
        "! DepartureCountry
        departure_country          TYPE c LENGTH 3,
        "! TaxJurisdiction
        tax_jurisdiction           TYPE c LENGTH 15,
        "! ProductTaxClassification1
        product_tax_classification TYPE c LENGTH 1,
        "! ProductTaxClassification2
        product_tax_classificati_2 TYPE c LENGTH 1,
        "! ProductTaxClassification3
        product_tax_classificati_3 TYPE c LENGTH 1,
        "! ProductTaxClassification4
        product_tax_classificati_4 TYPE c LENGTH 1,
        "! ProductTaxClassification5
        product_tax_classificati_5 TYPE c LENGTH 1,
        "! ProductTaxClassification6
        product_tax_classificati_6 TYPE c LENGTH 1,
        "! ProductTaxClassification7
        product_tax_classificati_7 TYPE c LENGTH 1,
        "! ProductTaxClassification8
        product_tax_classificati_8 TYPE c LENGTH 1,
        "! ProductTaxClassification9
        product_tax_classificati_9 TYPE c LENGTH 1,
        "! BillgDocReqBillgSts
        billg_doc_req_billg_sts    TYPE c LENGTH 1,
        "! BusinessArea
        business_area              TYPE c LENGTH 4,
        "! ProfitCenter
        profit_center              TYPE c LENGTH 10,
        "! BillingPeriodOfPerfStartDate
        billing_period_of_perf_sta TYPE datn,
        "! BillingPeriodOfPerfEndDate
        billing_period_of_perf_end TYPE datn,
        "! WBSElementExternalID
        wbselement_external_id     TYPE c LENGTH 24,
        "! ProviderContract
        provider_contract          TYPE c LENGTH 20,
        "! ProviderContractItem
        provider_contract_item     TYPE c LENGTH 6,
        "! ControllingArea
        controlling_area           TYPE c LENGTH 4,
        "! CostCenter
        cost_center                TYPE c LENGTH 10,
        "! PriceDetnExchangeRateDate
        price_detn_exchange_rate_d TYPE datn,
        "! MatlAccountAssignmentGroup
        matl_account_assignment_gr TYPE c LENGTH 2,
        "! ReferenceDocument
        reference_document         TYPE c LENGTH 10,
        "! ReferenceDocumentItem
        reference_document_item    TYPE c LENGTH 6,
        "! ReferenceDocSDDocCategory
        reference_doc_sddoc_catego TYPE c LENGTH 4,
        "! SalesDocument
        sales_document             TYPE c LENGTH 10,
        "! SalesDocumentItem
        sales_document_item        TYPE c LENGTH 6,
        "! SalesSDDocumentCategory
        sales_sddocument_category  TYPE c LENGTH 4,
        "! HigherLevelItem
        higher_level_item          TYPE c LENGTH 6,
        "! BillgDocRequestItemInPartSgmt
        billg_doc_request_item_in  TYPE c LENGTH 6,
        "! SalesGroup
        sales_group                TYPE c LENGTH 3,
        "! ItemIsRelevantForCredit
        item_is_relevant_for_credi TYPE abap_bool,
        "! CreditRelatedPrice
        credit_related_price       TYPE decfloat16,
        "! ServiceDocumentType
        service_document_type      TYPE c LENGTH 4,
        "! ServiceDocument
        service_document           TYPE c LENGTH 10,
        "! ServiceDocumentItem
        service_document_item      TYPE c LENGTH 6,
        "! BusinessSolutionOrder
        business_solution_order    TYPE c LENGTH 10,
        "! BusinessSolutionOrderItem
        business_solution_order_it TYPE c LENGTH 6,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_billing_document_request_3,
      "! <p class="shorttext synchronized">List of BillingDocumentRequestItem_Type</p>
      tyt_billing_document_request_3 TYPE STANDARD TABLE OF tys_billing_document_request_3 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BillingDocumentRequest_Type</p>
      BEGIN OF tys_billing_document_request_4,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_6,
        "! <em>Key property</em> BillingDocumentRequest
        billing_document_request   TYPE c LENGTH 10,
        "! SDDocumentCategory
        sddocument_category        TYPE c LENGTH 4,
        "! BillingDocumentRequestType
        billing_document_request_t TYPE c LENGTH 4,
        "! ProposedBillingDocumentType
        proposed_billing_document  TYPE c LENGTH 4,
        "! CreatedByUser
        created_by_user            TYPE c LENGTH 12,
        "! CreationDate
        creation_date              TYPE datn,
        "! CreationTime
        creation_time              TYPE timn,
        "! LastChangeDate
        last_change_date           TYPE datn,
        "! LastChangeDateTime
        last_change_date_time      TYPE timestampl,
        "! LogicalSystem
        logical_system             TYPE c LENGTH 10,
        "! SalesOrganization
        sales_organization         TYPE c LENGTH 4,
        "! DistributionChannel
        distribution_channel       TYPE c LENGTH 2,
        "! Division
        division                   TYPE c LENGTH 2,
        "! BillingDocumentDate
        billing_document_date      TYPE datn,
        "! BillgDocReqCombinationCriteria
        billg_doc_req_combination  TYPE c LENGTH 40,
        "! TotalNetAmount
        total_net_amount           TYPE decfloat16,
        "! TransactionCurrency
        transaction_currency       TYPE c LENGTH 3,
        "! TotalTaxAmount
        total_tax_amount           TYPE decfloat16,
        "! TotalGrossAmount
        total_gross_amount         TYPE decfloat16,
        "! CustomerPriceGroup
        customer_price_group       TYPE c LENGTH 2,
        "! PriceListType
        price_list_type            TYPE c LENGTH 2,
        "! TaxDepartureCountry
        tax_departure_country      TYPE c LENGTH 3,
        "! VATRegistration
        vatregistration            TYPE c LENGTH 20,
        "! VATRegistrationOrigin
        vatregistration_origin     TYPE c LENGTH 1,
        "! VATRegistrationCountry
        vatregistration_country    TYPE c LENGTH 3,
        "! CustomerTaxClassification1
        customer_tax_classificatio TYPE c LENGTH 1,
        "! CustomerTaxClassification2
        customer_tax_classificat_2 TYPE c LENGTH 1,
        "! CustomerTaxClassification3
        customer_tax_classificat_3 TYPE c LENGTH 1,
        "! CustomerTaxClassification4
        customer_tax_classificat_4 TYPE c LENGTH 1,
        "! CustomerTaxClassification5
        customer_tax_classificat_5 TYPE c LENGTH 1,
        "! CustomerTaxClassification6
        customer_tax_classificat_6 TYPE c LENGTH 1,
        "! CustomerTaxClassification7
        customer_tax_classificat_7 TYPE c LENGTH 1,
        "! CustomerTaxClassification8
        customer_tax_classificat_8 TYPE c LENGTH 1,
        "! CustomerTaxClassification9
        customer_tax_classificat_9 TYPE c LENGTH 1,
        "! SDPricingProcedure
        sdpricing_procedure        TYPE c LENGTH 6,
        "! IncotermsVersion
        incoterms_version          TYPE c LENGTH 4,
        "! IncotermsClassification
        incoterms_classification   TYPE c LENGTH 3,
        "! IncotermsTransferLocation
        incoterms_transfer_locatio TYPE c LENGTH 28,
        "! IncotermsLocation1
        incoterms_location_1       TYPE c LENGTH 70,
        "! IncotermsLocation2
        incoterms_location_2       TYPE c LENGTH 70,
        "! PayerParty
        payer_party                TYPE c LENGTH 10,
        "! ContractAccount
        contract_account           TYPE c LENGTH 12,
        "! CustomerPaymentTerms
        customer_payment_terms     TYPE c LENGTH 4,
        "! PaymentMethod
        payment_method             TYPE c LENGTH 1,
        "! FixedValueDate
        fixed_value_date           TYPE datn,
        "! AdditionalValueDays
        additional_value_days      TYPE c LENGTH 2,
        "! SEPAMandate
        sepamandate                TYPE c LENGTH 35,
        "! CompanyCode
        company_code               TYPE c LENGTH 4,
        "! CustomerAccountAssignmentGroup
        customer_account_assignmen TYPE c LENGTH 2,
        "! ExchangeRateDate
        exchange_rate_date         TYPE datn,
        "! ExchangeRateType
        exchange_rate_type         TYPE c LENGTH 4,
        "! DocumentReferenceID
        document_reference_id      TYPE c LENGTH 16,
        "! ReferenceDocument
        reference_document         TYPE c LENGTH 10,
        "! ReferenceDocumentLogicalSystem
        reference_document_logical TYPE c LENGTH 10,
        "! ReferenceDocSDDocCategory
        reference_doc_sddoc_catego TYPE c LENGTH 4,
        "! SoldToParty
        sold_to_party              TYPE c LENGTH 10,
        "! PurchaseOrderByCustomer
        purchase_order_by_customer TYPE c LENGTH 35,
        "! CustomerGroup
        customer_group             TYPE c LENGTH 2,
        "! Country
        country                    TYPE c LENGTH 3,
        "! CityCode
        city_code                  TYPE c LENGTH 4,
        "! SalesDistrict
        sales_district             TYPE c LENGTH 6,
        "! Region
        region                     TYPE c LENGTH 3,
        "! County
        county                     TYPE c LENGTH 3,
        "! CreditControlArea
        credit_control_area        TYPE c LENGTH 4,
        "! PricingDocument
        pricing_document           TYPE c LENGTH 10,
        "! OverallBillingDocReqStatus
        overall_billing_doc_req_st TYPE c LENGTH 1,
        "! BillingIssueType
        billing_issue_type         TYPE c LENGTH 1,
        "! OverallPricingIncompletionSts
        overall_pricing_incompleti TYPE c LENGTH 1,
        "! YYS4205890CartaPorte_BDH
        yys_4205890_carta_porte_bd TYPE abap_bool,
        "! YYS4205890UsoCFDISales_BDH
        yys_4205890_uso_cfdisales  TYPE c LENGTH 4,
        "! SAP__Messages
        sap_messages               TYPE tyt_sap_message,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_billing_document_request_4,
      "! <p class="shorttext synchronized">List of BillingDocumentRequest_Type</p>
      tyt_billing_document_request_4 TYPE STANDARD TABLE OF tys_billing_document_request_4 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BillingDocumentRequestItemPartner_Type</p>
      BEGIN OF tys_billing_document_request_5,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_7,
        "! <em>Key property</em> BillingDocumentRequest
        billing_document_request   TYPE c LENGTH 10,
        "! <em>Key property</em> BillingDocumentRequestItem
        billing_document_request_i TYPE c LENGTH 6,
        "! <em>Key property</em> PartnerFunction
        partner_function           TYPE c LENGTH 2,
        "! Customer
        customer                   TYPE c LENGTH 10,
        "! Supplier
        supplier                   TYPE c LENGTH 10,
        "! Personnel
        personnel                  TYPE c LENGTH 8,
        "! ContactPerson
        contact_person             TYPE c LENGTH 10,
        "! ReferenceBusinessPartner
        reference_business_partner TYPE c LENGTH 10,
        "! BusinessPartnerAddressUUID
        business_partner_address_u TYPE sysuuid_x16,
        "! PartnerIsSpecificForSDDocItem
        partner_is_specific_for_sd TYPE abap_bool,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_billing_document_request_5,
      "! <p class="shorttext synchronized">List of BillingDocumentRequestItemPartner_Type</p>
      tyt_billing_document_request_5 TYPE STANDARD TABLE OF tys_billing_document_request_5 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BillingDocumentRequestPartner_Type</p>
      BEGIN OF tys_billing_document_request_6,
        "! <em>Value Control Structure</em>
        value_controls             TYPE tys_value_controls_8,
        "! <em>Key property</em> BillingDocumentRequest
        billing_document_request   TYPE c LENGTH 10,
        "! <em>Key property</em> PartnerFunction
        partner_function           TYPE c LENGTH 2,
        "! Customer
        customer                   TYPE c LENGTH 10,
        "! Supplier
        supplier                   TYPE c LENGTH 10,
        "! Personnel
        personnel                  TYPE c LENGTH 8,
        "! ContactPerson
        contact_person             TYPE c LENGTH 10,
        "! ReferenceBusinessPartner
        reference_business_partner TYPE c LENGTH 10,
        "! BusinessPartnerAddressUUID
        business_partner_address_u TYPE sysuuid_x16,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_billing_document_request_6,
      "! <p class="shorttext synchronized">List of BillingDocumentRequestPartner_Type</p>
      tyt_billing_document_request_6 TYPE STANDARD TABLE OF tys_billing_document_request_6 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BillingDocumentRequestItemText_Type</p>
      BEGIN OF tys_billing_document_request_7,
        "! <em>Key property</em> BillingDocumentRequest
        billing_document_request   TYPE c LENGTH 10,
        "! <em>Key property</em> BillingDocumentRequestItem
        billing_document_request_i TYPE c LENGTH 6,
        "! <em>Key property</em> Language
        language                   TYPE c LENGTH 2,
        "! <em>Key property</em> LongTextID
        long_text_id               TYPE c LENGTH 4,
        "! LongText
        long_text                  TYPE string,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_billing_document_request_7,
      "! <p class="shorttext synchronized">List of BillingDocumentRequestItemText_Type</p>
      tyt_billing_document_request_7 TYPE STANDARD TABLE OF tys_billing_document_request_7 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">BillingDocumentRequestText_Type</p>
      BEGIN OF tys_billing_document_request_8,
        "! <em>Key property</em> BillingDocumentRequest
        billing_document_request TYPE c LENGTH 10,
        "! <em>Key property</em> Language
        language                 TYPE c LENGTH 2,
        "! <em>Key property</em> LongTextID
        long_text_id             TYPE c LENGTH 4,
        "! LongText
        long_text                TYPE string,
        "! odata.etag
        etag                     TYPE string,
      END OF tys_billing_document_request_8,
      "! <p class="shorttext synchronized">List of BillingDocumentRequestText_Type</p>
      tyt_billing_document_request_8 TYPE STANDARD TABLE OF tys_billing_document_request_8 WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! BillingDocumentRequest
        "! <br/> Collection of type 'BillingDocumentRequest_Type'
        billing_document_request   TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BILLING_DOCUMENT_REQUEST',
        "! BillingDocumentRequestItemText
        "! <br/> Collection of type 'BillingDocumentRequestItemText_Type'
        billing_document_request_2 TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BILLING_DOCUMENT_REQUEST_2',
        "! BillingDocumentRequestItem
        "! <br/> Collection of type 'BillingDocumentRequestItem_Type'
        billing_document_request_i TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BILLING_DOCUMENT_REQUEST_I',
        "! BillingDocumentRequestPartner
        "! <br/> Collection of type 'BillingDocumentRequestPartner_Type'
        billing_document_request_p TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BILLING_DOCUMENT_REQUEST_P',
        "! BillingDocumentRequestText
        "! <br/> Collection of type 'BillingDocumentRequestText_Type'
        billing_document_request_t TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BILLING_DOCUMENT_REQUEST_T',
        "! BillingDocRequestItemPartner
        "! <br/> Collection of type 'BillingDocumentRequestItemPartner_Type'
        billing_doc_request_item_p TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'BILLING_DOC_REQUEST_ITEM_P',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the bound actions</p>
      BEGIN OF gcs_bound_action,
        "! CreateFromExternalData
        "! <em>bound against collections of entity type</em> BillingDocumentRequest_Type
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        create_from_external_data TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'CREATE_FROM_EXTERNAL_DATA',
        "! Reject
        "! <em>bound against entity type</em> BillingDocumentRequest_Type
        reject                    TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'REJECT',
      END OF gcs_bound_action.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtBllbleDocPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_bllble_2}
        BEGIN OF d_bdrcrte_frm_ext_bllble_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_bllble_2,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtBllbleDocItemPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_bllble_d}
        BEGIN OF d_bdrcrte_frm_ext_bllble_d,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_bllble_d,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtDataControlPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_data_con}
        BEGIN OF d_bdrcrte_frm_ext_data_con,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_data_con,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtPartnerPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_partner}
        BEGIN OF d_bdrcrte_frm_ext_partner,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_partner,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtPaytCardPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_payt_car}
        BEGIN OF d_bdrcrte_frm_ext_payt_car,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_payt_car,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtPrcgElmntPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_prcg_elm}
        BEGIN OF d_bdrcrte_frm_ext_prcg_elm,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_prcg_elm,
        "! <p class="shorttext synchronized">Internal names for D_BDRCrteFrmExtTextPP</p>
        "! See also structure type {@link ..tys_d_bdrcrte_frm_ext_text_pp}
        BEGIN OF d_bdrcrte_frm_ext_text_pp,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF d_bdrcrte_frm_ext_text_pp,
        "! <p class="shorttext synchronized">Internal names for SAP__Message</p>
        "! See also structure type {@link ..tys_sap_message}
        BEGIN OF sap_message,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF sap_message,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for BillingDocumentRequestItem_Type</p>
        "! See also structure type {@link ..tys_billing_document_request_3}
        BEGIN OF billing_document_request_3,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _BillingDocumentRequest
            billing_document_request_4 TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BILLING_DOCUMENT_REQUEST_4',
            "! _ItemPartner
            item_partner               TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'ITEM_PARTNER',
            "! _ItemText
            item_text                  TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'ITEM_TEXT',
          END OF navigation,
        END OF billing_document_request_3,
        "! <p class="shorttext synchronized">Internal names for BillingDocumentRequest_Type</p>
        "! See also structure type {@link ..tys_billing_document_request_4}
        BEGIN OF billing_document_request_4,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _Item
            item    TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'ITEM',
            "! _Partner
            partner TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'PARTNER',
            "! _Text
            text    TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TEXT',
          END OF navigation,
        END OF billing_document_request_4,
        "! <p class="shorttext synchronized">Internal names for BillingDocumentRequestItemPartner_Type</p>
        "! See also structure type {@link ..tys_billing_document_request_5}
        BEGIN OF billing_document_request_5,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _BillingDocumentRequest
            billing_document_request_2 TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BILLING_DOCUMENT_REQUEST_2',
            "! _Item
            item                       TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'ITEM',
          END OF navigation,
        END OF billing_document_request_5,
        "! <p class="shorttext synchronized">Internal names for BillingDocumentRequestPartner_Type</p>
        "! See also structure type {@link ..tys_billing_document_request_6}
        BEGIN OF billing_document_request_6,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _BillingDocumentRequest
            billing_document_request_2 TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BILLING_DOCUMENT_REQUEST_2',
          END OF navigation,
        END OF billing_document_request_6,
        "! <p class="shorttext synchronized">Internal names for BillingDocumentRequestItemText_Type</p>
        "! See also structure type {@link ..tys_billing_document_request_7}
        BEGIN OF billing_document_request_7,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _BillingDocumentRequest
            billing_document_request_2 TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BILLING_DOCUMENT_REQUEST_2',
            "! _Item
            item                       TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'ITEM',
          END OF navigation,
        END OF billing_document_request_7,
        "! <p class="shorttext synchronized">Internal names for BillingDocumentRequestText_Type</p>
        "! See also structure type {@link ..tys_billing_document_request_8}
        BEGIN OF billing_document_request_8,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! _BillingDocumentRequest
            billing_document_request_2 TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'BILLING_DOCUMENT_REQUEST_2',
          END OF navigation,
        END OF billing_document_request_8,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtBllbleDocPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_bllble_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtBllbleDocItemPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_bllble_d RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtDataControlPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_data_con RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtPartnerPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_partner RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtPaytCardPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_payt_car RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtPrcgElmntPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_prcg_elm RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define D_BDRCrteFrmExtTextPP</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_d_bdrcrte_frm_ext_text_pp RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define SAP__Message</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_sap_message RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BillingDocumentRequestItem_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_billing_document_request_3 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BillingDocumentRequest_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_billing_document_request_4 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BillingDocumentRequestItemPartner_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_billing_document_request_5 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BillingDocumentRequestPartner_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_billing_document_request_6 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BillingDocumentRequestItemText_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_billing_document_request_7 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define BillingDocumentRequestText_Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_billing_document_request_8 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CreateFromExternalData</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_create_from_external_data RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define Reject</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_reject RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSCM_BDR_API IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'com.sap.gateway.srvd_a2x.api_billingdocumentrequest.v0001' ) ##NO_TEXT.

    def_d_bdrcrte_frm_ext_bllble_2( ).
    def_d_bdrcrte_frm_ext_bllble_d( ).
    def_d_bdrcrte_frm_ext_data_con( ).
    def_d_bdrcrte_frm_ext_partner( ).
    def_d_bdrcrte_frm_ext_payt_car( ).
    def_d_bdrcrte_frm_ext_prcg_elm( ).
    def_d_bdrcrte_frm_ext_text_pp( ).
    def_sap_message( ).
    def_billing_document_request_3( ).
    def_billing_document_request_4( ).
    def_billing_document_request_5( ).
    def_billing_document_request_6( ).
    def_billing_document_request_7( ).
    def_billing_document_request_8( ).
    def_create_from_external_data( ).
    def_reject( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'REFERENCE_LOGICAL_SYSTEM'
                            iv_element             = VALUE tys_types_for_prim_types-reference_logical_system( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.

  ENDMETHOD.


  METHOD def_billing_document_request_3.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BILLING_DOCUMENT_REQUEST_3'
                                    is_structure              = VALUE tys_billing_document_request_3( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BillingDocumentRequestItem_Type' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BILLING_DOCUMENT_REQUEST_I' ).
    lo_entity_set->set_edm_name( 'BillingDocumentRequestItem' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST_I' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequestItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_DOCUMENT_ITEM_CATEGO' ).
    lo_primitive_property->set_edm_name( 'SalesDocumentItemCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_DOCUMENT_ITEM_TYPE' ).
    lo_primitive_property->set_edm_name( 'SalesDocumentItemType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RETURN_ITEM_PROCESSING_TYP' ).
    lo_primitive_property->set_edm_name( 'ReturnItemProcessingType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATION_DATE' ).
    lo_primitive_property->set_edm_name( 'CreationDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATION_TIME' ).
    lo_primitive_property->set_edm_name( 'CreationTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_LOGICAL_SYSTEM' ).
    lo_primitive_property->set_edm_name( 'ReferenceLogicalSystem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORGANIZATION_DIVISION' ).
    lo_primitive_property->set_edm_name( 'OrganizationDivision' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DIVISION' ).
    lo_primitive_property->set_edm_name( 'Division' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_OFFICE' ).
    lo_primitive_property->set_edm_name( 'SalesOffice' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT' ).
    lo_primitive_property->set_edm_name( 'Product' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INTERNATIONAL_ARTICLE_NUMB' ).
    lo_primitive_property->set_edm_name( 'InternationalArticleNumber' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICING_REFERENCE_MATERIAL' ).
    lo_primitive_property->set_edm_name( 'PricingReferenceMaterial' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_HIERARCHY_NODE' ).
    lo_primitive_property->set_edm_name( 'ProductHierarchyNode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_GROUP' ).
    lo_primitive_property->set_edm_name( 'ProductGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 9 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ADDITIONAL_MATERIAL_GROUP' ).
    lo_primitive_property->set_edm_name( 'AdditionalMaterialGroup1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ADDITIONAL_MATERIAL_GROU_2' ).
    lo_primitive_property->set_edm_name( 'AdditionalMaterialGroup2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ADDITIONAL_MATERIAL_GROU_3' ).
    lo_primitive_property->set_edm_name( 'AdditionalMaterialGroup3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ADDITIONAL_MATERIAL_GROU_4' ).
    lo_primitive_property->set_edm_name( 'AdditionalMaterialGroup4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ADDITIONAL_MATERIAL_GROU_5' ).
    lo_primitive_property->set_edm_name( 'AdditionalMaterialGroup5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STORAGE_LOCATION' ).
    lo_primitive_property->set_edm_name( 'StorageLocation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST_2' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequestItemText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERVICES_RENDERED_DATE' ).
    lo_primitive_property->set_edm_name( 'ServicesRenderedDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_QUANTITY' ).
    lo_primitive_property->set_edm_name( 'BillingQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_QUANTITY_UNIT_SAPC' ).
    lo_primitive_property->set_edm_name( 'BillingQuantityUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_QUANTITY_UNIT_ISOC' ).
    lo_primitive_property->set_edm_name( 'BillingQuantityUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_QUANTITY_IN_BASE_U' ).
    lo_primitive_property->set_edm_name( 'BillingQuantityInBaseUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BASE_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'BaseUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BASE_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'BaseUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MRPREQUIRED_QUANTITY_IN_BA' ).
    lo_primitive_property->set_edm_name( 'MRPRequiredQuantityInBaseUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_TO_BASE_QUANTITY_D' ).
    lo_primitive_property->set_edm_name( 'BillingToBaseQuantityDnmntr' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_TO_BASE_QUANTITY_N' ).
    lo_primitive_property->set_edm_name( 'BillingToBaseQuantityNmrtr' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_GROSS_WEIGHT' ).
    lo_primitive_property->set_edm_name( 'ItemGrossWeight' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_NET_WEIGHT' ).
    lo_primitive_property->set_edm_name( 'ItemNetWeight' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_WEIGHT_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'ItemWeightUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_WEIGHT_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'ItemWeightUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_VOLUME' ).
    lo_primitive_property->set_edm_name( 'ItemVolume' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_VOLUME_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'ItemVolumeUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_VOLUME_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'ItemVolumeUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NET_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'NetAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TRANSACTION_CURRENCY' ).
    lo_primitive_property->set_edm_name( 'TransactionCurrency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GROSS_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'GrossAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICING_DATE' ).
    lo_primitive_property->set_edm_name( 'PricingDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ABSLT_PRICE_DETN_EXCHANGE' ).
    lo_primitive_property->set_edm_name( 'AbsltPriceDetnExchangeRate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 9 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICE_DETN_EXCH_RATE_IS_IN' ).
    lo_primitive_property->set_edm_name( 'PriceDetnExchRateIsIndrctQtan' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICING_SCALE_QUANTITY_IN' ).
    lo_primitive_property->set_edm_name( 'PricingScaleQuantityInBaseUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TAX_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'TaxAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COST_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'CostAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUBTOTAL_1_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'Subtotal1Amount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUBTOTAL_2_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'Subtotal2Amount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUBTOTAL_3_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'Subtotal3Amount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUBTOTAL_4_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'Subtotal4Amount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUBTOTAL_5_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'Subtotal5Amount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUBTOTAL_6_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'Subtotal6Amount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STATISTICAL_VALUE_CONTROL' ).
    lo_primitive_property->set_edm_name( 'StatisticalValueControl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CASH_DISCOUNT_IS_DEDUCTIBL' ).
    lo_primitive_property->set_edm_name( 'CashDiscountIsDeductible' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TIME_SHEET_OVERTIME_CATEGO' ).
    lo_primitive_property->set_edm_name( 'TimeSheetOvertimeCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DEPARTURE_COUNTRY' ).
    lo_primitive_property->set_edm_name( 'DepartureCountry' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TAX_JURISDICTION' ).
    lo_primitive_property->set_edm_name( 'TaxJurisdiction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATION' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_2' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_3' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_4' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_5' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_6' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification6' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_7' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification7' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_8' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification8' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATI_9' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification9' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLG_DOC_REQ_BILLG_STS' ).
    lo_primitive_property->set_edm_name( 'BillgDocReqBillgSts' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_AREA' ).
    lo_primitive_property->set_edm_name( 'BusinessArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROFIT_CENTER' ).
    lo_primitive_property->set_edm_name( 'ProfitCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_PERIOD_OF_PERF_STA' ).
    lo_primitive_property->set_edm_name( 'BillingPeriodOfPerfStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_PERIOD_OF_PERF_END' ).
    lo_primitive_property->set_edm_name( 'BillingPeriodOfPerfEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WBSELEMENT_EXTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'WBSElementExternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 24 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROVIDER_CONTRACT' ).
    lo_primitive_property->set_edm_name( 'ProviderContract' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROVIDER_CONTRACT_ITEM' ).
    lo_primitive_property->set_edm_name( 'ProviderContractItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTROLLING_AREA' ).
    lo_primitive_property->set_edm_name( 'ControllingArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COST_CENTER' ).
    lo_primitive_property->set_edm_name( 'CostCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICE_DETN_EXCHANGE_RATE_D' ).
    lo_primitive_property->set_edm_name( 'PriceDetnExchangeRateDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATL_ACCOUNT_ASSIGNMENT_GR' ).
    lo_primitive_property->set_edm_name( 'MatlAccountAssignmentGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOC_SDDOC_CATEGO' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocSDDocCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'SalesDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'SalesDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_SDDOCUMENT_CATEGORY' ).
    lo_primitive_property->set_edm_name( 'SalesSDDocumentCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HIGHER_LEVEL_ITEM' ).
    lo_primitive_property->set_edm_name( 'HigherLevelItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLG_DOC_REQUEST_ITEM_IN' ).
    lo_primitive_property->set_edm_name( 'BillgDocRequestItemInPartSgmt' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_GROUP' ).
    lo_primitive_property->set_edm_name( 'SalesGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ITEM_IS_RELEVANT_FOR_CREDI' ).
    lo_primitive_property->set_edm_name( 'ItemIsRelevantForCredit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREDIT_RELATED_PRICE' ).
    lo_primitive_property->set_edm_name( 'CreditRelatedPrice' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 11 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERVICE_DOCUMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'ServiceDocumentType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERVICE_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ServiceDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERVICE_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'ServiceDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_SOLUTION_ORDER' ).
    lo_primitive_property->set_edm_name( 'BusinessSolutionOrder' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_SOLUTION_ORDER_IT' ).
    lo_primitive_property->set_edm_name( 'BusinessSolutionOrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_navigation_property->set_edm_name( '_BillingDocumentRequest' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'ITEM_PARTNER' ).
    lo_navigation_property->set_edm_name( '_ItemPartner' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_5' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'ITEM_TEXT' ).
    lo_navigation_property->set_edm_name( '_ItemText' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_7' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_billing_document_request_4.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BILLING_DOCUMENT_REQUEST_4'
                                    is_structure              = VALUE tys_billing_document_request_4( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BillingDocumentRequest_Type' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BILLING_DOCUMENT_REQUEST' ).
    lo_entity_set->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SDDOCUMENT_CATEGORY' ).
    lo_primitive_property->set_edm_name( 'SDDocumentCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST_T' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequestType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROPOSED_BILLING_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ProposedBillingDocumentType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATION_DATE' ).
    lo_primitive_property->set_edm_name( 'CreationDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATION_TIME' ).
    lo_primitive_property->set_edm_name( 'CreationTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGE_DATE' ).
    lo_primitive_property->set_edm_name( 'LastChangeDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGE_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'LastChangeDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LOGICAL_SYSTEM' ).
    lo_primitive_property->set_edm_name( 'LogicalSystem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_ORGANIZATION' ).
    lo_primitive_property->set_edm_name( 'SalesOrganization' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DISTRIBUTION_CHANNEL' ).
    lo_primitive_property->set_edm_name( 'DistributionChannel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DIVISION' ).
    lo_primitive_property->set_edm_name( 'Division' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_DATE' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLG_DOC_REQ_COMBINATION' ).
    lo_primitive_property->set_edm_name( 'BillgDocReqCombinationCriteria' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TOTAL_NET_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'TotalNetAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TRANSACTION_CURRENCY' ).
    lo_primitive_property->set_edm_name( 'TransactionCurrency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TOTAL_TAX_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'TotalTaxAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TOTAL_GROSS_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'TotalGrossAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_PRICE_GROUP' ).
    lo_primitive_property->set_edm_name( 'CustomerPriceGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICE_LIST_TYPE' ).
    lo_primitive_property->set_edm_name( 'PriceListType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TAX_DEPARTURE_COUNTRY' ).
    lo_primitive_property->set_edm_name( 'TaxDepartureCountry' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VATREGISTRATION' ).
    lo_primitive_property->set_edm_name( 'VATRegistration' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VATREGISTRATION_ORIGIN' ).
    lo_primitive_property->set_edm_name( 'VATRegistrationOrigin' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VATREGISTRATION_COUNTRY' ).
    lo_primitive_property->set_edm_name( 'VATRegistrationCountry' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICATIO' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_2' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_3' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_4' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_5' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_6' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification6' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_7' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification7' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_8' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification8' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_TAX_CLASSIFICAT_9' ).
    lo_primitive_property->set_edm_name( 'CustomerTaxClassification9' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SDPRICING_PROCEDURE' ).
    lo_primitive_property->set_edm_name( 'SDPricingProcedure' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INCOTERMS_VERSION' ).
    lo_primitive_property->set_edm_name( 'IncotermsVersion' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INCOTERMS_CLASSIFICATION' ).
    lo_primitive_property->set_edm_name( 'IncotermsClassification' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INCOTERMS_TRANSFER_LOCATIO' ).
    lo_primitive_property->set_edm_name( 'IncotermsTransferLocation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 28 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INCOTERMS_LOCATION_1' ).
    lo_primitive_property->set_edm_name( 'IncotermsLocation1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 70 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INCOTERMS_LOCATION_2' ).
    lo_primitive_property->set_edm_name( 'IncotermsLocation2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 70 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PAYER_PARTY' ).
    lo_primitive_property->set_edm_name( 'PayerParty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTRACT_ACCOUNT' ).
    lo_primitive_property->set_edm_name( 'ContractAccount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_PAYMENT_TERMS' ).
    lo_primitive_property->set_edm_name( 'CustomerPaymentTerms' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PAYMENT_METHOD' ).
    lo_primitive_property->set_edm_name( 'PaymentMethod' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FIXED_VALUE_DATE' ).
    lo_primitive_property->set_edm_name( 'FixedValueDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ADDITIONAL_VALUE_DAYS' ).
    lo_primitive_property->set_edm_name( 'AdditionalValueDays' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SEPAMANDATE' ).
    lo_primitive_property->set_edm_name( 'SEPAMandate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMPANY_CODE' ).
    lo_primitive_property->set_edm_name( 'CompanyCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_ACCOUNT_ASSIGNMEN' ).
    lo_primitive_property->set_edm_name( 'CustomerAccountAssignmentGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EXCHANGE_RATE_DATE' ).
    lo_primitive_property->set_edm_name( 'ExchangeRateDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EXCHANGE_RATE_TYPE' ).
    lo_primitive_property->set_edm_name( 'ExchangeRateType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DOCUMENT_REFERENCE_ID' ).
    lo_primitive_property->set_edm_name( 'DocumentReferenceID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 16 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOCUMENT_LOGICAL' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocumentLogicalSystem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOC_SDDOC_CATEGO' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocSDDocCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SOLD_TO_PARTY' ).
    lo_primitive_property->set_edm_name( 'SoldToParty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PURCHASE_ORDER_BY_CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'PurchaseOrderByCustomer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER_GROUP' ).
    lo_primitive_property->set_edm_name( 'CustomerGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COUNTRY' ).
    lo_primitive_property->set_edm_name( 'Country' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CITY_CODE' ).
    lo_primitive_property->set_edm_name( 'CityCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_DISTRICT' ).
    lo_primitive_property->set_edm_name( 'SalesDistrict' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REGION' ).
    lo_primitive_property->set_edm_name( 'Region' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COUNTY' ).
    lo_primitive_property->set_edm_name( 'County' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREDIT_CONTROL_AREA' ).
    lo_primitive_property->set_edm_name( 'CreditControlArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRICING_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'PricingDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OVERALL_BILLING_DOC_REQ_ST' ).
    lo_primitive_property->set_edm_name( 'OverallBillingDocReqStatus' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_ISSUE_TYPE' ).
    lo_primitive_property->set_edm_name( 'BillingIssueType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OVERALL_PRICING_INCOMPLETI' ).
    lo_primitive_property->set_edm_name( 'OverallPricingIncompletionSts' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'YYS_4205890_CARTA_PORTE_BD' ).
    lo_primitive_property->set_edm_name( 'YYS4205890CartaPorte_BDH' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'YYS_4205890_USO_CFDISALES' ).
    lo_primitive_property->set_edm_name( 'YYS4205890UsoCFDISales_BDH' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_complex_property = lo_entity_type->create_complex_property( 'SAP_MESSAGES' ).
    lo_complex_property->set_edm_name( 'SAP__Messages' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'SAP_MESSAGE' ).
    lo_complex_property->set_is_collection( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'ITEM' ).
    lo_navigation_property->set_edm_name( '_Item' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_3' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'PARTNER' ).
    lo_navigation_property->set_edm_name( '_Partner' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_6' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TEXT' ).
    lo_navigation_property->set_edm_name( '_Text' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_8' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).
    lo_navigation_property->create_vcs_value_control( ).

  ENDMETHOD.


  METHOD def_billing_document_request_5.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BILLING_DOCUMENT_REQUEST_5'
                                    is_structure              = VALUE tys_billing_document_request_5( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BillingDocumentRequestItemPartner_Type' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BILLING_DOC_REQUEST_ITEM_P' ).
    lo_entity_set->set_edm_name( 'BillingDocRequestItemPartner' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST_I' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequestItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PARTNER_FUNCTION' ).
    lo_primitive_property->set_edm_name( 'PartnerFunction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'Customer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUPPLIER' ).
    lo_primitive_property->set_edm_name( 'Supplier' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PERSONNEL' ).
    lo_primitive_property->set_edm_name( 'Personnel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTACT_PERSON' ).
    lo_primitive_property->set_edm_name( 'ContactPerson' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_BUSINESS_PARTNER' ).
    lo_primitive_property->set_edm_name( 'ReferenceBusinessPartner' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_PARTNER_ADDRESS_U' ).
    lo_primitive_property->set_edm_name( 'BusinessPartnerAddressUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PARTNER_IS_SPECIFIC_FOR_SD' ).
    lo_primitive_property->set_edm_name( 'PartnerIsSpecificForSDDocItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BILLING_DOCUMENT_REQUEST_2' ).
    lo_navigation_property->set_edm_name( '_BillingDocumentRequest' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'ITEM' ).
    lo_navigation_property->set_edm_name( '_Item' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_3' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

  ENDMETHOD.


  METHOD def_billing_document_request_6.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BILLING_DOCUMENT_REQUEST_6'
                                    is_structure              = VALUE tys_billing_document_request_6( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BillingDocumentRequestPartner_Type' ) ##NO_TEXT.
    lo_entity_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_entity_set = lo_entity_type->create_entity_set( 'BILLING_DOCUMENT_REQUEST_P' ).
    lo_entity_set->set_edm_name( 'BillingDocumentRequestPartner' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PARTNER_FUNCTION' ).
    lo_primitive_property->set_edm_name( 'PartnerFunction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'Customer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUPPLIER' ).
    lo_primitive_property->set_edm_name( 'Supplier' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PERSONNEL' ).
    lo_primitive_property->set_edm_name( 'Personnel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTACT_PERSON' ).
    lo_primitive_property->set_edm_name( 'ContactPerson' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_BUSINESS_PARTNER' ).
    lo_primitive_property->set_edm_name( 'ReferenceBusinessPartner' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_PARTNER_ADDRESS_U' ).
    lo_primitive_property->set_edm_name( 'BusinessPartnerAddressUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BILLING_DOCUMENT_REQUEST_2' ).
    lo_navigation_property->set_edm_name( '_BillingDocumentRequest' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

  ENDMETHOD.


  METHOD def_billing_document_request_7.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BILLING_DOCUMENT_REQUEST_7'
                                    is_structure              = VALUE tys_billing_document_request_7( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BillingDocumentRequestItemText_Type' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BILLING_DOCUMENT_REQUEST_2' ).
    lo_entity_set->set_edm_name( 'BillingDocumentRequestItemText' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST_I' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequestItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'Language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LONG_TEXT_ID' ).
    lo_primitive_property->set_edm_name( 'LongTextID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LONG_TEXT' ).
    lo_primitive_property->set_edm_name( 'LongText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BILLING_DOCUMENT_REQUEST_2' ).
    lo_navigation_property->set_edm_name( '_BillingDocumentRequest' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'ITEM' ).
    lo_navigation_property->set_edm_name( '_Item' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_3' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

  ENDMETHOD.


  METHOD def_billing_document_request_8.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'BILLING_DOCUMENT_REQUEST_8'
                                    is_structure              = VALUE tys_billing_document_request_8( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'BillingDocumentRequestText_Type' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'BILLING_DOCUMENT_REQUEST_T' ).
    lo_entity_set->set_edm_name( 'BillingDocumentRequestText' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequest' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'Language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LONG_TEXT_ID' ).
    lo_primitive_property->set_edm_name( 'LongTextID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LONG_TEXT' ).
    lo_primitive_property->set_edm_name( 'LongText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'BILLING_DOCUMENT_REQUEST_2' ).
    lo_navigation_property->set_edm_name( '_BillingDocumentRequest' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

  ENDMETHOD.


  METHOD def_create_from_external_data.

    DATA:
      lo_action        TYPE REF TO /iwbep/if_v4_pm_action,
      lo_action_import TYPE REF TO /iwbep/if_v4_pm_action_imp,
      lo_parameter     TYPE REF TO /iwbep/if_v4_pm_act_param,
      lo_return        TYPE REF TO /iwbep/if_v4_pm_act_return.


    lo_action = mo_model->create_action( 'CREATE_FROM_EXTERNAL_DATA' ).
    lo_action->set_edm_name( 'CreateFromExternalData' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_action->/iwbep/if_v4_pm_ac_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).


    lo_parameter = lo_action->create_parameter( 'IT' ).
    lo_parameter->set_edm_name( '_it' ) ##NO_TEXT.
    lo_parameter->set_entity_type( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_parameter->set_is_binding_parameter( ).
    lo_parameter->set_is_collection( ).

    lo_parameter = lo_action->create_parameter( 'REFERENCE_LOGICAL_SYSTEM' ).
    lo_parameter->set_edm_name( 'ReferenceLogicalSystem' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'REFERENCE_LOGICAL_SYSTEM' ).

    lo_parameter = lo_action->create_parameter( 'BILLABLE_DOCUMENT' ).
    lo_parameter->set_edm_name( '_BillableDocument' ) ##NO_TEXT.
    lo_parameter->set_complex_type( 'D_BDRCRTE_FRM_EXT_BLLBLE_2' ).
    lo_parameter->set_is_collection( ).

    lo_parameter = lo_action->create_parameter( 'CONTROL' ).
    lo_parameter->set_edm_name( '_Control' ) ##NO_TEXT.
    lo_parameter->set_complex_type( 'D_BDRCRTE_FRM_EXT_DATA_CON' ).

    lo_return = lo_action->create_return( ).
    lo_return->set_entity_type( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_return->set_is_collection( ).

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_bllble_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_BLLBLE_2'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_bllble_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtBllbleDocPP' ) ##NO_TEXT.


    lo_primitive_property = lo_complex_type->get_primitive_property( 'REFERENCE_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_complex_property = lo_complex_type->create_complex_property( 'ITEM' ).
    lo_complex_property->set_edm_name( '_Item' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'D_BDRCRTE_FRM_EXT_BLLBLE_D' ).
    lo_complex_property->set_is_collection( ).

    lo_complex_property = lo_complex_type->create_complex_property( 'PAYMENT_CARD' ).
    lo_complex_property->set_edm_name( '_PaymentCard' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'D_BDRCRTE_FRM_EXT_PAYT_CAR' ).
    lo_complex_property->set_is_collection( ).

    lo_complex_property = lo_complex_type->create_complex_property( 'TEXT' ).
    lo_complex_property->set_edm_name( '_Text' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'D_BDRCRTE_FRM_EXT_TEXT_PP' ).
    lo_complex_property->set_is_collection( ).

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_bllble_d.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_BLLBLE_D'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_bllble_d( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtBllbleDocItemPP' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'REFERENCE_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SALES_DOCUMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'SalesDocumentType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SALES_DOCUMENT_ITEM_CATEGO' ).
    lo_primitive_property->set_edm_name( 'SalesDocumentItemCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'REFERENCE_DOCUMENT_ITEM_TE' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocumentItemText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BILLING_DOCUMENT_REQUEST_T' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentRequestType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SALES_ORGANIZATION' ).
    lo_primitive_property->set_edm_name( 'SalesOrganization' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'DISTRIBUTION_CHANNEL' ).
    lo_primitive_property->set_edm_name( 'DistributionChannel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'DIVISION' ).
    lo_primitive_property->set_edm_name( 'Division' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BILLING_DOCUMENT_DATE' ).
    lo_primitive_property->set_edm_name( 'BillingDocumentDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SOLD_TO_PARTY' ).
    lo_primitive_property->set_edm_name( 'SoldToParty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TRANSACTION_CURRENCY' ).
    lo_primitive_property->set_edm_name( 'TransactionCurrency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TAX_DEPARTURE_COUNTRY' ).
    lo_primitive_property->set_edm_name( 'TaxDepartureCountry' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PURCHASE_ORDER_BY_CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'PurchaseOrderByCustomer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CUSTOMER_PAYMENT_TERMS' ).
    lo_primitive_property->set_edm_name( 'CustomerPaymentTerms' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PAYMENT_METHOD' ).
    lo_primitive_property->set_edm_name( 'PaymentMethod' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRODUCT' ).
    lo_primitive_property->set_edm_name( 'Product' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INCOTERMS_CLASSIFICATION' ).
    lo_primitive_property->set_edm_name( 'IncotermsClassification' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INCOTERMS_TRANSFER_LOCATIO' ).
    lo_primitive_property->set_edm_name( 'IncotermsTransferLocation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 28 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INCOTERMS_VERSION' ).
    lo_primitive_property->set_edm_name( 'IncotermsVersion' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INCOTERMS_LOCATION_1' ).
    lo_primitive_property->set_edm_name( 'IncotermsLocation1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 70 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INCOTERMS_LOCATION_2' ).
    lo_primitive_property->set_edm_name( 'IncotermsLocation2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 70 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATL_ACCOUNT_ASSIGNMENT_GR' ).
    lo_primitive_property->set_edm_name( 'MatlAccountAssignmentGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BILLING_QUANTITY' ).
    lo_primitive_property->set_edm_name( 'BillingQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BILLING_QUANTITY_UNIT_SAPC' ).
    lo_primitive_property->set_edm_name( 'BillingQuantityUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BILLING_QUANTITY_UNIT_ISOC' ).
    lo_primitive_property->set_edm_name( 'BillingQuantityUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SERVICES_RENDERED_DATE' ).
    lo_primitive_property->set_edm_name( 'ServicesRenderedDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRICING_DATE' ).
    lo_primitive_property->set_edm_name( 'PricingDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ABSLT_PRICE_DETN_EXCHANGE' ).
    lo_primitive_property->set_edm_name( 'AbsltPriceDetnExchangeRate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 9 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRICE_DETN_EXCH_RATE_IS_IN' ).
    lo_primitive_property->set_edm_name( 'PriceDetnExchRateIsIndrctQtan' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TAX_JURISDICTION' ).
    lo_primitive_property->set_edm_name( 'TaxJurisdiction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRODUCT_TAX_CLASSIFICATION' ).
    lo_primitive_property->set_edm_name( 'ProductTaxClassification1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'DEPARTURE_COUNTRY' ).
    lo_primitive_property->set_edm_name( 'DepartureCountry' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PROFIT_CENTER' ).
    lo_primitive_property->set_edm_name( 'ProfitCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONTRACT_ACCOUNT' ).
    lo_primitive_property->set_edm_name( 'ContractAccount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'COST_CENTER' ).
    lo_primitive_property->set_edm_name( 'CostCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WBSELEMENT_EXTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'WBSElementExternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 24 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SEPAMANDATE' ).
    lo_primitive_property->set_edm_name( 'SEPAMandate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 35 ) ##NUMBER_OK.

    lo_complex_property = lo_complex_type->create_complex_property( 'PARTNER' ).
    lo_complex_property->set_edm_name( '_Partner' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'D_BDRCRTE_FRM_EXT_PARTNER' ).
    lo_complex_property->set_is_collection( ).

    lo_complex_property = lo_complex_type->create_complex_property( 'PRICING_ELEMENT' ).
    lo_complex_property->set_edm_name( '_PricingElement' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'D_BDRCRTE_FRM_EXT_PRCG_ELM' ).
    lo_complex_property->set_is_collection( ).

    lo_complex_property = lo_complex_type->create_complex_property( 'TEXT' ).
    lo_complex_property->set_edm_name( '_Text' ) ##NO_TEXT.
    lo_complex_property->set_complex_type( 'D_BDRCRTE_FRM_EXT_TEXT_PP' ).
    lo_complex_property->set_is_collection( ).

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_data_con.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_DATA_CON'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_data_con( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtDataControlPP' ) ##NO_TEXT.


    lo_primitive_property = lo_complex_type->get_primitive_property( 'BILLABLE_DOC_VALIDITY_IS_C' ).
    lo_primitive_property->set_edm_name( 'BillableDocValidityIsChecked' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_partner.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_PARTNER'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_partner( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtPartnerPP' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'PARTNER_FUNCTION' ).
    lo_primitive_property->set_edm_name( 'PartnerFunction' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'Customer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BUSINESS_PARTNER_ADDRESS_U' ).
    lo_primitive_property->set_edm_name( 'BusinessPartnerAddressUUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONTACT_PERSON' ).
    lo_primitive_property->set_edm_name( 'ContactPerson' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PERSONNEL' ).
    lo_primitive_property->set_edm_name( 'Personnel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SUPPLIER' ).
    lo_primitive_property->set_edm_name( 'Supplier' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_payt_car.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_PAYT_CAR'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_payt_car( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtPaytCardPP' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'ELECTRONIC_PAYMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'ElectronicPaymentType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EPAYT_BY_DIGITAL_PAYMENT_S' ).
    lo_primitive_property->set_edm_name( 'EPaytByDigitalPaymentSrvc' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ELECTRONIC_PAYMENT' ).
    lo_primitive_property->set_edm_name( 'ElectronicPayment' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EPAYT_VALIDITY_START_DATE' ).
    lo_primitive_property->set_edm_name( 'EPaytValidityStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EPAYT_VALIDITY_END_DATE' ).
    lo_primitive_property->set_edm_name( 'EPaytValidityEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ELECTRONIC_PAYMENT_HOLDER' ).
    lo_primitive_property->set_edm_name( 'ElectronicPaymentHolderName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AUTHORIZED_AMOUNT_IN_AUTHZ' ).
    lo_primitive_property->set_edm_name( 'AuthorizedAmountInAuthznCrcy' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_scale_variable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AUTHORIZATION_CURRENCY' ).
    lo_primitive_property->set_edm_name( 'AuthorizationCurrency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AUTHORIZATION_DATE' ).
    lo_primitive_property->set_edm_name( 'AuthorizationDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AUTHORIZATION_TIME' ).
    lo_primitive_property->set_edm_name( 'AuthorizationTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AUTHORIZATION_BY_DIGITAL_P' ).
    lo_primitive_property->set_edm_name( 'AuthorizationByDigitalPaytSrvc' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'AUTHORIZATION_BY_ACQUIRER' ).
    lo_primitive_property->set_edm_name( 'AuthorizationByAcquirer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MERCHANT_BY_CLEARING_HOUSE' ).
    lo_primitive_property->set_edm_name( 'MerchantByClearingHouse' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PREAUTHORIZATION_IS_REQUES' ).
    lo_primitive_property->set_edm_name( 'PreauthorizationIsRequested' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PAYMENT_SERVICE_PROVIDER' ).
    lo_primitive_property->set_edm_name( 'PaymentServiceProvider' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PAYMENT_BY_PAYMENT_SERVICE' ).
    lo_primitive_property->set_edm_name( 'PaymentByPaymentServicePrvdr' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TRANSACTION_BY_PAYT_SRVC_P' ).
    lo_primitive_property->set_edm_name( 'TransactionByPaytSrvcPrvdr' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_prcg_elm.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_PRCG_ELM'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_prcg_elm( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtPrcgElmntPP' ) ##NO_TEXT.


    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_TYPE' ).
    lo_primitive_property->set_edm_name( 'ConditionType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_RATE_AMOUNT' ).
    lo_primitive_property->set_edm_name( 'ConditionRateAmount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 24 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 9 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_CURRENCY' ).
    lo_primitive_property->set_edm_name( 'ConditionCurrency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_QUANTITY' ).
    lo_primitive_property->set_edm_name( 'ConditionQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_QUANTITY_SAPUNIT' ).
    lo_primitive_property->set_edm_name( 'ConditionQuantitySAPUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_QUANTITY_ISOUNIT' ).
    lo_primitive_property->set_edm_name( 'ConditionQuantityISOUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_RATE_RATIO' ).
    lo_primitive_property->set_edm_name( 'ConditionRateRatio' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 24 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 9 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_RATE_RATIO_UNIT' ).
    lo_primitive_property->set_edm_name( 'ConditionRateRatioUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONDITION_RATE_RATIO_UNI_2' ).
    lo_primitive_property->set_edm_name( 'ConditionRateRatioUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.

  ENDMETHOD.


  METHOD def_d_bdrcrte_frm_ext_text_pp.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'D_BDRCRTE_FRM_EXT_TEXT_PP'
                                    is_structure              = VALUE tys_d_bdrcrte_frm_ext_text_pp( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'D_BDRCrteFrmExtTextPP' ) ##NO_TEXT.


    lo_primitive_property = lo_complex_type->get_primitive_property( 'LONG_TEXT_ID' ).
    lo_primitive_property->set_edm_name( 'LongTextID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'Language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LONG_TEXT' ).
    lo_primitive_property->set_edm_name( 'LongText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

  ENDMETHOD.


  METHOD def_reject.

    DATA:
      lo_action        TYPE REF TO /iwbep/if_v4_pm_action,
      lo_action_import TYPE REF TO /iwbep/if_v4_pm_action_imp,
      lo_parameter     TYPE REF TO /iwbep/if_v4_pm_act_param,
      lo_return        TYPE REF TO /iwbep/if_v4_pm_act_return.


    lo_action = mo_model->create_action( 'REJECT' ).
    lo_action->set_edm_name( 'Reject' ) ##NO_TEXT.


    lo_parameter = lo_action->create_parameter( 'IT' ).
    lo_parameter->set_edm_name( '_it' ) ##NO_TEXT.
    lo_parameter->set_entity_type( 'BILLING_DOCUMENT_REQUEST_4' ).
    lo_parameter->set_is_binding_parameter( ).

  ENDMETHOD.


  METHOD def_sap_message.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'SAP_MESSAGE'
                                    is_structure              = VALUE tys_sap_message( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'SAP__Message' ) ##NO_TEXT.
    lo_complex_type->create_complex_prop_for_vcs( 'VALUE_CONTROLS' ).


    lo_primitive_property = lo_complex_type->get_primitive_property( 'CODE' ).
    lo_primitive_property->set_edm_name( 'code' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MESSAGE' ).
    lo_primitive_property->set_edm_name( 'message' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TARGET' ).
    lo_primitive_property->set_edm_name( 'target' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ADDITIONAL_TARGETS' ).
    lo_primitive_property->set_edm_name( 'additionalTargets' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_collection( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TRANSITION' ).
    lo_primitive_property->set_edm_name( 'transition' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NUMERIC_SEVERITY' ).
    lo_primitive_property->set_edm_name( 'numericSeverity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Byte' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LONGTEXT_URL' ).
    lo_primitive_property->set_edm_name( 'longtextUrl' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->create_vcs_value_control( ).

  ENDMETHOD.
ENDCLASS.
