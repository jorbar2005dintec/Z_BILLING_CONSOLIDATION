@Metadata.allowExtensions: true

@EndUserText: {
  label: 'Billing Consolidation'
}

@ObjectModel: {
  sapObjectNodeType.name: 'ZBILLING_CONSOLIDATION'
}

@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true

define root view entity ZC_BCBILLCONS
  provider contract transactional_query
  as projection on ZR_BCBILLCONS

  association [1..1] to ZR_BCBILLCONS as _BaseEntity
    on $projection.ConsolidationUUID =
       _BaseEntity.ConsolidationUUID
{
  key ConsolidationUUID,

      @Search.defaultSearchElement: true
      SourceBillingDocument,

      SourceBillingDate,
      Customer,
      Sucursal,
      CompanyCode,

      @Consumption.valueHelpDefinition: [
        {
          entity: {
            name: 'I_CurrencyStdVH',
            element: 'Currency'
          },
          useForValidation: true
        }
      ]
      TransactionCurrency,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      SourceBillingNetAmount,

      SourceDocumentReferenceID,

      @Search.defaultSearchElement: true
      BillingDocumentRequest,

      @Search.defaultSearchElement: true
      ConsolidatedBillingDoc,

      ProcessingStatus,
      ProcessingStatusText,
      Remarks,
      RetryCount,
      ApplicationJobName,
      ApplicationJobRunID,
      ProcessingStartedAt,
      ProcessingCompletedAt,

      @Semantics.user.createdBy: true
      LocalCreatedBy,

      @Semantics.systemDateTime.createdAt: true
      LocalCreatedAt,

      @Semantics.user.localInstanceLastChangedBy: true
      LocalLastChangedBy,

      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      LocalLastChangedAt,

      @Semantics.systemDateTime.lastChangedAt: true
      LastChangedAt,

      _BaseEntity
}
