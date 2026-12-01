@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Übung 16'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z05_C_DepartmentQuery
  with parameters
    p_target_curr : /dmo/currency_code,
    @EndUserText.label: 'Date of evaluation'
    @Environment.systemField: #SYSTEM_DATE
    p_date        : /dmo/flight_date //can type with abap.dats

  as select from     Z05_C_EmployeeQueryP( p_target_curr: $parameters.p_target_curr , p_date: $parameters.p_date ) as e
    right outer join Z05_R_Department                                                                              as d on e.DepartmentId = d.DepartmentId

{
  key d.DepartmentId,
      d.Description,
      avg( e.CompanyAffiliation as abap.dec(11, 1)) as AverageAffiliation,
      e.CurrencyCode,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      sum( e.AnnualSalaryConverted )                as TotalSalary
}
group by
  d.DepartmentId,
  d.Description,
  e.CurrencyCode
