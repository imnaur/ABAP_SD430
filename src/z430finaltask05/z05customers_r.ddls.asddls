@AbapCatalog: {
    viewEnhancementCategory: [ #PROJECTION_LIST ],
    extensibility: {
        extensible: true,
        elementSuffix: 'Y05',
        dataSources: [ 'Customers' ]
    } }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View for customers'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z05CUSTOMERS_R
  as select from z05customers as Customers
{
  key customerid as Customerid,
      first_name as FirstName,
      last_name  as LastName,
      city       as City,
      street     as Street,
      postcode   as Postcode
      //    zzphone_z05 as Phone, better with cds view exhancement...
      //    zzmail_z05 as Mail
}
