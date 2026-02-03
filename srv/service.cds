using { SALESORDERSIMULATION_0001 as repo }   from './external/SALESORDERSIMULATION_0001';
using { BillingReport as external } from './external/BillingReport';

service MyService {

    entity head as projection on repo.SalesOrder{
        key SalesOrder : String(10),
        SalesOrderType : String(4),
        SoldToParty : String(10)
    };
    entity Foo as projection on external.BillingDocument{
         key BillingDocument : String(10),
         SDDocumentCategory : String(4)
    }

    





 

// //   @requires: 'any'
//   entity SalesBillingReport {
//     key BillingDocument     : String(10);
//     key BillingDocumentItem : String(6);

//     SalesOrder              : String(10);
//     SalesOrderItem          : String(6);

//     Customer                : String(10);
//     CompanyCode             : String(4);

//     BillingDate             : Date;
//     NetAmount               : Decimal(15,2);

//     SalesOrganization       : String(4);
//     DistributionChannel     : String(2);
//     Division                : String(2);

//     OverallSDDocStatus      : String(1);
//   }

//    @readonly
    @cds.persistence.skip 
    entity FinalReport {
  
      // biling document  fields
      @title:'Bill.Doc'
      key BillingDocument : String(10);   //item level or header level
      @title : 'Bill.Type'
      BillingDocumentType : String(4) ;   //  entity BillingDocument
      @title : 'Sales Doc'
      SalesDocumentItem : String(6) ;    // entity BillingDocumentItem
      @title : 'Item'
      key BillingDocumentItem : String(6); //  entity BillingDocumentItem
      @title : 'Material'
      Product : String(40);           //  entity BillingDocumentItem
      @title : 'Bill.qty'
      BillingQuantity : Decimal(13, 3); //  entity BillingDocumentItem
      @title : 'Amt+Tax(DC)'
      TotalGrossAmount : Decimal(precision: 15); //entity BillingDocument
      @title : 'Pur.order'
      PurchaseOrderByCustomer : String(35);  //  entity BillingDocument
      @title : 'Sold-to pt'
      SoldToParty : String(10);             //  entity BillingDocument 
      @title:'Bill-to'
      PayerParty : String(10);                //  entity BillingDocument 
      @title:'Sales org.'
      SalesOrganization : String(4);        // entity  BillingDocument or  BillingDocumentItem
      @title : 'Bill.date'
      BillingDocumentDate : Date;       //  entity BillingDocument 
      @title : 'Amt w/o Tax(Doc.Cur)'
      NetAmount : Decimal(precision: 15); //  entity BillingDocumentItem
      @title : 'Bil Cr dat'
      BillCreationDate : Date;               // entity  BillingDocument or  BillingDocumentItem
      @title : 'Bill.curr'
      TransactionCurrency : String(3) ;  // entity  BillingDocument or  BillingDocumentItem or pricingelement
      @title : 'Bill-to Ci'
       CityName : String(40);      // entity BillingDocumentPartner 
      @title : 'Bill-to St'
       StreetName : String(60);    // entity BillingDocumentPartner
      @title : 'Distr. Chl'
       DistributionChannel : String(2);  // entity BillingDocument 
      @title : 'Incoterms'
       IncotermsLocation1 : String(70);   //  entity BillingDocument
      @title : 'Inco. 2'
      IncotermsLocation2 : String(70);  //  entity BillingDocument
      @title : 'Item cat.'
      SalesDocumentItemCategory : String(4) ;   //  entity BillingDocumentItem
      @title : 'Material Profit Centre'
      ProfitCenter : String(10);    //  entity BillingDocumentItem
      @title : 'Weight'
      ItemGrossWeight : Decimal(15, 3);  //  entity BillingDocumentItem
      @title : 'Ord.reason'
      SDDocumentReason : String(3); //  entity BillingDocumentItem
      @title : 'Pay.Terms'
      CustomerPaymentTerms : String(4);  //  entity BillingDocument
      @title : 'Plant'
      Plant : String(4); //  entity BillingDocumentItem
      @title : 'Poststatus'
      AccountingPostingStatus : String(1); //  entity BillingDocument
      @title : 'SalesDocTy'
      SalesDocumentItemType : String(1); //  entity BillingDocumentItem
      @title : 'Sal.Grp'
      SalesGroup : String(3);   //  entity BillingDocumentItem
      @title : 'Sales off.'
      SalesOffice : String(4); // entity BillingDocumentItem
      @title : 'Doc.cat.'
      SDDocumentCategory : String(4);  //  entity BillingDocument
      @title : 'St'
      Region : String(3);  // entity BillingDocumentPartner
      @title : 'Tax'
      TotalTaxAmount : Decimal(precision: 13); // entity BillingDocument
      @title : 'Tc'
      TaxCode : String(2);  // entity BillingDocument 
      @title : 'SO Header'
      salesCreationDate:Date; // sales order api
      @title:'SO Item Cr'     //  entity SalesOrder
      ReferenceSDDocument : String(10);

    }

}
