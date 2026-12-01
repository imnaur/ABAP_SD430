@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View for cust orders'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z05CUST_ORDERS_R
with parameters p_custid : z05customerid
  as select from z05cust_orders
  association to Z05CUSTOMERS_R as _Customers on $projection.Customerid = _Customers.Customerid
{
  key orderid    as Orderid,
  key customerid as Customerid,
      @Semantics.amount.currencyCode: 'Currency'
      amount     as Amount,
      currency   as Currency,
      _Customers
      
}
where customerid = $parameters.p_custid
