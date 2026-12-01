@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Exposed CDS View / Übung 12'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z05_C_EmployeeQuery
  as select from Z05_R_Employee
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,

      division( dats_days_between( _Department._Employee.EntryDate, $session.system_date ), 365, 1 ) as CompanyAffiliation,

      /* Associations */

      _Department,
      _Department.Description                                                                        as DepartmentDescription,
      //      _Department._Assistant.LastName                                        as AssistantName,
      concat_with_space( _Department._Assistant.FirstName, _Department._Assistant.LastName, 1 )      as AssistantName,

      @EndUserText.label: 'Employee Role'
      @EndUserText.quickInfo: 'Employee role details'
      case EmployeeId
      when _Department.HeadId then 'H'
      when _Department.AssistantId then 'A'
      else ''
      end                                                                                            as EmployeeRole,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      AnnualSalary,
      @EndUserText.label: 'Monthly Salary'
      @EndUserText.quickInfo: 'Monthly salary'
      @Semantics.amount.currencyCode: 'CurrencyCode'
      cast(  (cast( AnnualSalary as abap.fltp)  / 12.0)  as abap.dec(15,2) )                         as MonthlySalary,
      CurrencyCode,
      cast( 'USD' as abap.cuky )                                                                     as CurrencyCodeUSD,

      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      @EndUserText.label: 'Annual Salary Converted'
      @EndUserText.quickInfo: 'Annual salary converted'
      currency_conversion( amount => AnnualSalary,
      source_currency => CurrencyCode,
      target_currency => $projection.CurrencyCodeUSD,
      exchange_rate_date => $session.system_date,
      error_handling => 'SET_TO_NULL' )                                                              as AnnualSalaryConverted,
      @EndUserText.label: 'Monthly Salary Converted'
      @EndUserText.quickInfo: 'Monthly salary converted'
      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      cast(  (cast( $projection.AnnualSalaryConverted as abap.fltp)  / 12.0)  as abap.dec(15,2) )    as MonthlySalaryConverted
}
