using { aI_PROCUREMENT_ASSISTANTSrv } from '../srv/service.cds';

annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with @UI.HeaderInfo: { TypeName: 'Purchase Order', TypeNamePlural: 'Purchase Orders', Title: { Value: poId } };
annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with {
  ID @UI.Hidden @Common.Text: { $value: poId, ![@UI.TextArrangement]: #TextOnly }
};
annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with @UI.Identification: [{ Value: poId }];
annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with {
  poId @title: 'Purchase Order ID';
  description @title: 'Description';
  amount @title: 'Amount';
  status @title: 'Status';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with {
  amount @Measures.ISOCurrency: Currency_code
};

annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: poId },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: amount },
 { $Type: 'UI.DataField', Value: status }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: poId },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: amount },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.PurchaseOrders with @UI.SelectionFields: [
  poId
];

annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with @UI.HeaderInfo: { TypeName: 'Vendor', TypeNamePlural: 'Vendors', Title: { Value: vendorId } };
annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with {
  ID @UI.Hidden @Common.Text: { $value: vendorId, ![@UI.TextArrangement]: #TextOnly }
};
annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with @UI.Identification: [{ Value: vendorId }];
annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with {
  vendorId @title: 'Vendor ID';
  vendorName @title: 'Vendor Name';
  category @title: 'Category';
  rating @title: 'Rating';
  priceScore @title: 'Price Score';
  country @title: 'Country';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: vendorId },
 { $Type: 'UI.DataField', Value: vendorName },
 { $Type: 'UI.DataField', Value: category },
 { $Type: 'UI.DataField', Value: rating },
 { $Type: 'UI.DataField', Value: priceScore },
 { $Type: 'UI.DataField', Value: country }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: vendorId },
 { $Type: 'UI.DataField', Value: vendorName },
 { $Type: 'UI.DataField', Value: category },
 { $Type: 'UI.DataField', Value: rating },
 { $Type: 'UI.DataField', Value: priceScore },
 { $Type: 'UI.DataField', Value: country },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.Vendors with @UI.SelectionFields: [
  vendorId
];

annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with @UI.HeaderInfo: { TypeName: 'Spend Prediction', TypeNamePlural: 'Spend Predictions', Title: { Value: predictionId } };
annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with {
  ID @UI.Hidden @Common.Text: { $value: predictionId, ![@UI.TextArrangement]: #TextOnly }
};
annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with @UI.Identification: [{ Value: predictionId }];
annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with {
  predictionId @title: 'Prediction ID';
  predictedAmount @title: 'Predicted Amount';
  predictionDate @title: 'Prediction Date';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with {
  predictedAmount @Measures.ISOCurrency: Currency_code
};

annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: predictionId },
 { $Type: 'UI.DataField', Value: predictedAmount },
 { $Type: 'UI.DataField', Value: predictionDate }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: predictionId },
 { $Type: 'UI.DataField', Value: predictedAmount },
 { $Type: 'UI.DataField', Value: predictionDate },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.SpendPredictions with @UI.SelectionFields: [
  predictionId
];

annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with @UI.HeaderInfo: { TypeName: 'Vendor Risk Analysis', TypeNamePlural: 'Vendor Risk Analyses', Title: { Value: analysisId } };
annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with {
  ID @UI.Hidden @Common.Text: { $value: analysisId, ![@UI.TextArrangement]: #TextOnly }
};
annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with @UI.Identification: [{ Value: analysisId }];
annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with {
  analysisId @title: 'Analysis ID';
  riskScore @title: 'Risk Score';
  analysisDate @title: 'Analysis Date';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: analysisId },
 { $Type: 'UI.DataField', Value: riskScore },
 { $Type: 'UI.DataField', Value: analysisDate }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: analysisId },
 { $Type: 'UI.DataField', Value: riskScore },
 { $Type: 'UI.DataField', Value: analysisDate },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.VendorRiskAnalyses with @UI.SelectionFields: [
  analysisId
];

annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with @UI.HeaderInfo: { TypeName: 'Cost Saving Suggestion', TypeNamePlural: 'Cost Saving Suggestions', Title: { Value: suggestionId } };
annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with {
  ID @UI.Hidden @Common.Text: { $value: suggestionId, ![@UI.TextArrangement]: #TextOnly }
};
annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with @UI.Identification: [{ Value: suggestionId }];
annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with {
  suggestionId @title: 'Suggestion ID';
  suggestedAmount @title: 'Suggested Amount';
  suggestionDate @title: 'Suggestion Date';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with {
  suggestedAmount @Measures.ISOCurrency: Currency_code
};

annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: suggestionId },
 { $Type: 'UI.DataField', Value: suggestedAmount },
 { $Type: 'UI.DataField', Value: suggestionDate }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: suggestionId },
 { $Type: 'UI.DataField', Value: suggestedAmount },
 { $Type: 'UI.DataField', Value: suggestionDate },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.CostSavingSuggestions with @UI.SelectionFields: [
  suggestionId
];

annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with @UI.HeaderInfo: { TypeName: 'Procurement Trend Forecast', TypeNamePlural: 'Procurement Trend Forecasts', Title: { Value: forecastId } };
annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with {
  ID @UI.Hidden @Common.Text: { $value: forecastId, ![@UI.TextArrangement]: #TextOnly }
};
annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with @UI.Identification: [{ Value: forecastId }];
annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with {
  forecastId @title: 'Forecast ID';
  forecastedTrend @title: 'Forecasted Trend';
  forecastDate @title: 'Forecast Date';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: forecastId },
 { $Type: 'UI.DataField', Value: forecastedTrend },
 { $Type: 'UI.DataField', Value: forecastDate }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: forecastId },
 { $Type: 'UI.DataField', Value: forecastedTrend },
 { $Type: 'UI.DataField', Value: forecastDate },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate aI_PROCUREMENT_ASSISTANTSrv.ProcurementTrendForecasts with @UI.SelectionFields: [
  forecastId
];

