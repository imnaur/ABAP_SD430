@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS enhancement for customers'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z05CUSTOMERS_C
  as select from Z05CUSTOMERS_R
{
  key Customerid,
      FirstName,
      LastName,
      
      
      City,
      Street,
      Postcode,
      ZZMailY05,
      ZZPhoneY05
}
