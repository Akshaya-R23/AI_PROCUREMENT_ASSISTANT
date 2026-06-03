sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"procurementtrendforecastsapp/test/integration/pages/ProcurementTrendForecastsList",
	"procurementtrendforecastsapp/test/integration/pages/ProcurementTrendForecastsObjectPage"
], function (JourneyRunner, ProcurementTrendForecastsList, ProcurementTrendForecastsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('procurementtrendforecastsapp') + '/test/flpSandbox.html#procurementtrendforecastsapp-tile',
        pages: {
			onTheProcurementTrendForecastsList: ProcurementTrendForecastsList,
			onTheProcurementTrendForecastsObjectPage: ProcurementTrendForecastsObjectPage
        },
        async: true
    });

    return runner;
});

