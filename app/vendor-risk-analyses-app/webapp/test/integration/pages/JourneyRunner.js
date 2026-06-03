sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"vendorriskanalysesapp/test/integration/pages/VendorRiskAnalysesList",
	"vendorriskanalysesapp/test/integration/pages/VendorRiskAnalysesObjectPage"
], function (JourneyRunner, VendorRiskAnalysesList, VendorRiskAnalysesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('vendorriskanalysesapp') + '/test/flpSandbox.html#vendorriskanalysesapp-tile',
        pages: {
			onTheVendorRiskAnalysesList: VendorRiskAnalysesList,
			onTheVendorRiskAnalysesObjectPage: VendorRiskAnalysesObjectPage
        },
        async: true
    });

    return runner;
});

