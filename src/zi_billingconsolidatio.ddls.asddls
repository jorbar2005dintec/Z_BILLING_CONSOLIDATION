@EndUserText.label: 'Billing Consolidation Status Texts'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_BillingConsolidatio
  as select from ZBC_CONSTA_T
  association to parent ZI_BillingConsolidatio_S as _BillingConsolidaAll on $projection.SingletonID = _BillingConsolidaAll.SingletonID
{
  key LANGUAGE as Language,
  key PROCESSING_STATUS as ProcessingStatus,
  STATUS_TEXT as StatusText,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  LOCAL_LAST_CHANGED_AT as LocalLastChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _BillingConsolidaAll
}
