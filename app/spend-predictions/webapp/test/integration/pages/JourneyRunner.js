sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"spendpredictions/test/integration/pages/SpendPredictionsList",
	"spendpredictions/test/integration/pages/SpendPredictionsObjectPage"
], function (JourneyRunner, SpendPredictionsList, SpendPredictionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('spendpredictions') + '/test/flpSandbox.html#spendpredictions-tile',
        pages: {
			onTheSpendPredictionsList: SpendPredictionsList,
			onTheSpendPredictionsObjectPage: SpendPredictionsObjectPage
        },
        async: true
    });

    return runner;
});

