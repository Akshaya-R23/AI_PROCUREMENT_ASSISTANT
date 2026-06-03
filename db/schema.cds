namespace AI_PROCUREMENT_ASSISTANT;

using { cuid, managed, Currency } from '@sap/cds/common';

@assert.unique: { poId: [poId] }
entity PurchaseOrders : cuid, managed {
  poId        : String(50) @mandatory;
  description : String(200);
  amount      : Decimal(10,2);
  Currency    : Currency;
  status      : String(20);
}

@assert.unique: { vendorId: [vendorId] }
entity Vendors : cuid, managed {
  vendorId    : String(50) @mandatory;
  vendorName  : String(100);
  category    : String(50);
  rating      : Integer;
  priceScore  : Decimal(5,2);
  country     : String(50);
}

@assert.unique: { predictionId: [predictionId] }
entity SpendPredictions : cuid, managed {
  predictionId    : String(50) @mandatory;
  predictedAmount : Decimal(10,2);
  Currency        : Currency;
  predictionDate  : Date;
}

@assert.unique: { analysisId: [analysisId] }
entity VendorRiskAnalyses : cuid, managed {
  analysisId   : String(50) @mandatory;
  vendorId     : String(50);
  riskScore    : Decimal(5,2);
  analysisDate : Date;
}

@assert.unique: { suggestionId: [suggestionId] }
entity CostSavingSuggestions : cuid, managed {
  suggestionId    : String(50) @mandatory;
  suggestedAmount : Decimal(10,2);
  Currency        : Currency;
  suggestionDate  : Date;
}

@assert.unique: { forecastId: [forecastId] }
entity ProcurementTrendForecasts : cuid, managed {
  forecastId      : String(50) @mandatory;
  forecastedTrend : String(200);
  forecastDate    : Date;
}

entity ProcurementQueries : cuid, managed {
  question : String(500);
  response : LargeString;
}