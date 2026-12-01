extend view entity Z05_C_EmployeeQueryP with
association [1..1] to I_Country as _ZZCoutryZem on $projection.ZZCoutryZem = _ZZCoutryZem.Country

{
  Employee.ZZCoutryZem,
  Employee.ZZTitleZem,
  @EndUserText.label: 'Full Name'
  concat_with_space( Employee.FirstName, Employee.LastName, 1 ) as ZZFullNameZem,
  _ZZCoutryZem.IsEuropeanUnionMember                            as ZZEUBasedZem
}
