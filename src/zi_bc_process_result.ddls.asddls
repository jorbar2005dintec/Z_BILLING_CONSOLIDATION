@EndUserText.label: 'Billing Consolidation Processing Result'
define abstract entity ZI_BC_PROCESS_RESULT
{
  @EndUserText.label: 'Successful'
  IsSuccessful : abap_boolean;

  @EndUserText.label: 'Billing Document Request'
  BillingDocumentRequest : abap.char(35);

  @EndUserText.label: 'Remarks'
  Remarks : abap.char(255);
}
