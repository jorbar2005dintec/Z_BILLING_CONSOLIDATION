@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Periodicity Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true

define view entity ZI_BC_PERIOD_VH
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE(
      p_domain_name: 'ZBC_D_PERIODICITY'
    ) as DomainValue

  left outer join DDCDS_CUSTOMER_DOMAIN_VALUE_T(
      p_domain_name: 'ZBC_D_PERIODICITY'
    ) as DomainText

    on  DomainText.domain_name =
        DomainValue.domain_name

    and DomainText.value_position =
        DomainValue.value_position

    and DomainText.language =
        $session.system_language
{
      @ObjectModel.text.element: [ 'PeriodicityDescription' ]
      @Search.defaultSearchElement: true
  key DomainValue.value_low as Periodicity,

      @Semantics.text: true
      DomainText.text        as PeriodicityDescription
}
