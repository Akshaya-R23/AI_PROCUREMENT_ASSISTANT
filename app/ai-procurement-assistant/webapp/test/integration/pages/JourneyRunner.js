sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"aiprocurementassistant/test/integration/pages/ProcurementQueriesObjectPage"
], function (JourneyRunner, ProcurementQueriesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('aiprocurementassistant') + '/test/flpSandbox.html#aiprocurementassistant-tile',
        pages: {
			onTheProcurementQueriesObjectPage: ProcurementQueriesObjectPage
        },
        async: true
    });

    return runner;
});

