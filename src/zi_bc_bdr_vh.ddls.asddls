@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BDR Documents Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true

/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define view entity ZI_BC_BDR_VH
  as select distinct from zbc_billcons
{
      @EndUserText.label: 'BDR Number'
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: [ 'Description' ]
  key billing_document_request as BillingDocumentRequest,

      @EndUserText.label: 'Description'
      concat(
        'BDR ',
        billing_document_request
      )                         as Description,

      @EndUserText.label: 'Sucursal'
      @Search.defaultSearchElement: true
      sucursal                  as Sucursal,

      @EndUserText.label: 'BDR Billing Date'
      source_billing_date       as BillingDate,

      @EndUserText.label: 'Processing Status'
      processing_status         as ProcessingStatus
}
where
      billing_document_request <> ''
  and consolidated_billing_doc = ''
