@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Übung 7 + 8'
@Metadata.ignorePropagatedAnnotations: true
@AbapCatalog: {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [ #PROJECTION_LIST ],
    extensibility.dataSources: [ 'Employee' ],
    extensibility.elementSuffix: 'ZEM'
}
@ObjectModel: {
    usageType: {
        serviceQuality: #X,
        sizeCategory: #S,
        dataClass: #MIXED
    }
}


define view entity Z05_R_Employee
  as select from z05employ as Employee
  association [0..1] to Z05_R_Department as _Department on $projection.DepartmentId = _Department.DepartmentId

{
  key employee_id           as EmployeeId,
      first_name            as FirstName,
      last_name             as LastName,
      birth_date            as BirthDate,
      entry_date            as EntryDate,
      department_id         as DepartmentId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      annual_salary         as AnnualSalary,
      @EndUserText.label: 'Currency Key'
      currency_code         as CurrencyCode,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt,
      _Department
}

// comments with -- or /* ...*/ or //
