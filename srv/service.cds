using { AI_PROCUREMENT_ASSISTANT as my } from '../db/schema.cds';

@path: '/service/aI_PROCUREMENT_ASSISTANT'
@requires: 'authenticated-user'
service aI_PROCUREMENT_ASSISTANTSrv {

  @odata.draft.enabled
  entity PurchaseOrders as projection on my.PurchaseOrders;

  @odata.draft.enabled
  entity Vendors as projection on my.Vendors;

  @odata.draft.enabled
  entity SpendPredictions as projection on my.SpendPredictions;

  @odata.draft.enabled
  entity VendorRiskAnalyses as projection on my.VendorRiskAnalyses;

  @odata.draft.enabled
  entity CostSavingSuggestions as projection on my.CostSavingSuggestions;

  @odata.draft.enabled
  entity ProcurementTrendForecasts as projection on my.ProcurementTrendForecasts;

  @odata.draft.enabled
  entity ProcurementQueries as projection on my.ProcurementQueries;

  action askProcurementAssistant(
      question : String
  ) returns String;
}