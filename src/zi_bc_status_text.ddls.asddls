@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Billing Consolidation Status Text'

@ObjectModel.dataCategory: #TEXT

@ObjectModel.representativeKey: 'ProcessingStatus'

define view entity ZI_BC_STATUS_TEXT

  as select from zbc_consta_t

{

      @ObjectModel.text.element: [
        'ProcessingStatusText'
      ]

  key processing_status
        as ProcessingStatus,


      @Semantics.language: true

  key language
        as Language,


      @Semantics.text: true

      status_text
        as ProcessingStatusText

}
