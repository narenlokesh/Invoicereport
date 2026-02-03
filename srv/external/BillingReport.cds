/* checksum : 797dec902a901c04cb460e68603edc66 */
@cds.external : true
@odata.containment : true
@CodeList.CurrencyCodes.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.CurrencyCodes.CollectionPath : 'Currencies'
@CodeList.UnitsOfMeasure.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.UnitsOfMeasure.CollectionPath : 'UnitsOfMeasure'
@Common.ApplyMultiUnitBehaviorForSortingAndFiltering : true
@Capabilities.FilterFunctions : [
  'eq',
  'ne',
  'gt',
  'ge',
  'lt',
  'le',
  'and',
  'or',
  'contains',
  'startswith',
  'endswith',
  'any',
  'all'
]
@SAP__support.TechnicalInfoLinks.Url : '../../../../default/iwbep/common/0001/$metadata'
@SAP__support.TechnicalInfoLinks.FunctionImport : 'GetTechnicalInfoLinks'
@Capabilities.SupportedFormats : [ 'application/json', 'application/pdf' ]
@PDF.Features.DocumentDescriptionReference : '../../../../default/iwbep/common/0001/$metadata'
@PDF.Features.DocumentDescriptionCollection : 'MyDocumentDescriptions'
@PDF.Features.ArchiveFormat : true
@PDF.Features.Border : true
@PDF.Features.CoverPage : true
@PDF.Features.FitToPage : true
@PDF.Features.FontName : true
@PDF.Features.FontSize : true
@PDF.Features.HeaderFooter : true
@PDF.Features.IANATimezoneFormat : true
@PDF.Features.Margin : true
@PDF.Features.Padding : true
@PDF.Features.ResultSizeDefault : 20000
@PDF.Features.ResultSizeMaximum : 20000
@PDF.Features.Signature : true
@PDF.Features.TextDirectionLayout : true
@PDF.Features.Treeview : true
@PDF.Features.UploadToFileShare : true
@Capabilities.KeyAsSegmentSupported : true
@Capabilities.AsynchronousRequestsSupported : true
service BillingReport {
  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Pricing Document'
  @Common.SemanticKey : [
    'PrcgDocHostObjSONTInUppercase',
    'PrcgDocumentHostObjectNodeID',
    'PricingDocument'
  ]
  @Common.SAPObjectNodeType.Name : 'PricingDocument'
  entity PricingDocument_Type {
    @Core.ComputedDefaultValue : true
    @Common.IsUpperCase : true
    @Common.Label : 'Doc. Condition No.'
    @Common.Heading : 'Doc.Cond.'
    @Common.QuickInfo : 'Number of the Document Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMV'
    key PricingDocument : String(10) not null;
    @Core.ComputedDefaultValue : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.QuickInfo : 'Business Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODEID'
    key PrcgDocumentHostObjectNodeID : String(90) not null;
    @Core.ComputedDefaultValue : true
    @Common.IsUpperCase : true
    @Common.Label : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type (SONT) in Uppercase Letters'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODESONT'
    key PrcgDocHostObjSONTInUppercase : String(30) not null;
    // @Common.Composition : true
    // _PricingDocumentElement : Composition of many PricingDocumentHeaderElement_Type on _PricingDocumentElement._PricingDocument = $self;
    // @Common.Composition : true
    // _PricingDocumentItem : Composition of many PricingDocumentItem_Type on _PricingDocumentItem._PricingDocument = $self;
  } actions {
    action UpdatePrices(
      @Common.Label : 'Pricing Type'
      @Common.FieldControl : #Mandatory
      @Common.ValueListForValidation : true
      @Common.IsUpperCase : true
      @Common.Heading : 'PrTy'
      @Common.QuickInfo : 'Pricing Type'
      @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNPRS'
      PricingType : String(1) not null
    );
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Pricing Document Items'
  @Common.SemanticKey : [
    'PricingDocumentItem',
    'PrcgDocHostObjSONTInUppercase',
    'PrcgDocumentHostObjectNodeID',
    'PricingDocument'
  ]
  @Common.SAPObjectNodeType.Name : 'PricingDocumentItem'
  entity PricingDocumentItem_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Doc. Condition No.'
    @Common.Heading : 'Doc.Cond.'
    @Common.QuickInfo : 'Number of the Document Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMV'
    key PricingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.QuickInfo : 'Business Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODEID'
    key PrcgDocumentHostObjectNodeID : String(90) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type (SONT) in Uppercase Letters'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODESONT'
    key PrcgDocHostObjSONTInUppercase : String(30) not null;
    // @Core.Computed : true
    // @Common.IsDigitSequence : true
    // @Common.Label : 'Item'
    // @Common.Heading : 'ItemNo'
    // @Common.QuickInfo : 'Condition item number'
    // @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPOSN'
    // key PricingDocumentItem : String(6) not null;
    // _PricingDocument : Association to one PricingDocument_Type;
    // @Common.Composition : true
    // _PricingDocumentItemElement : Composition of many PricingDocumentItemElement_Type on _PricingDocumentItemElement._PricingDocumentItem = $self;
  } actions {
    action UpdatePrices(
      @Common.Label : 'Pricing Type'
      @Common.FieldControl : #Mandatory
      @Common.ValueListForValidation : true
      @Common.IsUpperCase : true
      @Common.Heading : 'PrTy'
      @Common.QuickInfo : 'Pricing Type'
      @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNPRS'
      PricingType : String(1) not null
    );
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Item Pricing Elements'
  @Common.SemanticKey : [
    'PricingDocItemElementCounter',
    'PricingProcedureStep',
    'PricingDocumentItem',
    'PrcgDocHostObjSONTInUppercase',
    'PrcgDocumentHostObjectNodeID',
    'PricingDocument'
  ]
  @Common.SAPObjectNodeType.Name : 'PricingDocumentItemElement'
  entity PricingDocumentItemElement_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Doc. Condition No.'
    @Common.Heading : 'Doc.Cond.'
    @Common.QuickInfo : 'Number of the Document Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMV'
    key PricingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.QuickInfo : 'Business Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODEID'
    key PrcgDocumentHostObjectNodeID : String(90) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type (SONT) in Uppercase Letters'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODESONT'
    key PrcgDocHostObjSONTInUppercase : String(30) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item'
    @Common.Heading : 'ItemNo'
    @Common.QuickInfo : 'Condition item number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPOSN'
    key PricingDocumentItem : String(6) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Step Number'
    @Common.Heading : 'Step'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STUNR'
    key PricingProcedureStep : String(3) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Counter'
    @Common.Heading : 'Cntr'
    @Common.QuickInfo : 'Condition Counter'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_COND_COUNT'
    key PricingDocItemElementCounter : String(3) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Type'
    @Common.Heading : 'CnTy'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSCHA'
    ConditionType : String(4) not null;
    @Core.Computed : true
    @Common.Label : 'Description'
    PriceElementDescription : String(30) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionClass'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Class'
    @Common.Heading : 'CCl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KOAID'
    ConditionClass : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionCalculationType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Calculation Type'
    @Common.Heading : 'CalTy'
    @Common.QuickInfo : 'Calculation Type for Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KRECH_LONG'
    ConditionCalculationType : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionCategory'
    @Core.Computed : true
    @Common.Label : 'Condition Category'
    @Common.Heading : 'CdCat'
    @Common.QuickInfo : 'Condition Category (Examples: Tax, Freight, Price, Cost)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNTYP'
    ConditionCategory : String(1) not null;
    @Measures.ISOCurrency : ConditionCurrency
    @Common.Label : 'Condition Amount'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_RATE_AMOUNT'
    ConditionRateAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERS'
    ConditionCurrency : String(3) not null;
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Pricing Unit'
    @Common.Heading : 'per'
    @Common.QuickInfo : 'Condition Pricing Unit'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPEIN'
    ConditionQuantity : Decimal(precision: 5);
    @Core.Computed : true
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Quantity'
    @Common.QuickInfo : 'Quantity of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_QUANTITY'
    ConditionBaseQuantity : Decimal(24, 9);
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Condition Qty'
    @Common.Heading : 'ISO Code for Condition Quantity'
    @Common.QuickInfo : 'ISO Unit Code for Condition Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_CNDN_QTY_ISOUNIT'
    ConditionQuantityISOUnit : String(3) not null;
    @Common.IsUnit : true
    @Common.Label : 'Condition Unit'
    @Common.Heading : 'UoM'
    @Common.QuickInfo : 'Condition Unit in the Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVMEI'
    ConditionQuantitySAPUnit : String(3) not null;
    @Measures.Unit : ConditionRateRatioSAPUnit
    @Measures.UNECEUnit : ConditionRateRatioISOUnit
    @Common.Label : 'Ratio'
    @Common.QuickInfo : 'Condition Ratio (in Percent or Per Mille)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_RATIO'
    ConditionRateRatio : Decimal(24, 9);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Unit Code for Condition Ratio'
    ConditionRateRatioISOUnit : String(3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    ConditionRateRatioSAPUnit : String(3) not null;
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Condition Value'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_VALUE'
    ConditionAmount : Decimal(precision: 15);
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Cndn Bs Amt'
    @Common.Heading : 'Condition Basis Amount'
    @Common.QuickInfo : 'Amount of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_BASE_AMOUNT'
    ConditionBaseAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Condition Rounding Difference'
    @Common.QuickInfo : 'Rounding-Off Difference of a Condition'
    CndnRoundingOffDiffAmount : Decimal(precision: 5) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesTaxCode'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Code'
    @Common.Heading : 'Tx'
    @Common.QuickInfo : 'Tax on Sales/Purchases Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MWSKZ'
    TaxCode : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'PricingVariantCondition'
    @Core.Computed : true
    @Common.Label : 'Variant Key'
    @Common.Heading : 'Variant'
    @Common.QuickInfo : 'Variant Condition Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VARCOND'
    VariantCondition : String(26) not null;
    @Common.SAPObjectNodeTypeReference : 'PricingStructureCondition'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Structure Condition'
    @Common.Heading : 'StrucC'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDUPL'
    StructureCondition : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Is Group Condition'
    @Common.QuickInfo : 'Condition Is a Group Condition'
    IsGroupCondition : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'UsedforVariantConfig'
    @Common.Heading : 'Var.'
    @Common.QuickInfo : 'Condition Used for Variant Configuration'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVARC'
    ConditionIsForConfiguration : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Accruals'
    @Common.Heading : 'Accr.'
    @Common.QuickInfo : 'Condition is Relevant for Accrual  (e.g. Freight)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KRUEK'
    IsRelevantForAccrual : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Intercomp.Billing'
    @Common.Heading : 'ICB'
    @Common.QuickInfo : 'Condition for Intercompany Billing'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KFKIV'
    CndnIsRelevantForIntcoBilling : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Record No.'
    @Common.Heading : 'CondRecNo.'
    @Common.QuickInfo : 'Number of Condition Record'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMH'
    ConditionRecord : String(10) not null;
    @Core.Computed : true
    @Common.Label : 'Condition Pricing Date'
    PriceConditionDeterminationDte : Date;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionOrigin'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Origin'
    @Common.Heading : 'Orig'
    @Common.QuickInfo : 'Origin of the Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KHERK'
    ConditionOrigin : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionControl'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Control'
    @Common.Heading : 'Ctrl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSTEU'
    ConditionControl : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionInactiveReason'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Inactive Condition'
    @Common.Heading : 'Inact'
    @Common.QuickInfo : 'Condition is Inactive'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KINAK'
    ConditionInactiveReason : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Changed Manually'
    @Common.Heading : 'Man'
    @Common.QuickInfo : 'Condition Changed Manually'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KMPRS'
    ConditionIsManuallyChanged : Boolean;
    @Core.Computed : true
    @Common.Label : 'Statistical'
    @Common.Heading : 'Stat'
    @Common.QuickInfo : 'Condition is used for statistics'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSTAT'
    ConditionIsForStatistics : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Indirect Quotation'
    @Common.QuickInfo : 'Indirect Quotation Is Used for Condition Exchange Rate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRC_CNDN_EXCH_RATE_IS_INDRCT'
    ConditionExchRateIsIndrctQtan : Boolean;
    @Core.Computed : true
    @Common.Label : 'Condition Exchange Rate'
    @Common.QuickInfo : 'Exchange Rate That Applies to a Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRC_CNDN_ABSLT_EXCH_RATE'
    ConditionAbsoluteExchangeRate : Decimal(9, 5);
    @Core.Computed : true
    @Common.Label : 'Numerator'
    @Common.QuickInfo : 'Numerator for Converting to Base UoM'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_NUMERATOR'
    ConditionToBaseQtyNmrtr : Decimal(precision: 10);
    @Core.Computed : true
    @Common.Label : 'Denominator'
    @Common.QuickInfo : 'Denominator for Converting to Base UoM'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_DENOMINATOR'
    ConditionToBaseQtyDnmntr : Decimal(precision: 10);
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Access'
    @Common.Heading : 'AcNo'
    @Common.QuickInfo : 'Access sequence - Access number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KOLNR'
    AccessNumberOfAccessSequence : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Account Key'
    @Common.Heading : 'ActKy'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVSL1'
    AccountKeyForGLAccount : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'G/L Account'
    @Common.Heading : 'G/L Acct'
    @Common.QuickInfo : 'G/L Account Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SAKNR'
    GLAccount : String(10);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Accruals Account'
    @Common.Heading : 'Accrs.Acc.'
    @Common.QuickInfo : 'Number of Accruals Account'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SAKNR_ACCR'
    AccrualsGLAccount : String(10);
    // _PricingDocument : Association to one PricingDocument_Type {  };
    // _PricingDocumentItem : Association to one PricingDocumentItem_Type;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header Pricing Elements'
  @Common.SemanticKey : [
    'PricingDocumentElementCounter',
    'PricingProcedureStep',
    'PrcgDocHostObjSONTInUppercase',
    'PrcgDocumentHostObjectNodeID',
    'PricingDocument'
  ]
  @Common.SAPObjectNodeType.Name : 'PricingDocumentHeaderElement'
  entity PricingDocumentHeaderElement_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Doc. Condition No.'
    @Common.Heading : 'Doc.Cond.'
    @Common.QuickInfo : 'Number of the Document Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMV'
    key PricingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.QuickInfo : 'Business Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODEID'
    key PrcgDocumentHostObjectNodeID : String(90) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type (SONT) in Uppercase Letters'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRICINGDOCHOSTOBJECTNODESONT'
    key PrcgDocHostObjSONTInUppercase : String(30) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Step Number'
    @Common.Heading : 'Step'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STUNR'
    key PricingProcedureStep : String(3) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Counter'
    @Common.Heading : 'Cntr'
    @Common.QuickInfo : 'Condition Counter'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_COND_COUNT'
    key PricingDocumentElementCounter : String(3) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Type'
    @Common.Heading : 'CnTy'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSCHA'
    ConditionType : String(4) not null;
    @Core.Computed : true
    @Common.Label : 'Description'
    PriceElementDescription : String(30) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionClass'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Class'
    @Common.Heading : 'CCl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KOAID'
    ConditionClass : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionCalculationType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Calculation Type'
    @Common.Heading : 'CalTy'
    @Common.QuickInfo : 'Calculation Type for Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KRECH_LONG'
    ConditionCalculationType : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionCategory'
    @Core.Computed : true
    @Common.Label : 'Condition Category'
    @Common.Heading : 'CdCat'
    @Common.QuickInfo : 'Condition Category (Examples: Tax, Freight, Price, Cost)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNTYP'
    ConditionCategory : String(1) not null;
    @Measures.ISOCurrency : ConditionCurrency
    @Common.Label : 'Condition Amount'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_RATE_AMOUNT'
    ConditionRateAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERS'
    ConditionCurrency : String(3) not null;
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Pricing Unit'
    @Common.Heading : 'per'
    @Common.QuickInfo : 'Condition Pricing Unit'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPEIN'
    ConditionQuantity : Decimal(precision: 5);
    @Core.Computed : true
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Quantity'
    @Common.QuickInfo : 'Quantity of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_QUANTITY'
    ConditionBaseQuantity : Decimal(24, 9);
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Condition Qty'
    @Common.Heading : 'ISO Code for Condition Quantity'
    @Common.QuickInfo : 'ISO Unit Code for Condition Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_CNDN_QTY_ISOUNIT'
    ConditionQuantityISOUnit : String(3) not null;
    @Common.IsUnit : true
    @Common.Label : 'Condition Unit'
    @Common.Heading : 'UoM'
    @Common.QuickInfo : 'Condition Unit in the Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVMEI'
    ConditionQuantitySAPUnit : String(3) not null;
    @Measures.Unit : ConditionRateRatioSAPUnit
    @Measures.UNECEUnit : ConditionRateRatioISOUnit
    @Common.Label : 'Ratio'
    @Common.QuickInfo : 'Condition Ratio (in Percent or Per Mille)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_RATIO'
    ConditionRateRatio : Decimal(24, 9);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Unit Code for Condition Ratio'
    ConditionRateRatioISOUnit : String(3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    ConditionRateRatioSAPUnit : String(3) not null;
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Condition Value'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_VALUE'
    ConditionAmount : Decimal(precision: 15);
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Cndn Bs Amt'
    @Common.Heading : 'Condition Basis Amount'
    @Common.QuickInfo : 'Amount of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_BASE_AMOUNT'
    ConditionBaseAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Condition Rounding Difference'
    @Common.QuickInfo : 'Rounding-Off Difference of a Condition'
    CndnRoundingOffDiffAmount : Decimal(precision: 5);
    @Common.SAPObjectNodeTypeReference : 'SalesTaxCode'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Code'
    @Common.Heading : 'Tx'
    @Common.QuickInfo : 'Tax on Sales/Purchases Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MWSKZ'
    TaxCode : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'PricingVariantCondition'
    @Core.Computed : true
    @Common.Label : 'Variant Key'
    @Common.Heading : 'Variant'
    @Common.QuickInfo : 'Variant Condition Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VARCOND'
    VariantCondition : String(26) not null;
    @Common.SAPObjectNodeTypeReference : 'PricingStructureCondition'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Structure Condition'
    @Common.Heading : 'StrucC'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDUPL'
    StructureCondition : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Is Group Condition'
    @Common.QuickInfo : 'Condition Is a Group Condition'
    IsGroupCondition : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'UsedforVariantConfig'
    @Common.Heading : 'Var.'
    @Common.QuickInfo : 'Condition Used for Variant Configuration'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVARC'
    ConditionIsForConfiguration : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Accruals'
    @Common.Heading : 'Accr.'
    @Common.QuickInfo : 'Condition is Relevant for Accrual  (e.g. Freight)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KRUEK'
    IsRelevantForAccrual : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Intercomp.Billing'
    @Common.Heading : 'ICB'
    @Common.QuickInfo : 'Condition for Intercompany Billing'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KFKIV'
    CndnIsRelevantForIntcoBilling : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Record No.'
    @Common.Heading : 'CondRecNo.'
    @Common.QuickInfo : 'Number of Condition Record'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMH'
    ConditionRecord : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionOrigin'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Origin'
    @Common.Heading : 'Orig'
    @Common.QuickInfo : 'Origin of the Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KHERK'
    ConditionOrigin : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionControl'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Control'
    @Common.Heading : 'Ctrl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSTEU'
    ConditionControl : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionInactiveReason'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Inactive Condition'
    @Common.Heading : 'Inact'
    @Common.QuickInfo : 'Condition is Inactive'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KINAK'
    ConditionInactiveReason : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Changed Manually'
    @Common.Heading : 'Man'
    @Common.QuickInfo : 'Condition Changed Manually'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KMPRS'
    ConditionIsManuallyChanged : Boolean;
    @Core.Computed : true
    @Common.Label : 'Statistical'
    @Common.Heading : 'Stat'
    @Common.QuickInfo : 'Condition is used for statistics'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSTAT'
    ConditionIsForStatistics : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Indirect Quotation'
    @Common.QuickInfo : 'Indirect Quotation Is Used for Condition Exchange Rate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRC_CNDN_EXCH_RATE_IS_INDRCT'
    ConditionExchRateIsIndrctQtan : Boolean;
    @Core.Computed : true
    @Common.Label : 'Condition Exchange Rate'
    @Common.QuickInfo : 'Exchange Rate That Applies to a Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRC_CNDN_ABSLT_EXCH_RATE'
    ConditionAbsoluteExchangeRate : Decimal(9, 5);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Account Key'
    @Common.Heading : 'ActKy'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVSL1'
    AccountKeyForGLAccount : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'G/L Account'
    @Common.Heading : 'G/L Acct'
    @Common.QuickInfo : 'G/L Account Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SAKNR'
    GLAccount : String(10);
    _PricingDocument : Association to one PricingDocument_Type;
  };

  @cds.external : true
  type D_BillgDocCrteFrmSDDocRefPP {
    @Common.IsUpperCase : true
    @Common.Label : 'SD Document'
    @Common.Heading : 'Document'
    @Common.QuickInfo : 'Sales and Distribution Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN'
    SDDocument : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Type'
    @Common.Heading : 'BillT'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKART'
    BillingDocumentType : String(4) not null;
    @Common.Label : 'Billing Date'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKDAT'
    BillingDocumentDate : Date;
    @Common.IsUpperCase : true
    @Common.Label : 'Dest. Country/Region'
    @Common.Heading : 'Dest. Ctry/Reg'
    @Common.QuickInfo : 'Destination Country/Region'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LLAND'
    DestinationCountry : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Organization'
    @Common.Heading : 'SOrg.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKORG'
    SalesOrganization : String(4) not null;
    @Common.Label : 'SD Document Category'
    @Common.Heading : 'Doc.Cat.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBTYPL'
    SDDocumentCategory : String(4) not null;
  };

  @cds.external : true
  type D_BillgDocCrteFrmSDDocCtrlPP {
    @Common.Label : 'Default Billing Date'
    @Common.QuickInfo : 'Default Billing Document Date'
    DefaultBillingDocumentDate : Date;
    @Common.IsUpperCase : true
    @Common.Label : 'Default Billing Type'
    @Common.QuickInfo : 'Default Billing Document Type'
    DefaultBillingDocumentType : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Posting Block'
    @Common.Heading : 'FIBk'
    @Common.QuickInfo : 'Blocked for transfer to accounting'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=RFBFK'
    AutomPostingToAcctgIsDisabled : Boolean not null;
    @Common.Label : 'Billing up to'
    @Common.Heading : 'Bill up to'
    @Common.QuickInfo : 'Date up to which billing is to be carried out'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKDAT_BIS'
    CutOffBillingDocumentDate : Date;
  };

  @cds.external : true
  type SAP__Message {
    code : String not null;
    message : String not null;
    target : String;
    additionalTargets : many String not null;
    transition : Boolean not null;
    @odata.Type : 'Edm.Byte'
    numericSeverity : Integer not null;
    longtextUrl : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header'
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _PricingDocument,
      InsertRestrictions: { Insertable: false },
      UpdateRestrictions: { Updatable: false },
      DeleteRestrictions: { Deletable: false },
      SortRestrictions: { Sortable: false },
      FilterRestrictions: { Filterable: false }
    },
    { NavigationProperty: _Text, InsertRestrictions: { Insertable: true } }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_Item', '_Partner', '_PricingDocument', '_Text' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Core.OptimisticConcurrency : [ 'LastChangeDateTime' ]
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    { Property: TotalNetAmount, AllowedExpressions: 'MultiValue' },
    { Property: TotalTaxAmount, AllowedExpressions: 'MultiValue' },
    { Property: TotalGrossAmount, AllowedExpressions: 'MultiValue' },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionQuantity],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionBaseQuantity],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionQuantityISOUnit],
    //   AllowedExpressions: 'MultiValue'
    // // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionQuantitySAPUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionRateRatio],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionRateRatioISOUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionRateRatioSAPUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/ConditionAmount],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentElement/CndnRoundingOffDiffAmount],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionQuantity],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionBaseQuantity],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionQuantityISOUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionQuantitySAPUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionRateRatio],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionRateRatioISOUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionRateRatioSAPUnit],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/ConditionAmount],
    //   AllowedExpressions: 'MultiValue'
    // },
    // {
    //   Property: ![_PricingDocument/_PricingDocumentItem/_PricingDocumentItemElement/CndnRoundingOffDiffAmount],
    //   AllowedExpressions: 'MultiValue'
    // }
  ]
  entity BillingDocument {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Document'
    @Common.Heading : 'Bill. Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VF'
    key BillingDocument : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'SDDocumentCategory'
    @Core.Computed : true
    @Common.Label : 'SD Document Category'
    @Common.Heading : 'Doc.Cat.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBTYPL'
    SDDocumentCategory : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingDocumentCategory'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Category'
    @Common.Heading : 'BlCat'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKTYP'
    BillingDocumentCategory : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingDocumentType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Type'
    @Common.Heading : 'BillT'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKART'
    BillingDocumentType : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Created By'
    @Common.QuickInfo : 'Name of Person Responsible for Creating the Object'
    CreatedByUser : String(12) not null;
    @Core.Computed : true
    @Common.Label : 'Created On'
    @Common.QuickInfo : 'Record Creation Date'
    CreationDate : Date;
    @Core.Computed : true
    @Common.Label : 'Time'
    @Common.QuickInfo : 'Entry time'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ERZET'
    CreationTime : Time not null;
    @Core.Computed : true
    @Common.Label : 'Changed On'
    @Common.Heading : 'Chngd On'
    @Common.QuickInfo : 'Last Changed On'
    LastChangeDate : Date;
    @odata.Precision : 7
    @odata.Type : 'Edm.DateTimeOffset'
    @Core.Computed : true
    @Common.Label : 'Time Stamp'
    @Common.QuickInfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TIMESTAMPL'
    LastChangeDateTime : Timestamp;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Logical System'
    @Common.Heading : 'Log.System'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LOGSYS'
    LogicalSystem : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Organization'
    @Common.Heading : 'SOrg.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKORG'
    SalesOrganization : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Distribution Channel'
    @Common.Heading : 'DChl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VTWEG'
    DistributionChannel : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'Division'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Division'
    @Common.Heading : 'Dv'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPART'
    Division : String(2) not null;
    @Common.Label : 'Billing Date'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKDAT'
    BillingDocumentDate : Date;
    @Core.Computed : true
    @Common.Label : 'Canceled'
    @Common.Heading : 'Can'
    @Common.QuickInfo : 'Billing document is canceled'
    BillingDocumentIsCancelled : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Canceled Bill. Doc.'
    @Common.Heading : 'CancBillDc'
    @Common.QuickInfo : 'Number of canceled billing document'
    CancelledBillingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Combination Criteria'
    @Common.Heading : 'Combination Criteria in the Billing Doc.'
    @Common.QuickInfo : 'Combination criteria in the billing document'
    BillingDocCombinationCriteria : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Intrastat Relevance'
    @Common.Heading : 'relevant for Intrastat'
    @Common.QuickInfo : 'Relevant for Intrastat Reporting'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INTRA_REL'
    IsIntrastatReportingRelevant : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Intrastat Exclusion'
    @Common.Heading : 'exclude from Intrastat'
    @Common.QuickInfo : 'Exclude from Intrastat Reporting'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INTRA_EXCL'
    IsIntrastatReportingExcluded : Boolean not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Net Value'
    @Common.QuickInfo : 'Net Value in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=NETWR'
    TotalNetAmount : Decimal(precision: 15) not null;
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Statistics Currency'
    @Common.Heading : 'Curr.'
    StatisticsCurrency : String(3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Tax Amount'
    @Common.QuickInfo : 'Tax Amount in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MWSBP'
    TotalTaxAmount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Total Amount'
    TotalGrossAmount : Decimal(precision: 15) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerPriceGroup'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Price Group'
    @Common.Heading : 'CPG'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KONDA'
    CustomerPriceGroup : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Price List Type'
    @Common.Heading : 'PL'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PLTYP'
    PriceListType : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Departure C/R'
    @Common.Heading : 'TDC'
    @Common.QuickInfo : 'Tax Departure Country/Region'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LANDTX'
    TaxDepartureCountry : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'VAT Registration No.'
    @Common.QuickInfo : 'VAT Registration Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STCEG'
    VATRegistration : String(20) not null;
    @Common.SAPObjectNodeTypeReference : 'VATRegistrationOrigin'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Origin Sales Tax No.'
    @Common.Heading : 'OSI'
    @Common.QuickInfo : 'Origin of Sales Tax Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STCEG_H'
    VATRegistrationOrigin : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Ctry/Rgn Sls Tax No.'
    @Common.Heading : 'STC'
    @Common.QuickInfo : 'Country/Region of Sales Tax ID Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STCEG_L'
    VATRegistrationCountry : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.1 Customer'
    @Common.Heading : 'Tx2Cs'
    @Common.QuickInfo : 'Tax Classification 1 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK1'
    CustomerTaxClassification1 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.2 Customer'
    @Common.Heading : 'Tx2Cs'
    @Common.QuickInfo : 'Tax Classification 2 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK2'
    CustomerTaxClassification2 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.3 Customer'
    @Common.Heading : 'Tx3Cs'
    @Common.QuickInfo : 'Tax Classification 3 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK3'
    CustomerTaxClassification3 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.4 Customer'
    @Common.Heading : 'Tx4Cs'
    @Common.QuickInfo : 'Tax Classification 4 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK4'
    CustomerTaxClassification4 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.5 Customer'
    @Common.Heading : 'Tx5Cs'
    @Common.QuickInfo : 'Tax Classification 5 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK5'
    CustomerTaxClassification5 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.6 Customer'
    @Common.Heading : 'Tx6Cs'
    @Common.QuickInfo : 'Tax Classification 6 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK6'
    CustomerTaxClassification6 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.7 Customer'
    @Common.Heading : 'Tx7Cs'
    @Common.QuickInfo : 'Tax Classification 7 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK7'
    CustomerTaxClassification7 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.8 Customer'
    @Common.Heading : 'Tx8Cs'
    @Common.QuickInfo : 'Tax Classification 8 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK8'
    CustomerTaxClassification8 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerTaxClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Class.9 Customer'
    @Common.Heading : 'Tx9Cs'
    @Common.QuickInfo : 'Tax Classification 9 for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TAXK9'
    CustomerTaxClassification9 : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'EU Triangular Deal'
    @Common.QuickInfo : 'Indicator: Triangular Deal Within the EU'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=XEGDR'
    IsEUTriangularDeal : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Pricing Procedure'
    @Common.Heading : 'PriPr.'
    @Common.QuickInfo : 'Pricing Procedure in Pricing'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KALSMASD'
    SDPricingProcedure : String(6) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Shipping Conditions'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VSBED'
    ShippingCondition : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'IncotermsVersion'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Incoterms Version'
    @Common.Heading : 'IncoV'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCOV'
    IncotermsVersion : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'IncotermsClassification'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Incoterms'
    @Common.Heading : 'IncoT'
    @Common.QuickInfo : 'Incoterms (Part 1)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO1'
    IncotermsClassification : String(3) not null;
    @Core.Computed : true
    @Common.Label : 'Incoterms (Part 2)'
    @Common.Heading : 'Inco. 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO2'
    IncotermsTransferLocation : String(28) not null;
    @Core.Computed : true
    @Common.Label : 'Incoterms Location 1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO2_L'
    IncotermsLocation1 : String(70) not null;
    @Core.Computed : true
    @Common.Label : 'Incoterms Location 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO3_L'
    IncotermsLocation2 : String(70) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Payer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNRG'
    PayerParty : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Contract Account'
    @Common.Heading : 'Cont.Account'
    @Common.QuickInfo : 'Contract Account Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CORR_VKONT_KK'
    ContractAccount : String(12) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Terms of Payment'
    @Common.QuickInfo : 'Key for Terms of Payment'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=DZTERM'
    CustomerPaymentTerms : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'PaymentMethod'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Payment Method'
    @Common.Heading : 'PM'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SCHZW_BSEG'
    PaymentMethod : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Payment Reference'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KIDNO'
    PaymentReference : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Fixed Value Date'
    @Common.Heading : 'FixValDate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VALDT'
    FixedValueDate : Date;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Addit. Value Days'
    @Common.Heading : 'AValD'
    @Common.QuickInfo : 'Additional Value Days'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VALTG'
    AdditionalValueDays : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Mandate Reference'
    @Common.QuickInfo : 'Unique Reference to Mandate for each Payee'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SEPA_MNDID'
    SEPAMandate : String(35) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Company Code'
    @Common.Heading : 'CoCd'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BUKRS'
    CompanyCode : String(4) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Fiscal Year'
    @Common.Heading : 'Year'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GJAHR'
    FiscalYear : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.Heading : 'Doc. No.'
    @Common.QuickInfo : 'Document Number of an Accounting Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BELNR_D'
    AccountingDocument : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerAccountAssignmentGroup'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Acct Assmt Grp Cust.'
    @Common.Heading : 'AAGC'
    @Common.QuickInfo : 'Account Assignment Group for Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KTGRD'
    CustomerAccountAssignmentGroup : String(2) not null;
    @Core.Computed : true
    @Common.Label : 'Set Exchange Rate'
    @Common.Heading : 'SRate'
    @Common.QuickInfo : 'Exchange Rate Setting'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CPKUR'
    AccountingExchangeRateIsSet : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Abs.Exch.Rate Acct.'
    @Common.Heading : 'AbsExchRt-Act'
    @Common.QuickInfo : 'Absolute exchange rate for FI postings'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KURRF_ABS'
    AbsltAccountingExchangeRate : Decimal(9, 5) not null;
    @Core.Computed : true
    @Common.Label : 'Indirect Quotation'
    @Common.QuickInfo : 'Accounting exchange rate quotation is indirect'
    AcctgExchangeRateIsIndrctQtan : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Translation Date'
    @Common.Heading : 'TranslDate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WWERT_D'
    ExchangeRateDate : Date;
    @Common.SAPObjectNodeTypeReference : 'ExchangeRateType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Exchange Rate Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KURST'
    ExchangeRateType : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Reference'
    @Common.QuickInfo : 'Reference Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=XBLNR_V1'
    DocumentReferenceID : String(16) not null;
    @Core.Computed : true
    @Common.Label : 'Assignment'
    @Common.QuickInfo : 'Assignment Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ORDNR_V'
    AssignmentReference : String(18) not null;
    @Common.SAPObjectNodeTypeReference : 'ReversalReason'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Reversal Reason'
    @Common.Heading : 'Rev.Reas.'
    @Common.QuickInfo : 'Reason for Reversal or Inverse Posting'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STGRD'
    ReversalReason : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Dunning Area'
    @Common.Heading : 'Area'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MABER'
    DunningArea : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'DunningBlockingReason'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Dunning Block'
    @Common.Heading : 'Block'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MANSP'
    DunningBlockingReason : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'DunningKey'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Dunning Key'
    @Common.Heading : 'Dunn.Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSCHL'
    DunningKey : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Relevant for Accrual'
    @Common.Heading : 'Is Relevant for Accrual'
    @Common.QuickInfo : 'Is relevant for accrual'
    IsRelevantForAccrual : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sold-to Party'
    @Common.Heading : 'Sold-to'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNAG'
    SoldToParty : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Trading Partner No.'
    @Common.Heading : 'Tr.Prt'
    @Common.QuickInfo : 'Company ID of Trading Partner'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=RASSC'
    PartnerCompany : String(6) not null;
    @Core.Computed : true
    @Common.Label : 'Customer Reference'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BSTKD'
    PurchaseOrderByCustomer : String(35) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerGroup'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Group'
    @Common.Heading : 'CGrp'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDGRP'
    CustomerGroup : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'Country'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Dest. Country/Region'
    @Common.Heading : 'Dest. Ctry/Reg'
    @Common.QuickInfo : 'Destination Country/Region'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LLAND'
    Country : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'City Code'
    @Common.Heading : 'Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CITYC'
    CityCode : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales District'
    @Common.Heading : 'SDst'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BZIRK'
    SalesDistrict : String(6) not null;
    @Common.SAPObjectNodeTypeReference : 'Region'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Region'
    @Common.Heading : 'Rg'
    @Common.QuickInfo : 'Region (State, Province, County)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=REGIO'
    Region : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'County Code'
    @Common.Heading : 'CCd'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=COUNC'
    County : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Credit Control Area'
    @Common.Heading : 'CCAr'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KKBER'
    CreditControlArea : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Doc. Condition No.'
    @Common.Heading : 'Doc.Cond.'
    @Common.QuickInfo : 'Number of the Document Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KNUMV'
    PricingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'SAP Object Type'
    @Common.QuickInfo : 'RAP SOT: SAP Object Type'
    SAPObjectTypeInUppercase : String(30) not null;
    @Common.SAPObjectNodeTypeReference : 'OverallSDProcessStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Overall Status'
    @Common.Heading : 'OS'
    @Common.QuickInfo : 'Overall Processing Status (Header/All Items)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GBSTK'
    OverallSDProcessStatus : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'OverallBillingDocumentStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Status'
    @Common.QuickInfo : 'SD Billing Status'
    OverallBillingStatus : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingDocAcctgPostingStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Posting Status'
    @Common.Heading : 'PS'
    @Common.QuickInfo : 'Posting Status of Billing Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BUCHK'
    AccountingPostingStatus : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingDocAcctgTransferStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Posting Status'
    @Common.Heading : 'PsSt'
    @Common.QuickInfo : 'Status for Transfer to Accounting'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=RFBSK'
    AccountingTransferStatus : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingIssueType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Issue Type'
    @Common.QuickInfo : 'Billing Issue Type'
    BillingIssueType : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'InvoiceListStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Invoice List Status'
    @Common.Heading : 'ILSt'
    @Common.QuickInfo : 'Invoice list status of billing document'
    InvoiceListStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'All Items'
    @Common.Heading : 'AI'
    @Common.QuickInfo : 'Incompletion Status (All Items)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UVALL_SU'
    OvrlItmGeneralIncompletionSts : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'OverallSDDocPrcgIncompltnSts'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Pricing – All Items'
    @Common.Heading : 'PI'
    @Common.QuickInfo : 'Pricing Incompletion Status (All Items)'
    OverallPricingIncompletionSts : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'InvoiceListType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Invoice List Type'
    @Common.Heading : 'ILTyp'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKART_RL'
    InvoiceListType : String(4) not null;
    @Core.Computed : true
    @Common.Label : 'Inv. List Bill. Date'
    @Common.Heading : 'InvList BD'
    @Common.QuickInfo : 'Billing date for the invoice list'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKDAT_RL'
    InvoiceListBillingDate : Date;
    SAP__Messages : many SAP__Message not null;
    @Common.Composition : true
    _Item : Composition of many BillingDocumentItem on _Item._BillingDocument = $self;
    @Common.Composition : true
    _Partner : Composition of many BillingDocumentPartner on _Partner._BillingDocument = $self;
    _PricingDocument : Composition of one PricingDocument_Type {  };
    @Common.Composition : true
    _Text : Composition of many BillingDocumentText on _Text._BillingDocument = $self;
  } actions {
    action CreateFromSDDocument(
      _Control : D_BillgDocCrteFrmSDDocCtrlPP not null,
      _Reference : many D_BillgDocCrteFrmSDDocRefPP not null
    ) returns many BillingDocument not null;
    action PostToAccounting();
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Items'
  @Common.SemanticKey : [ 'BillingDocumentItem', 'BillingDocument' ]
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _BillingDocument,
      DeepUpdateSupport: { Supported: false }
    },
    {
      NavigationProperty: _ItemText,
      InsertRestrictions: { Insertable: true }
    }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_BillingDocument', '_ItemPartner', '_ItemText' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Core.OptimisticConcurrency : [ '_BillingDocument/LastChangeDateTime' ]
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    { Property: BillingQuantity, AllowedExpressions: 'MultiValue' },
    {
      Property: BillingQuantityUnitSAPCode,
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: BillingQuantityUnitISOCode,
      AllowedExpressions: 'MultiValue'
    },
    { Property: BillingQuantityInBaseUnit, AllowedExpressions: 'MultiValue' },
    { Property: BaseUnitSAPCode, AllowedExpressions: 'MultiValue' },
    { Property: BaseUnitISOCode, AllowedExpressions: 'MultiValue' },
    {
      Property: MRPRequiredQuantityInBaseUnit,
      AllowedExpressions: 'MultiValue'
    },
    { Property: ItemGrossWeight, AllowedExpressions: 'MultiValue' },
    { Property: ItemNetWeight, AllowedExpressions: 'MultiValue' },
    { Property: ItemWeightUnitSAPCode, AllowedExpressions: 'MultiValue' },
    { Property: ItemWeightUnitISOCode, AllowedExpressions: 'MultiValue' },
    { Property: ItemVolume, AllowedExpressions: 'MultiValue' },
    { Property: ItemVolumeUnitSAPCode, AllowedExpressions: 'MultiValue' },
    { Property: ItemVolumeUnitISOCode, AllowedExpressions: 'MultiValue' },
    { Property: NetAmount, AllowedExpressions: 'MultiValue' },
    { Property: GrossAmount, AllowedExpressions: 'MultiValue' },
    {
      Property: PricingScaleQuantityInBaseUnit,
      AllowedExpressions: 'MultiValue'
    },
    { Property: TaxAmount, AllowedExpressions: 'MultiValue' },
    { Property: CostAmount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal1Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal2Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal3Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal4Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal5Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal6Amount, AllowedExpressions: 'MultiValue' },
    {
      Property: EligibleAmountForCashDiscount,
      AllowedExpressions: 'MultiValue'
    },
    { Property: CreditRelatedPrice, AllowedExpressions: 'MultiValue' }
  ]
  entity BillingDocumentItem {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Document'
    @Common.Heading : 'Bill. Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VF'
    key BillingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item'
    @Common.QuickInfo : 'Billing Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSNR_VF'
    key BillingDocumentItem : String(6) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesDocumentItemCategory'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Doc. Item Cat.'
    @Common.Heading : 'Sales Doc. Item Category'
    @Common.QuickInfo : 'Sales Document Item Category'
    SalesDocumentItemCategory : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesDocumentItemType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Item Type'
    @Common.Heading : 'IT'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSAR'
    SalesDocumentItemType : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Returns'
    @Common.Heading : 'Ret'
    @Common.QuickInfo : 'Returns item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SHKZG_VF'
    ReturnItemProcessingType : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Created By'
    @Common.QuickInfo : 'Name of Person Responsible for Creating the Object'
    CreatedByUser : String(12) not null;
    @Core.Computed : true
    @Common.Label : 'Created On'
    @Common.QuickInfo : 'Record Creation Date'
    CreationDate : Date;
    @Core.Computed : true
    @Common.Label : 'Time'
    @Common.QuickInfo : 'Entry time'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ERZET'
    CreationTime : Time not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Logical System'
    @Common.Heading : 'Log.System'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LOGSYS'
    ReferenceLogicalSystem : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Division of Order'
    @Common.Heading : 'DivOr'
    @Common.QuickInfo : 'Division in Sales Order Header'
    OrganizationDivision : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'Division'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Division'
    @Common.Heading : 'Dv'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPART'
    Division : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Office'
    @Common.Heading : 'SOff.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKBUR'
    SalesOffice : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCTNUMBER'
    Product : String(40) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Entered'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MATWA'
    OriginallyRequestedMaterial : String(40) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'EAN/UPC'
    @Common.QuickInfo : 'International Article Number (EAN/UPC)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=EAN11'
    InternationalArticleNumber : String(18) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Pricing Ref. Matl'
    @Common.QuickInfo : 'Pricing Reference Material'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PMATN'
    PricingReferenceMaterial : String(40) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Batch'
    @Common.QuickInfo : 'Batch Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CHARG_D'
    Batch : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'ProductGroup'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Group'
    @Common.Heading : 'Prd Group'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCTGROUP'
    ProductGroup : String(9) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalProductGroup1'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Group 1'
    @Common.Heading : 'MG 1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MVGR1'
    AdditionalMaterialGroup1 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalProductGroup2'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Group 2'
    @Common.Heading : 'MG 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MVGR2'
    AdditionalMaterialGroup2 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalProductGroup3'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Group 3'
    @Common.Heading : 'MG 3'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MVGR3'
    AdditionalMaterialGroup3 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalProductGroup4'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Group 4'
    @Common.Heading : 'MG 4'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MVGR4'
    AdditionalMaterialGroup4 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalProductGroup5'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Group 5'
    @Common.Heading : 'MG 5'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MVGR5'
    AdditionalMaterialGroup5 : String(3) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Configuration'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CUOBJ_VA'
    ProductConfiguration : String(18) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Plant'
    @Common.Heading : 'Plnt'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WERKS_D'
    Plant : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'StorageLocation'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Storage Location'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LGORT_D'
    StorageLocation : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Region of Dlv. Plant'
    @Common.Heading : 'Reg'
    @Common.QuickInfo : 'Region in which plant is located'
    PlantRegion : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'County of Dlv. Plant'
    @Common.Heading : 'Cty'
    @Common.QuickInfo : 'County in which plant is located'
    PlantCounty : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'City of Deliv. Plant'
    @Common.Heading : 'Cty'
    @Common.QuickInfo : 'City in which plant is located'
    PlantCity : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Mat.Determ.Active'
    @Common.QuickInfo : 'ID for material determination'
    MaterialDeterminationType : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Sold'
    @Common.QuickInfo : 'Sales Billing: Product Sold'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SDBIL_SOLD_PRODUCT'
    SoldProduct : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Item Description'
    @Common.QuickInfo : 'Short Text for Sales Order Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ARKTX'
    BillingDocumentItemText : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Serv. Rendered Date'
    @Common.Heading : 'Serv.R.Dte'
    @Common.QuickInfo : 'Date on which services are rendered'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FBUDA'
    ServicesRenderedDate : Date;
    @Core.Computed : true
    @Measures.Unit : BillingQuantityUnitSAPCode
    @Measures.UNECEUnit : BillingQuantityUnitISOCode
    @Common.Label : 'Invoiced Quantity'
    @Common.QuickInfo : 'Actual Invoiced Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FKIMG'
    BillingQuantity : Decimal(13, 3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Sales Unit'
    @Common.Heading : 'SU'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VRKME'
    BillingQuantityUnitSAPCode : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Quantity Unit in ISO Code'
    BillingQuantityUnitISOCode : String(3) not null;
    @Core.Computed : true
    @Measures.Unit : BaseUnitSAPCode
    @Measures.UNECEUnit : BaseUnitISOCode
    @Common.Label : 'Billing Qty in SKU'
    @Common.Heading : 'Bill. Qty in SKU'
    @Common.QuickInfo : 'Billing quantity in stock keeping unit'
    BillingQuantityInBaseUnit : Decimal(13, 3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Base Unit of Measure'
    @Common.Heading : 'BUn'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MEINS'
    BaseUnitSAPCode : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Base unit ISO code'
    @Common.Heading : 'BUI'
    @Common.QuickInfo : 'Base unit of measure in ISO code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MEINS_ISO'
    BaseUnitISOCode : String(3) not null;
    @Core.Computed : true
    @Measures.Unit : BaseUnitSAPCode
    @Measures.UNECEUnit : BaseUnitISOCode
    @Common.Label : 'Required Quantity'
    @Common.QuickInfo : 'Required quantity for mat.management in stockkeeping units'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LMENG'
    MRPRequiredQuantityInBaseUnit : Decimal(13, 3) not null;
    @Core.Computed : true
    @Common.Label : 'Denominator'
    @Common.QuickInfo : 'Denominator (divisor) for conversion of sales Qty into SKU'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UMVKN'
    BillingToBaseQuantityDnmntr : Decimal(precision: 5) not null;
    @Core.Computed : true
    @Common.Label : 'Numerator'
    @Common.QuickInfo : 'Numerator (factor) for conversion of sales quantity into SKU'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UMVKZ'
    BillingToBaseQuantityNmrtr : Decimal(precision: 5) not null;
    @Core.Computed : true
    @Measures.Unit : ItemWeightUnitSAPCode
    @Measures.UNECEUnit : ItemWeightUnitISOCode
    @Common.Label : 'Gross Weight'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BRGEW_15'
    ItemGrossWeight : Decimal(15, 3) not null;
    @Core.Computed : true
    @Measures.Unit : ItemWeightUnitSAPCode
    @Measures.UNECEUnit : ItemWeightUnitISOCode
    @Common.Label : 'Net Weight'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=NTGEW_15'
    ItemNetWeight : Decimal(15, 3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Unit of Weight'
    @Common.Heading : 'WUn'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GEWEI'
    ItemWeightUnitSAPCode : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Unit of weight ISO'
    @Common.Heading : 'WUn'
    @Common.QuickInfo : 'Unit of weight in ISO code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GEWEI_ISO'
    ItemWeightUnitISOCode : String(3) not null;
    @Core.Computed : true
    @Measures.Unit : ItemVolumeUnitSAPCode
    @Measures.UNECEUnit : ItemVolumeUnitISOCode
    @Common.Label : 'Volume'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VOLUM_15'
    ItemVolume : Decimal(15, 3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Volume Unit'
    @Common.Heading : 'VUn'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VOLEH'
    ItemVolumeUnitSAPCode : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Volume unit ISO'
    @Common.Heading : 'VUI'
    @Common.QuickInfo : 'Volume unit in ISO code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VOLEH_ISO'
    ItemVolumeUnitISOCode : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingPlanBillingRule'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Rule'
    @Common.Heading : 'BR'
    @Common.QuickInfo : 'Rule in billing plan/invoice plan'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FAREG'
    BillingPlanRule : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Bill. Plan No.'
    @Common.Heading : 'Bill. Plan'
    @Common.QuickInfo : 'Billing Plan Number / Invoicing Plan Number'
    BillingPlan : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item'
    @Common.QuickInfo : 'Item for billing plan/invoice plan/payment cards'
    BillingPlanItem : String(6) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Net Value'
    @Common.QuickInfo : 'Net Value of Billing item in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=NETWR_FP'
    NetAmount : Decimal(precision: 15) not null;
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Gross Value'
    @Common.QuickInfo : 'Gross Value of the Billing Item in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BRTWR_FP'
    GrossAmount : Decimal(precision: 15) not null;
    @Core.Computed : true
    @Common.Label : 'Pricing Date'
    @Common.Heading : 'Pricing Dt'
    @Common.QuickInfo : 'Date for Pricing and Exchange Rate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRSDT'
    PricingDate : Date;
    @Core.Computed : true
    @Common.Label : 'Abs. Exch. Rate Prc.'
    @Common.Heading : 'Abs.Exch.Rate.Prc.'
    @Common.QuickInfo : 'Absolute exchange rate for price determination'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KURSK_ABS'
    AbsltPriceDetnExchangeRate : Decimal(9, 5) not null;
    @Core.Computed : true
    @Common.Label : 'PrcExchRateIsIndirct'
    @Common.Heading : 'Prc.Det.Exch.Rate Is Indirect Quotation'
    @Common.QuickInfo : 'Pricing exchange rate quotation is indirect'
    PriceDetnExchRateIsIndrctQtan : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Translation Date'
    @Common.Heading : 'TranslDate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WWERT_D'
    PriceDetnExchangeRateDate : Date;
    @Core.Computed : true
    @Measures.Unit : BillingQuantityUnitSAPCode
    @Measures.UNECEUnit : BillingQuantityUnitISOCode
    @Common.Label : 'Scale Quantity'
    @Common.QuickInfo : 'Scale Quantity in base unit of measure'
    PricingScaleQuantityInBaseUnit : Decimal(13, 3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Tax Amount'
    @Common.QuickInfo : 'Tax Amount in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MWSBP'
    TaxAmount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Cost'
    @Common.QuickInfo : 'Cost in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAVWR'
    CostAmount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 1'
    @Common.QuickInfo : 'Subtotal 1 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI1'
    Subtotal1Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 2'
    @Common.QuickInfo : 'Subtotal 2 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI2'
    Subtotal2Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 3'
    @Common.QuickInfo : 'Subtotal 3 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI3'
    Subtotal3Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 4'
    @Common.QuickInfo : 'Subtotal 4 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI4'
    Subtotal4Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 5'
    @Common.QuickInfo : 'Subtotal 5 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI5'
    Subtotal5Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 6'
    @Common.QuickInfo : 'Subtotal 6 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI6'
    Subtotal6Amount : Decimal(precision: 13) not null;
    @Common.SAPObjectNodeTypeReference : 'SDDocItemStatisticalValControl'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Statistical Value'
    @Common.Heading : 'Stat.'
    @Common.QuickInfo : 'Statistical Values'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KOWRR'
    StatisticalValueControl : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Cash Discount'
    @Common.Heading : 'CDc'
    @Common.QuickInfo : 'Cash Discount Indicator'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SKTOF'
    CashDiscountIsDeductible : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Group 1'
    @Common.Heading : 'CGr1'
    @Common.QuickInfo : 'Customer Condition Group 1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDKG1'
    CustomerConditionGroup1 : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Group 2'
    @Common.Heading : 'CGr2'
    @Common.QuickInfo : 'Customer Condition Group 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDKG2'
    CustomerConditionGroup2 : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Group 3'
    @Common.Heading : 'CGr3'
    @Common.QuickInfo : 'Customer Condition Group 3'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDKG3'
    CustomerConditionGroup3 : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Group 4'
    @Common.Heading : 'CGr4'
    @Common.QuickInfo : 'Customer Condition Group 4'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDKG4'
    CustomerConditionGroup4 : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Group 5'
    @Common.Heading : 'CGr5'
    @Common.QuickInfo : 'Customer Condition Group 5'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KDKG5'
    CustomerConditionGroup5 : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Manual Price'
    @Common.Heading : 'MPr'
    @Common.QuickInfo : 'Status manual price change'
    ManualPriceChangeType : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'MaterialPricingGroup'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Material Price Grp'
    @Common.Heading : 'MPG'
    @Common.QuickInfo : 'Material Price Group'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KONDM'
    MaterialPricingGroup : String(2) not null;
    @Core.Computed : true
    @Common.Label : 'Abs.Exch.rate stats'
    @Common.Heading : 'AbsExRateStat'
    @Common.QuickInfo : 'Absolute exchange rate for statistics'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STCUR_ABS'
    AbsltStatisticsExchangeRate : Decimal(9, 5) not null;
    @Core.Computed : true
    @Common.Label : 'StatExcRateIsIndirct'
    @Common.Heading : 'Stat.Exch.Rate Is Indirect Quotation'
    @Common.QuickInfo : 'Statistics exchange rate quotation is indirect'
    StatisticsExchRateIsIndrctQtan : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Pricing Ref.Material'
    @Common.Heading : 'Pricing Ref.Matl'
    @Common.QuickInfo : 'Pricing reference material of main item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UPMAT'
    MainItemPricingRefMaterial : String(40) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'MnItem MatPricingGrp'
    @Common.Heading : 'MnItem MPG'
    @Common.QuickInfo : 'Material pricing group of main item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UKONM'
    MainItemMaterialPricingGroup : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Overtime Category'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CATS_OVERTIME_CATEGORY'
    TimeSheetOvertimeCategory : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Departure Ctry/Reg.'
    @Common.Heading : 'DeCR'
    @Common.QuickInfo : 'Departure Country/Region (from which the goods are sent)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ALAND'
    DepartureCountry : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'TaxJurisdiction'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Jurisdiction'
    @Common.Heading : 'Tax Jur.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TXJCD'
    TaxJurisdiction : String(15) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_1'
    ProductTaxClassification1 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_2'
    ProductTaxClassification2 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 3'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_3'
    ProductTaxClassification3 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 4'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_4'
    ProductTaxClassification4 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 5'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_5'
    ProductTaxClassification5 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 6'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_6'
    ProductTaxClassification6 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 7'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_7'
    ProductTaxClassification7 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 8'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_8'
    ProductTaxClassification8 : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Product Tax Classification 9'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCT_TAX_CLASSIFICATION_9'
    ProductTaxClassification9 : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesTaxCode'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Code'
    @Common.Heading : 'Tx'
    @Common.QuickInfo : 'Tax on Sales/Purchases Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MWSKZ'
    TaxCode : String(2) not null;
    @Core.Computed : true
    @Common.Label : 'Tax Rate Valid-From'
    @Common.QuickInfo : 'Valid-From Date of the Tax Rate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FOT_TXDAT_FROM'
    TaxRateValidityStartDate : Date;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Cash Disc. Bas.'
    @Common.Heading : 'CashDiscount Basis'
    @Common.QuickInfo : 'Amount eligible for cash discount in document currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SKFBP'
    EligibleAmountForCashDiscount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Business Area'
    @Common.Heading : 'BusA'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GSBER'
    BusinessArea : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Profit Center'
    @Common.Heading : 'Profit Ctr'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRCTR'
    ProfitCenter : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'WBS Element'
    @Common.QuickInfo : 'Work Breakdown Structure Element (WBS Element) Edited'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PS_POSID_EDIT'
    WBSElementExternalID : String(24) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Provider Contract'
    @Common.QuickInfo : 'Identification of a Provider Contract'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VTKEY_KK'
    ProviderContract : String(20) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Provider Contract Item'
    ProviderContractItem : String(6) not null;
    @Core.Computed : true
    @Common.Label : 'Per. of Perf. Start'
    @Common.Heading : 'Start Date'
    @Common.QuickInfo : 'Period of Performance Start Date'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FM_PEROP_SD_LOW'
    BillingPeriodOfPerfStartDate : Date;
    @Core.Computed : true
    @Common.Label : 'Per. of Perf. End'
    @Common.Heading : 'End Date'
    @Common.QuickInfo : 'Period of Performance End Date'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FM_PEROP_SD_HIGH'
    BillingPeriodOfPerfEndDate : Date;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Controlling Area'
    @Common.Heading : 'COAr'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KOKRS'
    ControllingArea : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Cost Center'
    @Common.Heading : 'Cost Ctr'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KOSTL'
    CostCenter : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'MaterialAccountAssignmentGroup'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Acct Assmt Grp Mat.'
    @Common.Heading : 'AAGM'
    @Common.QuickInfo : 'Account Assignment Group for Material'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KTGRM'
    MatlAccountAssignmentGroup : String(2) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Reference Document'
    @Common.Heading : 'Ref. Doc.'
    @Common.QuickInfo : 'Document Number of Reference Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VGBEL'
    ReferenceSDDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Reference Item'
    @Common.Heading : 'RefItm'
    @Common.QuickInfo : 'Item Number of the Reference Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VGPOS'
    ReferenceSDDocumentItem : String(6) not null;
    @Common.SAPObjectNodeTypeReference : 'SDDocumentCategory'
    @Core.Computed : true
    @Common.Label : 'Ref. Doc. Category'
    @Common.Heading : 'RDCat'
    @Common.QuickInfo : 'Reference Document Category'
    ReferenceSDDocumentCategory : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Document'
    @Common.Heading : 'Sales Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VA'
    SalesDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Sales Document Item'
    @Common.Heading : 'SDItem'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSNR_VA'
    SalesDocumentItem : String(6) not null;
    @Core.Computed : true
    @Common.Label : 'Sales Doc. Category'
    @Common.Heading : 'Doc.Cat.'
    @Common.QuickInfo : 'Sales Document Category'
    SalesSDDocumentCategory : String(4) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Higher-Level Item'
    @Common.Heading : 'HgLvIt'
    @Common.QuickInfo : 'Higher-Level Item in Bill of Material Structures'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UEPOS'
    HigherLevelItem : String(6);
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Partner Item'
    @Common.Heading : 'ParItm'
    @Common.QuickInfo : 'Item Number in the Partner Segment'
    BillingDocumentItemInPartSgmt : String(6) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Group'
    @Common.Heading : 'SGrp'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKGRP'
    SalesGroup : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalCustomerGroup1'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Group 1'
    @Common.Heading : 'Grp1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVGR1'
    AdditionalCustomerGroup1 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalCustomerGroup2'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Group 2'
    @Common.Heading : 'Grp2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVGR2'
    AdditionalCustomerGroup2 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalCustomerGroup3'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Group 3'
    @Common.Heading : 'Grp3'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVGR3'
    AdditionalCustomerGroup3 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalCustomerGroup4'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Group 4'
    @Common.Heading : 'Grp4'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVGR4'
    AdditionalCustomerGroup4 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'AdditionalCustomerGroup5'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Group 5'
    @Common.Heading : 'Grp5'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVGR5'
    AdditionalCustomerGroup5 : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesDocumentReason'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Order Reason'
    @Common.Heading : 'OrdRs'
    @Common.QuickInfo : 'Order Reason (Reason for the Business Transaction)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AUGRU'
    SDDocumentReason : String(3) not null;
    @Core.Computed : true
    @Common.Label : 'Credit Funct. Active'
    @Common.Heading : 'Credit Active'
    @Common.QuickInfo : 'ID: Item with active credit function / relevant for credit'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CMPNT'
    ItemIsRelevantForCredit : Boolean not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Credit Price'
    @Common.QuickInfo : 'Item credit price'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CMPRE'
    CreditRelatedPrice : Decimal(precision: 11) not null;
    @Common.SAPObjectNodeTypeReference : 'ShippingPoint'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Shipping Point'
    @Common.Heading : 'ShPt'
    @Common.QuickInfo : 'Shipping Point / Receiving Point'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VSTEL'
    ShippingPoint : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'ServiceDocumentType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Service Doc. Type'
    @Common.Heading : 'Service Document Type'
    @Common.QuickInfo : 'Service Document Type'
    ServiceDocumentType : String(4) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Service Document'
    @Common.QuickInfo : 'Service Document ID'
    ServiceDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Service Doc. Item'
    @Common.Heading : 'Service Document Item'
    @Common.QuickInfo : 'Service Document Item ID'
    ServiceDocumentItem : String(6) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Solution Order'
    BusinessSolutionOrder : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Solution Order Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CRMS4_SOLO_NUMBER_INT'
    BusinessSolutionOrderItem : String(6) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Usage of HL Item'
    @Common.QuickInfo : 'ID for higher-level item usage'
    HigherLevelItemUsage : String(1) not null;
    SAP__Messages : many SAP__Message not null;
    _BillingDocument : Association to one BillingDocument;
    @Common.Composition : true
    _ItemPartner : Composition of many BillingDocumentItemPartner on _ItemPartner._Item = $self;
    @Common.Composition : true
    _ItemText : Composition of many BillingDocumentItemText on _ItemText._Item = $self;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Item Partners'
  @Common.SemanticKey : [ 'PartnerFunction', 'BillingDocumentItem', 'BillingDocument' ]
  @Communication.Contact.email : [ { address: EmailAddress } ]
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _BillingDocument,
      DeepUpdateSupport: { Supported: false }
    },
    { NavigationProperty: _Item, DeepUpdateSupport: { Supported: false } }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.NonFilterableProperties : [
    'FullName',
    'FormOfAddress',
    'CorrespondenceLanguage',
    'StreetPrefixName1',
    'StreetPrefixName2',
    'StreetName',
    'StreetSuffixName1',
    'StreetSuffixName2',
    'HouseNumber',
    'PostalCode',
    'CityName',
    'DistrictName',
    'Region',
    'Country',
    'InternationalPhoneNumber',
    'InternationalMobilePhoneNumber',
    'InternationalFaxNumber',
    'EmailAddress',
    'POBox',
    'POBoxPostalCode',
    'TaxJurisdiction',
    'TransportZone'
  ]
  @Capabilities.SortRestrictions.NonSortableProperties : [
    'FullName',
    'FormOfAddress',
    'CorrespondenceLanguage',
    'StreetPrefixName1',
    'StreetPrefixName2',
    'StreetName',
    'StreetSuffixName1',
    'StreetSuffixName2',
    'HouseNumber',
    'PostalCode',
    'CityName',
    'DistrictName',
    'Region',
    'Country',
    'InternationalPhoneNumber',
    'InternationalMobilePhoneNumber',
    'InternationalFaxNumber',
    'EmailAddress',
    'POBox',
    'POBoxPostalCode',
    'TaxJurisdiction',
    'TransportZone'
  ]
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_BillingDocument', '_Item' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  entity BillingDocumentItemPartner {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Document'
    @Common.Heading : 'Bill. Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VF'
    key BillingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item'
    @Common.QuickInfo : 'Billing Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSNR_VF'
    key BillingDocumentItem : String(6) not null;
    @Common.SAPObjectNodeTypeReference : 'PartnerFunction'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Partner Function'
    @Common.Heading : 'PartF'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARVW_UNV'
    key PartnerFunction : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Customer'
    @Common.QuickInfo : 'Customer Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNNR'
    Customer : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Supplier'
    @Common.QuickInfo : 'Account Number of Supplier'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LIFNR'
    Supplier : String(10);
    @Common.IsDigitSequence : true
    @Common.Label : 'Personnel Number'
    @Common.Heading : 'Pers.No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PERNR_D'
    Personnel : String(8);
    @Common.IsDigitSequence : true
    @Common.Label : 'Contact Person'
    @Common.Heading : 'Partner'
    @Common.QuickInfo : 'Number of Contact Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARNR'
    ContactPerson : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Business Partner'
    @Common.QuickInfo : 'Business Partner Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BU_PARTNER'
    ReferenceBusinessPartner : String(10) not null;
    @Common.Label : 'GUID of a Business Partner Address'
    BusinessPartnerAddressUUID : UUID;
    @Common.Label : 'Item-Specific Partner'
    @Common.QuickInfo : 'Partner is specific for item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_PARTNER_ITEM_IND'
    PartnerIsSpecificForSDDocItem : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Full Name'
    @Common.QuickInfo : 'Full Name of Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_NAMTEXT'
    FullName : String(80) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Address Number'
    @Common.Heading : 'Addr. No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_ADDRNUM'
    AddressID : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Person Number'
    @Common.Heading : 'Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_PERSNUM'
    AddressPersonID : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Address Type'
    @Common.Heading : 'Type'
    @Common.QuickInfo : 'Address type (1=Organization, 2=Person, 3=Contact person)'
    AddressObjectType : String(1) not null;
    @Common.Label : 'Doc-Specific Address'
    @Common.Heading : 'Doc. Addr'
    @Common.QuickInfo : 'Document-Specific Address'
    SDDocPartnerAddrIsDocSpecific : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Title Key'
    @Common.Heading : 'Key'
    @Common.QuickInfo : 'Form-of-Address Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TITLE'
    FormOfAddress : String(4) not null;
    @Core.Computed : true
    @Common.Label : 'Language Key'
    @Common.Heading : 'Language'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPRAS'
    CorrespondenceLanguage : String(2) not null;
    @Core.Computed : true
    @Common.Label : 'Street 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STRSPP1'
    StreetPrefixName1 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Street 3'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STRSPP2'
    StreetPrefixName2 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Street'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STREET'
    StreetName : String(60) not null;
    @Core.Computed : true
    @Common.Label : 'Street 4'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STRSPP3'
    StreetSuffixName1 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Street 5'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_LCTN'
    StreetSuffixName2 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'House Number'
    @Common.Heading : 'House No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_HSNM1'
    HouseNumber : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Postal Code'
    @Common.Heading : 'Post. Code'
    @Common.QuickInfo : 'City Postal Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_PSTCD1'
    PostalCode : String(10) not null;
    @Core.Computed : true
    @Common.Label : 'City'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_CITY1'
    CityName : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'District'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_CITY2'
    DistrictName : String(40) not null;
    @Common.SAPObjectNodeTypeReference : 'Region'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Region'
    @Common.Heading : 'Rg'
    @Common.QuickInfo : 'Region (State, Province, County)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=REGIO'
    Region : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'Country'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Country/Region Key'
    @Common.Heading : 'C/R'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LAND1'
    Country : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Telephone Number'
    @Common.QuickInfo : 'Complete Number: Dialing Code+Number+Extension'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TELNRLG'
    InternationalPhoneNumber : String(30) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Telephone Number'
    @Common.QuickInfo : 'Complete Number: Dialing Code+Number+Extension'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TELNRLG'
    InternationalMobilePhoneNumber : String(30) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Fax Number'
    @Common.QuickInfo : 'Complete Number: Dialing Code+Number+Extension'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_FXNRLNG'
    InternationalFaxNumber : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Email Address'
    EmailAddress : String(241) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'PO Box'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_POBX'
    POBox : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'PO Box Postal Code'
    @Common.Heading : 'Postl Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_PSTCD2'
    POBoxPostalCode : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'TaxJurisdiction'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Jurisdiction'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TXJCD'
    TaxJurisdiction : String(15) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Transportation Zone'
    @Common.Heading : 'TranspZone'
    @Common.QuickInfo : 'Transportation zone to or from which the goods are delivered'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LZONE'
    TransportZone : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'VAT Registration No.'
    @Common.QuickInfo : 'VAT Registration Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STCEG'
    VATRegistration : String(20);
    @Common.Label : 'Unloading Point'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ABLAD'
    UnloadingPointName : String(25);
    _BillingDocument : Association to one BillingDocument {  };
    _Item : Association to one BillingDocumentItem;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Item Texts'
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _BillingDocument,
      DeepUpdateSupport: { Supported: false }
    },
    { NavigationProperty: _Item, DeepUpdateSupport: { Supported: false } }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.Filterable : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [ { Property: LongText, AllowedExpressions: 'SearchExpression' } ]
  @Capabilities.FilterRestrictions.NonFilterableProperties : [ 'LongText' ]
  @Capabilities.SortRestrictions.NonSortableProperties : [ 'LongText' ]
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_BillingDocument', '_Item' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_BillingDocument/LastChangeDateTime' ]
  entity BillingDocumentItemText {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Document'
    @Common.Heading : 'Bill. Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VF'
    key BillingDocument : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item'
    @Common.QuickInfo : 'Billing Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSNR_VF'
    key BillingDocumentItem : String(6) not null;
    @Core.ComputedDefaultValue : true
    @Common.Label : 'Language Key'
    @Common.Heading : 'Language'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPRAS'
    key Language : String(2) not null;
    @Core.ComputedDefaultValue : true
    @Common.IsUpperCase : true
    @Common.Label : 'Text ID'
    @Common.Heading : 'ID'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TDID'
    key LongTextID : String(4) not null;
    LongText : String not null;
    SAP__Messages : many SAP__Message not null;
    _BillingDocument : Association to one BillingDocument {  };
    _Item : Association to one BillingDocumentItem;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header Partners'
  @Common.SemanticKey : [ 'PartnerFunction', 'BillingDocument' ]
  @Communication.Contact.email : [ { address: EmailAddress } ]
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _BillingDocument,
      DeepUpdateSupport: { Supported: false }
    }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.NonFilterableProperties : [
    'FullName',
    'FormOfAddress',
    'CorrespondenceLanguage',
    'StreetPrefixName1',
    'StreetPrefixName2',
    'StreetName',
    'StreetSuffixName1',
    'StreetSuffixName2',
    'HouseNumber',
    'PostalCode',
    'CityName',
    'DistrictName',
    'Region',
    'Country',
    'InternationalPhoneNumber',
    'InternationalMobilePhoneNumber',
    'InternationalFaxNumber',
    'EmailAddress',
    'POBox',
    'POBoxPostalCode',
    'TaxJurisdiction',
    'TransportZone'
  ]
  @Capabilities.SortRestrictions.NonSortableProperties : [
    'FullName',
    'FormOfAddress',
    'CorrespondenceLanguage',
    'StreetPrefixName1',
    'StreetPrefixName2',
    'StreetName',
    'StreetSuffixName1',
    'StreetSuffixName2',
    'HouseNumber',
    'PostalCode',
    'CityName',
    'DistrictName',
    'Region',
    'Country',
    'InternationalPhoneNumber',
    'InternationalMobilePhoneNumber',
    'InternationalFaxNumber',
    'EmailAddress',
    'POBox',
    'POBoxPostalCode',
    'TaxJurisdiction',
    'TransportZone'
  ]
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_BillingDocument' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  entity BillingDocumentPartner {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Document'
    @Common.Heading : 'Bill. Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VF'
    key BillingDocument : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'PartnerFunction'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Partner Function'
    @Common.Heading : 'PartF'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARVW_UNV'
    key PartnerFunction : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Customer'
    @Common.QuickInfo : 'Customer Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNNR'
    Customer : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Supplier'
    @Common.QuickInfo : 'Account Number of Supplier'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LIFNR'
    Supplier : String(10);
    @Common.IsDigitSequence : true
    @Common.Label : 'Personnel Number'
    @Common.Heading : 'Pers.No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PERNR_D'
    Personnel : String(8);
    @Common.IsDigitSequence : true
    @Common.Label : 'Contact Person'
    @Common.Heading : 'Partner'
    @Common.QuickInfo : 'Number of Contact Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARNR'
    ContactPerson : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Business Partner'
    @Common.QuickInfo : 'Business Partner Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BU_PARTNER'
    ReferenceBusinessPartner : String(10) not null;
    @Common.Label : 'GUID of a Business Partner Address'
    BusinessPartnerAddressUUID : UUID;
    @Core.Computed : true
    @Common.Label : 'Full Name'
    @Common.QuickInfo : 'Full Name of Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_NAMTEXT'
    FullName : String(80) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Address Number'
    @Common.Heading : 'Addr. No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_ADDRNUM'
    AddressID : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Person Number'
    @Common.Heading : 'Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_PERSNUM'
    AddressPersonID : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Address Type'
    @Common.Heading : 'Type'
    @Common.QuickInfo : 'Address type (1=Organization, 2=Person, 3=Contact person)'
    AddressObjectType : String(1) not null;
    @Common.Label : 'Doc-Specific Address'
    @Common.Heading : 'Doc. Addr'
    @Common.QuickInfo : 'Document-Specific Address'
    SDDocPartnerAddrIsDocSpecific : Boolean not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Title Key'
    @Common.Heading : 'Key'
    @Common.QuickInfo : 'Form-of-Address Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TITLE'
    FormOfAddress : String(4) not null;
    @Core.Computed : true
    @Common.Label : 'Language Key'
    @Common.Heading : 'Language'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPRAS'
    CorrespondenceLanguage : String(2) not null;
    @Core.Computed : true
    @Common.Label : 'Street 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STRSPP1'
    StreetPrefixName1 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Street 3'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STRSPP2'
    StreetPrefixName2 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Street'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STREET'
    StreetName : String(60) not null;
    @Core.Computed : true
    @Common.Label : 'Street 4'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_STRSPP3'
    StreetSuffixName1 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'Street 5'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_LCTN'
    StreetSuffixName2 : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'House Number'
    @Common.Heading : 'House No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_HSNM1'
    HouseNumber : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Postal Code'
    @Common.Heading : 'Post. Code'
    @Common.QuickInfo : 'City Postal Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_PSTCD1'
    PostalCode : String(10) not null;
    @Core.Computed : true
    @Common.Label : 'City'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_CITY1'
    CityName : String(40) not null;
    @Core.Computed : true
    @Common.Label : 'District'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_CITY2'
    DistrictName : String(40) not null;
    @Common.SAPObjectNodeTypeReference : 'Region'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Region'
    @Common.Heading : 'Rg'
    @Common.QuickInfo : 'Region (State, Province, County)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=REGIO'
    Region : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'Country'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Country/Region Key'
    @Common.Heading : 'C/R'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LAND1'
    Country : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Telephone Number'
    @Common.QuickInfo : 'Complete Number: Dialing Code+Number+Extension'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TELNRLG'
    InternationalPhoneNumber : String(30) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Telephone Number'
    @Common.QuickInfo : 'Complete Number: Dialing Code+Number+Extension'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TELNRLG'
    InternationalMobilePhoneNumber : String(30) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Fax Number'
    @Common.QuickInfo : 'Complete Number: Dialing Code+Number+Extension'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_FXNRLNG'
    InternationalFaxNumber : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Email Address'
    EmailAddress : String(241) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'PO Box'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_POBX'
    POBox : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'PO Box Postal Code'
    @Common.Heading : 'Postl Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_PSTCD2'
    POBoxPostalCode : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'TaxJurisdiction'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Tax Jurisdiction'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AD_TXJCD'
    TaxJurisdiction : String(15) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Transportation Zone'
    @Common.Heading : 'TranspZone'
    @Common.QuickInfo : 'Transportation zone to or from which the goods are delivered'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LZONE'
    TransportZone : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'VAT Registration No.'
    @Common.QuickInfo : 'VAT Registration Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STCEG'
    VATRegistration : String(20);
    @Common.Label : 'Unloading Point'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ABLAD'
    UnloadingPointName : String(25);
    _BillingDocument : Association to one BillingDocument;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header Texts'
  @Common.SemanticKey : [ 'LongTextID', 'Language', 'BillingDocument' ]
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _BillingDocument,
      DeepUpdateSupport: { Supported: false }
    }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.Filterable : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [ { Property: LongText, AllowedExpressions: 'SearchExpression' } ]
  @Capabilities.FilterRestrictions.NonFilterableProperties : [ 'LongText' ]
  @Capabilities.SortRestrictions.NonSortableProperties : [ 'LongText' ]
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_BillingDocument' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_BillingDocument/LastChangeDateTime' ]
  entity BillingDocumentText {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Document'
    @Common.Heading : 'Bill. Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VF'
    key BillingDocument : String(10) not null;
    @Core.ComputedDefaultValue : true
    @Common.Label : 'Language Key'
    @Common.Heading : 'Language'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPRAS'
    key Language : String(2) not null;
    @Core.ComputedDefaultValue : true
    @Common.IsUpperCase : true
    @Common.Label : 'Text ID'
    @Common.Heading : 'ID'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TDID'
    key LongTextID : String(4) not null;
    LongText : String not null;
    SAP__Messages : many SAP__Message not null;
    _BillingDocument : Association to one BillingDocument;
  };
};

