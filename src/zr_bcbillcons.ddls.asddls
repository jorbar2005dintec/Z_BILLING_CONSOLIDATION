@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Billing Consolidation'
@Metadata.allowExtensions: true
@AbapCatalog.viewEnhancementCategory: [ #PROJECTION_LIST ]

define root view entity ZR_BCBILLCONS
  as select from zbc_billcons as BillingConsolidation

  association [0..1] to ZI_BC_STATUS_TEXT as _ProcessingStatusText on  $projection.ProcessingStatus   = _ProcessingStatusText.ProcessingStatus
                                                                   and _ProcessingStatusText.Language = $session.system_language

{
  key BillingConsolidation.consolidation_uuid           as ConsolidationUUID,

      BillingConsolidation.source_billing_document      as SourceBillingDocument,

      @Semantics.amount.currencyCode: 'TransactionCurrency'
      BillingConsolidation.source_billing_net_amount    as SourceBillingNetAmount,

      BillingConsolidation.source_billing_date          as SourceBillingDate,

      BillingConsolidation.customer                     as Customer,

      BillingConsolidation.sucursal                     as Sucursal,

      BillingConsolidation.company_code                 as CompanyCode,

      BillingConsolidation.transaction_currency         as TransactionCurrency,

      BillingConsolidation.source_document_reference_id as SourceDocumentReferenceID,

      BillingConsolidation.billing_document_request     as BillingDocumentRequest,

      BillingConsolidation.consolidated_billing_doc     as ConsolidatedBillingDoc,

      @ObjectModel.text.element: [ 'ProcessingStatusText' ]
      BillingConsolidation.processing_status            as ProcessingStatus,

      @Semantics.text: true
      _ProcessingStatusText.ProcessingStatusText        as ProcessingStatusText,

      BillingConsolidation.remarks                      as Remarks,

      BillingConsolidation.retry_count                  as RetryCount,

      BillingConsolidation.application_job_name         as ApplicationJobName,

      BillingConsolidation.application_job_run_id       as ApplicationJobRunID,

      BillingConsolidation.processing_started_at        as ProcessingStartedAt,

      BillingConsolidation.processing_completed_at      as ProcessingCompletedAt,

      @Semantics.user.createdBy: true
      BillingConsolidation.local_created_by             as LocalCreatedBy,

      @Semantics.systemDateTime.createdAt: true
      BillingConsolidation.local_created_at             as LocalCreatedAt,

      @Semantics.user.lastChangedBy: true
      BillingConsolidation.local_last_changed_by        as LocalLastChangedBy,

      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      BillingConsolidation.local_last_changed_at        as LocalLastChangedAt,

      @Semantics.systemDateTime.lastChangedAt: true
      BillingConsolidation.last_changed_at              as LastChangedAt,

      _ProcessingStatusText
}
