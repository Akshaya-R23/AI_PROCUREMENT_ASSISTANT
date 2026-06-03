sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vendorriskanalyses/test/integration/pages/VendorRiskAnalysesList",
	"vendorriskanalyses/test/integration/pages/VendorRiskAnalysesObjectPage"
], function (JourneyRunner, VendorRiskAnalysesList, VendorRiskAnalysesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vendorriskanalyses') + '/test/flpSandbox.html#vendorriskanalyses-tile',
        pages: {
			onTheVendorRiskAnalysesList: VendorRiskAnalysesList,
			onTheVendorRiskAnalysesObjectPage: VendorRiskAnalysesObjectPage
        },
        async: true
    });

    return runner;
});

