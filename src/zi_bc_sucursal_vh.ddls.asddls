@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sucursal Value Help'
@ObjectModel.dataCategory: #VALUE_HELP
@Search.searchable: true

/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define view entity ZI_BC_SUCURSAL_VH
  as select from zbc_succfg
{
      @EndUserText.label: 'Sucursal'
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: [ 'Description' ]
  key sucursal    as Sucursal,

      @EndUserText.label: 'Description'
      @Search.defaultSearchElement: true
      sucursal_name   as Description,

      @EndUserText.label: 'Company Code'
      company_code as CompanyCode
}
where is_active = 'X'
