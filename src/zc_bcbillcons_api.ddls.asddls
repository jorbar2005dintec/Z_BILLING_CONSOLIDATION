
@AccessControl.authorizationCheck: #MANDATORY
@EndUserText.label: 'Billing Consolidation API'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZC_BCBILLCONS_API
  provider contract transactional_query
  as projection on ZR_BCBILLCONS
{
  key ConsolidationUUID,
      SourceBillingDocument,
      Customer,
      Sucursal,
      CompanyCode,
      TransactionCurrency,
      BillingDocumentRequest,
      ConsolidatedBillingDoc,
      ProcessingStatus,
      Remarks,
      RetryCount,
      ApplicationJobName,
      ApplicationJobRunID,
      ProcessingStartedAt,
      ProcessingCompletedAt,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt
}
