// const cds = require('@sap/cds');
// module.exports = cds.service.impl(async function() {
//     const salesSrv = await cds.connect.to('SALESORDERSIMULATION_0001'); 
//     const billingSrv = await cds.connect.to('BillingReport'); 

//     this.on('READ', 'head', async req => {        
//         return salesSrv.run(req.query);      
//     });
//      this.on('READ', 'Foo', async req => {        
//         return billingSrv.run(req.query);      
//     });

// //     const cds = require('@sap/cds');

// // module.exports = cds.service.impl(async function () {

// //   const salesSrv   = await cds.connect.to('API_SALES_ORDER_SRV');
// //   const billingSrv = await cds.connect.to('API_BILLING_DOCUMENT_SRV');

// //   this.on('READ', 'SalesBillingReport', async (req) => {

// //     // Extract simple filters ($filter) coming from List Report
// //     const where = req.query.SELECT.where || [];
// //     let fSalesOrder, fBillingDoc;

// //     where.forEach((x, i) => {
// //       if (x.ref?.[0] === 'SalesOrder' && where[i+1] === '=')
// //         fSalesOrder = where[i+2].val;

// //       if (x.ref?.[0] === 'BillingDocument' && where[i+1] === '=')
// //         fBillingDoc = where[i+2].val;
// //     });

// //     // ----------------------------
// //     // 1) GET Billing Items
// //     // ----------------------------
// //     const billQuery = SELECT
// //       .from('BillingReport.BillingDocumentItem')
// //       .columns(
// //         'BillingDocument',
// //         'BillingDocumentItem',
// //         // 'BillingDocumentDate',
// //         // 'CompanyCode',
// //         // 'Currency',
// //         'NetAmount',
// //         'SalesDocument',
// //         'SalesDocumentItem'
// //       );

// //     if (fBillingDoc) billQuery.where({ BillingDocument: fBillingDoc });

// //     let billing = await billingSrv.run(billQuery);
// //     if (!billing.length) return [];

// //     // ----------------------------
// //     // 2) Collect unique Sales Orders
// //     // ----------------------------
// //     let salesOrders = [...new Set(billing
// //       .map(b => b.SalesDocument)
// //       .filter(Boolean)
// //     )];

// //     if (fSalesOrder) {
// //       salesOrders = salesOrders.filter(so => so === fSalesOrder);
// //       billing = billing.filter(b => b.SalesDocument === fSalesOrder);
// //     }

// //     // ----------------------------
// //     // 3) GET Sales Order Header data
// //     // ----------------------------
// //     let salesMap = new Map();

// //     if (salesOrders.length) {
// //       const soQuery = SELECT
// //         .from('SALESORDERSIMULATION_0001.SalesOrder')
// //         .columns(
// //           'SalesOrder',
// //           'SoldToParty',
// //           'SalesOrganization',
// //           'DistributionChannel',
// //           'OrganizationDivision',
// //           'OverallSDDocStatus'
// //         )
// //         .where({ SalesOrder: { in: salesOrders } });

// //       const sales = await salesSrv.run(soQuery);
// //       sales.forEach(s => salesMap.set(s.SalesOrder, s));
// //     }

// //     // ----------------------------
// //     // 4) Merge both
// //     // ----------------------------
// //     const result = billing.map(b => {
// //       const s = salesMap.get(b.SalesDocument) || {};

// //       return {
// //         BillingDocument     : b.BillingDocument,
// //         BillingDocumentItem : b.BillingDocumentItem,

// //         SalesOrder          : b.SalesDocument,
// //         SalesOrderItem      : b.SalesDocumentItem,

// //         Customer            : s.SoldToParty || null,
// //         // CompanyCode         : b.CompanyCode,

// //         // BillingDate         : b.BillingDocumentDate,
// //         NetAmount           : b.NetAmount,
// //         // CurrencyCode        : b.Currency,

// //         SalesOrganization   : s.SalesOrganization || null,
// //         DistributionChannel : s.DistributionChannel || null,
// //         Division            : s.OrganizationDivision || null,

// //         OverallSDDocStatus  : s.OverallSDDocStatus || null
// //       };
// //     });

// //     return result;
// //   });
// // });

// });

// srv/service.js
const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
  const { FinalReport } = this.entities;

  // External services
  const billingSrv = await cds.connect.to('BillingReport');     // A_BillingDocument*, A_PricingElement, etc.
  const soSrv      = await cds.connect.to('SALESORDERSIMULATION_0001');  // A_SalesOrder*

   const salesSrv = await cds.connect.to('SALESORDERSIMULATION_0001'); 
    const billing = await cds.connect.to('BillingReport'); 

    this.on('READ', 'head', async req => {        
        return salesSrv.run(req.query);      
    });
     this.on('READ', 'Foo', async req => {        
        return billing.run(req.query);      
    });

  // Utility: chunking for IN-filters
  const chunk = (arr, size = 200) => {
    const res = [];
    for (let i = 0; i < arr.length; i += size) res.push(arr.slice(i, i + size));
    return res;
  };

  // Map formatter to ensure fixed-length IDs remain strings as-is
  const normalizeId = (v) => (v == null ? v : String(v));

  this.on('READ', FinalReport, async (req) => {
    // Respect incoming $filter/$top/$skip for efficiency
    // We implement paging at the item level (BillingDocumentItem)
    const { limit } = req.query.SELECT;
    const top  = limit?.rows ?? 200;     // default page size
    const skip = limit?.offset ?? 0;

    // Project only the fields we need from Billing document and item
    // We’ll first read from Items (drives the FinalReport cardinality).
    // Join to Header and Partner client-side for a single outbound call per entity set.
    // ---- Step 1: Read Items (A_BillingDocumentItem) ----
    const itemFields = [
      'BillingDocument',
      'BillingDocumentItem',
      'SalesDocumentItem',               // display field
      'Product',
      'BillingQuantity',
      'NetAmount',
      'TransactionCurrency',
      'SalesDocumentItemCategory',
      'ProfitCenter',
      'ItemGrossWeight',
      'SDDocumentReason',
      'Plant',
      'SalesGroup',
      'SalesOffice',
      'SalesDocumentItemType'            // note: you defined SalesDocumentItemType : String(1)
    ];

    // Apply any incoming filters that target item fields
    // CAP will forward supported filters to the external service.
    const itemQuery = await billingSrv.run(SELECT
      .from('BillingDocumentItem')
      .columns(itemFields)
      .limit(top, skip));

    // Merge original filters (if they reference item fields) into the item query
    // CAP typically propagates req.query automatically only for direct entity reads.
    // Since we are proxying, we can try to align where possible. For simplicity, we just run itemQuery as-is.
    const items = await billingSrv.run(itemQuery);

    if (!items?.length) return [];

    // ---- Step 2: Collect unique BillingDocument keys for header/partner reads ----
    // const billingDocs = [...new Set(items.map(it => normalizeId(it.BillingDocument)))];

    // // ---- Step 3: Read Headers (A_BillingDocument) ----
    // const headerFields = [
    //   'BillingDocument',
    //   'BillingDocumentType',
    //   'TotalGrossAmount',
    //   'PurchaseOrderByCustomer',
    //   'SoldToParty',
    //   'PayerParty',
    //   'SalesOrganization',
    //   'BillingDocumentDate',
    //   'BillCreationDate',
    //   'DistributionChannel',
    //   'IncotermsLocation1',
    //   'IncotermsLocation2',
    //   'CustomerPaymentTerms',
    //   'AccountingPostingStatus',
    //   'SDDocumentCategory',
    //   'TotalTaxAmount',
    //   'TaxCode',
    //   'ReferenceSDDocument' // Sales Order number reference (SO header)
    // ];

    // let headers = [];
    // for (const group of chunk(billingDocs, 200)) {
    //   const hq = SELECT.from('BillingDocument')
    //     .columns(headerFields)
    //     .where({ BillingDocument: { in: group } });
    //   const part = await billingSrv.run(hq);
    //   if (part?.length) headers = headers.concat(part);
    // }
    // const headerByBill = new Map(headers.map(h => [normalizeId(h.BillingDocument), h]));

    // // ---- Step 4: Read Partner Data (A_BillingDocumentPartner) for Bill-to address ----
    // // We need CityName, StreetName for Bill-to (PayerParty).
    // // If you specifically need the "Bill-to" partner role, use role "RE" (Payer) or "RG" (Bill-to) as per your setup.
    // // Common roles in SD: 'RE' (Bill-to), 'RG' (Payer) etc. Adjust if needed.
    // const partnerFields = [
    //   'BillingDocument',
    //   'PartnerFunction',   // to filter for Bill-to / Payer if needed
    //   'CityName',
    //   'StreetName'
    // ];

    // let partners = [];
    // for (const group of chunk(billingDocs, 200)) {
    //   // If you want strictly "Bill-to", filter by PartnerFunction eq 'RE' (or 'RG' depending on system)
    //   // Here we fetch all and pick the best match later.
    //   const pq = SELECT.from('BillingDocumentPartner')
    //     .columns(partnerFields)
    //     .where({ BillingDocument: { in: group } });
    //   const part = await billingSrv.run(pq);
    //   if (part?.length) partners = partners.concat(part);
    // }

    // // Prefer Bill-to over Payer for address fields if available
    // const partnerByBill = partners.reduce((acc, p) => {
    //   const b = normalizeId(p.BillingDocument);
    //   const current = acc.get(b);
    //   // Choose in priority: Bill-to (e.g., 'RE') then fallback to Payer (e.g., 'RG') else first seen
    //   const score = (pf) => (pf === 'RE' ? 2 : pf === 'RG' ? 1 : 0);
    //   if (!current || score(p.PartnerFunction) > score(current.PartnerFunction)) {
    //     acc.set(b, p);
    //   }
    //   return acc;
    // }, new Map());

    // // ---- Step 5: Collect unique Sales Orders from headers -> fetch Sales Order header for creation date ----
    // const soNumbers = [
    //   ...new Set(headers.map(h => normalizeId(h.ReferenceSDDocument)).filter(Boolean))
    // ];
    // let soHeaders = [];
    // if (soNumbers.length) {
    //   for (const group of chunk(soNumbers, 200)) {
    //     const soq = SELECT.from('SalesOrder')
    //       .columns(['SalesOrder', 'CreationDate'])
    //       .where({ SalesOrder: { in: group } });
    //     const part = await soSrv.run(soq);
    //     if (part?.length) soHeaders = soHeaders.concat(part);
    //   }
    // }
    // const soById = new Map(soHeaders.map(so => [normalizeId(so.SalesOrder), so]));

    // // ---- Step 6: Build FinalReport rows ----
    // const rows = items.map(it => {
    //   const billNo = normalizeId(it.BillingDocument);
    //   const header = headerByBill.get(billNo) || {};
    //   const partner = partnerByBill.get(billNo) || {};
    //   const soId = normalizeId(header.ReferenceSDDocument);
    //   const so = soById.get(soId) || {};

    //   return {
    //     BillingDocument         : billNo,
    //     BillingDocumentType     : header.BillingDocumentType,
    //     SalesDocumentItem       : normalizeId(it.SalesDocumentItem),
    //     BillingDocumentItem     : normalizeId(it.BillingDocumentItem),
    //     Product                 : it.Product,
    //     BillingQuantity         : it.BillingQuantity,
    //     TotalGrossAmount        : header.TotalGrossAmount,
    //     PurchaseOrderByCustomer : header.PurchaseOrderByCustomer,
    //     SoldToParty             : header.SoldToParty,
    //     PayerParty              : header.PayerParty,
    //     SalesOrganization       : header.SalesOrganization,
    //     BillingDocumentDate     : header.BillingDocumentDate,
    //     NetAmount               : it.NetAmount,
    //     BillCreationDate        : header.BillCreationDate,
    //     TransactionCurrency     : it.TransactionCurrency || header.TransactionCurrency, // prefer item
    //     CityName                : partner.CityName,
    //     StreetName              : partner.StreetName,
    //     DistributionChannel     : header.DistributionChannel,
    //     IncotermsLocation1      : header.IncotermsLocation1,
    //     IncotermsLocation2      : header.IncotermsLocation2,
    //     SalesDocumentItemCategory: it.SalesDocumentItemCategory,
    //     ProfitCenter            : it.ProfitCenter,
    //     ItemGrossWeight         : it.ItemGrossWeight,
    //     SDDocumentReason        : it.SDDocumentReason,
    //     CustomerPaymentTerms    : header.CustomerPaymentTerms,
    //     Plant                   : it.Plant,
    //     AccountingPostingStatus : header.AccountingPostingStatus,
    //     SalesDocumentItemType   : it.SalesDocumentItemType,
    //     SalesGroup              : it.SalesGroup,
    //     SalesOffice             : it.SalesOffice,
    //     SDDocumentCategory      : header.SDDocumentCategory,
    //     Region                  : partner.Region,     // If you need Region, add it to partnerFields & query
    //     TotalTaxAmount          : header.TotalTaxAmount,
    //     TaxCode                 : header.TaxCode,
    //     salesCreationDate       : so.CreationDate,    // from SalesOrder header
    //     ReferenceSDDocument     : header.ReferenceSDDocument
    //   };
    // });

    // ---- Step 7: Server-side filtering on the assembled rows (as fallback) ----
    // If the incoming filter references fields not filterable upstream, you can apply post-filter here using cds.ql helpers or custom logic.
    // For now, we just return rows as-is and rely on upstream & pagination.

    // return rows;
  });
});