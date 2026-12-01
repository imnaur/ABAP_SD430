@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales report by customer'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z05CUSTOMERS_C_LIST
with parameters p_custid : z05customerid
  as select from Z05CUST_ORDERS_R( p_custid : $parameters.p_custid )
{
  key Customerid,
      @Semantics.amount.currencyCode: 'Currency'
      sum( Amount ) as TotalAmount,
      Currency,
      /* Associations */
      _Customers
}
group by
    Customerid,
    Currency

